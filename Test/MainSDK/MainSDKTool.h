// --- MainSDK.h ---
#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, SDKType) { SDKTypeOne, SDKTypeTwo };
typedef NS_ENUM(NSInteger, PayType) { PayTypeAlipay, PayTypeWeChat };

@interface MainSDKTool : NSObject

+ (instancetype)sharedInstance;

- (void)invokePayment:(NSString *)pluginClassName order:(NSDictionary *)order ;

- (void)initSDK:(NSDictionary *)order;

@end
