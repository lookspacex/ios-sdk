#import "TwoSDKTool.h"
#import <UIKit/UIKit.h>

@implementation TwoSDKTool

- (UIViewController *)_topViewController {
    UIWindow *keyWindow = nil;
    for (UIScene *scene in [UIApplication sharedApplication].connectedScenes) {
        if ([scene isKindOfClass:[UIWindowScene class]]) {
            UIWindowScene *windowScene = (UIWindowScene *)scene;
            if (windowScene.activationState == UISceneActivationStateForegroundActive) {
                for (UIWindow *window in windowScene.windows) {
                    if (window.isKeyWindow) {
                        keyWindow = window;
                        break;
                    }
                }
            }
        }
        if (keyWindow != nil) {
            break;
        }
    }

    UIViewController *top = keyWindow.rootViewController;
    while (top.presentedViewController != nil) {
        top = top.presentedViewController;
    }
    return top;
}

- (void)executeWorkWithData:(NSDictionary *)data {
    NSLog(@"TwoSDK executeWorkWithData: %@", data);
}

- (void)payWithOrder:(NSDictionary *)orderInfo completion:(void(^)(BOOL success))completion {
    NSLog(@"TwoSDK payWithOrder: %@", orderInfo);
    if (completion) {
        completion(YES);
    }
}

- (void)logincompletion:(void(^)(BOOL success))completion {
    NSLog(@"TwoSDK login");
    if (completion) {
        completion(YES);
    }
}

- (void)initSDK:(NSDictionary *)order {
    NSLog(@"TwoSDK initSDK: %@", order);

    dispatch_async(dispatch_get_main_queue(), ^{
        UIViewController *topVC = [self _topViewController];
        if (topVC == nil) {
            return;
        }

        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"TwoSDK"
                                                                       message:[NSString stringWithFormat:@"initSDK: %@", order ?: @{}]
                                                                preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"确定"
                                                  style:UIAlertActionStyleDefault
                                                handler:nil]];
        [topVC presentViewController:alert animated:YES completion:nil];
    });
}

@end
