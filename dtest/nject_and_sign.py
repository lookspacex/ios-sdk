import os
import shutil
import subprocess
import zipfile

# --- 核心配置 ---
BASE_PATH = "/Users/wjf/Documents/test"
IPA_PATH = os.path.join(BASE_PATH, "ipa/Test.ipa")      # 原始干净底包
SDKS_DIR = os.path.join(BASE_PATH, "SDKS")             # SDK 总目录
CERT_NAME = "Apple Development: qineng ren (VQ667F7M37)"
PROVISION_PATH = os.path.join(BASE_PATH, "dddev.mobileprovision")
APP_NAME = "Test"                                      # IPA 内部主程序名
OUT_DIR = os.path.join(BASE_PATH, "out")               # 成品输出目录

def run_cmd(cmd):
    """执行终端命令并打印结果"""
    result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
    if result.returncode != 0:
        print(f"  ❌ 执行报错: {result.stderr.strip()}")
    return result.stdout.strip()

def process_one_sdk(folder_name):
    """
    【核心函数】
    为一个 SDK 完成完整的、独立的流水线任务。
    """
    print(f"\n" + "—"*50)
    print(f"🚩 [开始流水线] 目标项目: {folder_name}")
    
    sdk_src_path = os.path.join(SDKS_DIR, folder_name)
    
    # 1. 扫描该文件夹下的素材
    target_fw = None
    target_bundle = None
    for item in os.listdir(sdk_src_path):
        if item.endswith(".framework"):
            target_fw = os.path.join(sdk_src_path, item)
        if item == "Config.bundle":
            target_bundle = os.path.join(sdk_src_path, item)
            
    if not target_fw:
        print(f"  ⚠️ 跳过: {folder_name} 目录下没找到 .framework")
        return

    # 2. 创建本次任务的专属临时空间 (work_temp)
    # 确保每次都是全新的文件夹
    work_dir = os.path.join(BASE_PATH, f"work_temp_{folder_name}")
    if os.path.exists(work_dir):
        shutil.rmtree(work_dir)
    os.makedirs(work_dir)

    # 3. 提取最原始的底包 (保证底包 100% 干净)
    print(f"  📦 提取干净底包...")
    with zipfile.ZipFile(IPA_PATH, 'r') as zip_ref:
        zip_ref.extractall(work_dir)

    app_path = os.path.join(work_dir, "Payload", f"{APP_NAME}.app")
    fw_dir = os.path.join(app_path, "Frameworks")
    if not os.path.exists(fw_dir):
        os.makedirs(fw_dir)

    # 4. 注入当前 SDK 的二进制
    fw_name = os.path.basename(target_fw)
    # 探测真正的可执行文件名
    exe_name = run_cmd(f"/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' \"{target_fw}/Info.plist\"")
    if "Error" in exe_name or not exe_name:
        exe_name = fw_name.replace(".framework", "")
    
    print(f"  💉 注入库: {fw_name}")
    shutil.copytree(target_fw, os.path.join(fw_dir, fw_name))
    
    # 执行二进制修改
    run_cmd("chmod +x ./optool")
    load_path = f"@executable_path/Frameworks/{fw_name}/{exe_name}"
    run_cmd(f"./optool install -c load -p \"{load_path}\" -t \"{app_path}/{APP_NAME}\"")

    # 5. 强制替换 Config.bundle
    if target_bundle:
        print(f"  🔄 替换配置: Config.bundle")
        dest_bundle = os.path.join(app_path, "Config.bundle")
        if os.path.exists(dest_bundle):
            shutil.rmtree(dest_bundle)
        shutil.copytree(target_bundle, dest_bundle)

    # 6. 生成本次任务的专属授权文件 (entitlements)
    print("  🔑 重签名对齐...")
    ent_temp = os.path.join(work_dir, "ent_temp.plist")
    ent_final = os.path.join(work_dir, "entitlements.plist")
    
    shutil.copy(PROVISION_PATH, os.path.join(app_path, "embedded.mobileprovision"))
    run_cmd(f"security cms -D -i \"{PROVISION_PATH}\" > \"{ent_temp}\"")
    run_cmd(f"/usr/libexec/PlistBuddy -x -c 'Print :Entitlements' \"{ent_temp}\" > \"{ent_final}\"")

    # 7. 递归签名 (仅签该 SDK 的环境)
    for fw in os.listdir(fw_dir):
        if fw.endswith(".framework"):
            run_cmd(f"codesign --force --sign \"{CERT_NAME}\" --entitlements \"{ent_final}\" \"{fw_dir}/{fw}\"")
    run_cmd(f"codesign --force --sign \"{CERT_NAME}\" --entitlements \"{ent_final}\" \"{app_path}\"")

    # 8. 打包输出成专属名称的 IPA
    final_ipa_name = f"{APP_NAME}_{folder_name}_Signed.ipa"
    if not os.path.exists(OUT_DIR):
        os.makedirs(OUT_DIR)
    output_path = os.path.join(OUT_DIR, final_ipa_name)
    
    print(f"  🎁 产出 IPA: {final_ipa_name}")
    old_cwd = os.getcwd()
    os.chdir(work_dir)
    run_cmd(f"zip -rqy \"{output_path}\" Payload")
    os.chdir(old_cwd)

    # 9. 销毁本次任务的临时空间
    shutil.rmtree(work_dir)
    print(f"✅ [{folder_name}] 处理完毕！")

def main():
    # 环境自检
    if not os.path.exists("./optool"):
        print("❌ 错误：当前目录下没有发现 optool！")
        return

    # 获取 SDK 列表并排序 (确保顺序可控)
    sdk_projects = [d for d in os.listdir(SDKS_DIR) if os.path.isdir(os.path.join(SDKS_DIR, d)) and not d.startswith(".")]
    sdk_projects.sort()
    
    print(f"🔍 发现 {len(sdk_projects)} 个 SDK 待处理，开始逐一作业...")

    # --- 严格串行循环 ---
    for sdk_name in sdk_projects:
        # 执行一个，完成后才会进下一次循环
        process_one_sdk(sdk_name)

    print(f"\n" + "—"*50)
    print(f"✨ 所有独立出包任务已圆满结束！请查看 out 目录 ✨\n")

if __name__ == "__main__":
    main()
