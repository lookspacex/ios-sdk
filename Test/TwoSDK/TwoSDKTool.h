//
//  TwoSDKTool.h
//  TwoSDK
//
//  Created by wjf on 2026/3/12.
//

#import <Foundation/Foundation.h>
#import <CoreProtocolSDK/InternalProtocols.h>

NS_ASSUME_NONNULL_BEGIN

@interface TwoSDKTool : NSObject <ServiceStrategy, PaymentPlugin, SDKLoginPlugin>

@end

NS_ASSUME_NONNULL_END
