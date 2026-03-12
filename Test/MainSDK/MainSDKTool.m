#import "MainSDKTool.h"
#import <CoreProtocolSDK/InternalProtocols.h>

@implementation MainSDKTool

+ (instancetype)sharedInstance {
    static MainSDKTool *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{ instance = [[MainSDKTool alloc] init]; });
    return instance;
}
- (void)invokePayment:(NSString *)pluginClassName order:(NSDictionary *)order {
    // 1. 动态获取类对象 (例如传入 @"AlipaySDK")
    Class PluginClass = NSClassFromString(pluginClassName);
    if (PluginClass) {
        // 2. 实例化并转为协议对象
        id<PaymentPlugin> plugin = [[PluginClass alloc] init];
        
        // 3. 安全调用协议方法
        if ([plugin respondsToSelector:@selector(payWithOrder:completion:)]) {
            [plugin payWithOrder:order completion:^(BOOL success) {
                NSLog(@"插件 %@ 支付结果: %d", pluginClassName, success);
            }];
        }
    } else {
        NSLog(@"错误：未能在 Bundle 中找到插件类 %@", pluginClassName);
    }
}

- (void)initSDK:(NSDictionary *)order
{
    NSLog(@"initSDK : %@", order);

    NSURL *configBundleURL = [[NSBundle mainBundle] URLForResource:@"Config" withExtension:@"bundle"];
    if (configBundleURL == nil) {
        NSLog(@"Config load failed: Config.bundle not found in main bundle");
        return;
    }

    NSBundle *configBundle = [NSBundle bundleWithURL:configBundleURL];
    NSURL *configFileURL = [configBundle URLForResource:@"Config" withExtension:@"json"];
    if (configFileURL == nil) {
        NSLog(@"Config load failed: Config.json not found in Config.bundle");
        return;
    }

    NSData *configData = [NSData dataWithContentsOfURL:configFileURL];
    if (configData == nil) {
        NSLog(@"Config load failed: unable to read Config.json");
        return;
    }

    NSError *jsonError = nil;
    id jsonObject = [NSJSONSerialization JSONObjectWithData:configData options:0 error:&jsonError];
    if (![jsonObject isKindOfClass:[NSDictionary class]] || jsonError != nil) {
        NSLog(@"Config parse failed: %@", jsonError.localizedDescription ?: @"invalid json structure");
        return;
    }

    NSDictionary *config = (NSDictionary *)jsonObject;
    NSString *frameworkName = config[@"sdkName"];
    NSString *className = config[@"className"];
    if (![frameworkName isKindOfClass:[NSString class]] || frameworkName.length == 0) {
        NSLog(@"Config parse failed: sdkName is missing or invalid");
        return;
    }
    if (![className isKindOfClass:[NSString class]] || className.length == 0) {
        NSLog(@"Config parse failed: className is missing or invalid");
        return;
    }

    NSString *frameworkPath = [[[NSBundle mainBundle] privateFrameworksPath]
        stringByAppendingPathComponent:[NSString stringWithFormat:@"%@.framework", frameworkName]];

    NSBundle *frameworkBundle = [NSBundle bundleWithPath:frameworkPath];
    if (frameworkBundle == nil) {
        NSLog(@"%@ load failed: framework not found at path %@", frameworkName, frameworkPath);
        return;
    }

    if (frameworkBundle.loaded) {
        NSLog(@"%@ already loaded.", frameworkName);
    } else {
        NSError *loadError = nil;
        BOOL didLoad = [frameworkBundle loadAndReturnError:&loadError];
        if (!didLoad || loadError != nil) {
            NSLog(@"%@ load failed: %@", frameworkName, loadError.localizedDescription ?: @"unknown error");
            return;
        }

        NSLog(@"%@ loaded successfully.", frameworkName);
    }

    Class pluginClass = NSClassFromString(className);
    if (pluginClass == Nil) {
        NSLog(@"%@ call failed: class %@ not found", frameworkName, className);
        return;
    }

    id plugin = [[pluginClass alloc] init];
    if (plugin == nil) {
        NSLog(@"%@ call failed: unable to init %@", frameworkName, className);
        return;
    }

    if ([plugin conformsToProtocol:@protocol(SDKLoginPlugin)] &&
        [plugin respondsToSelector:@selector(initSDK:)]) {
        id<SDKLoginPlugin> loginPlugin = (id<SDKLoginPlugin>)plugin;
        [loginPlugin initSDK:order ?: @{}];
    } else {
        NSLog(@"%@ call failed: %@ does not conform to SDKLoginPlugin", frameworkName, className);
    }

    if ([plugin conformsToProtocol:@protocol(ServiceStrategy)] &&
        [plugin respondsToSelector:@selector(executeWorkWithData:)]) {
        id<ServiceStrategy> strategyPlugin = (id<ServiceStrategy>)plugin;
        [strategyPlugin executeWorkWithData:order ?: @{}];
    }
}
@end
