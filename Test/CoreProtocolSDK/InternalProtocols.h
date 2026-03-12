//
//  InternalProtocols.h
//  CoreProtocolSDK
//

#import <Foundation/Foundation.h>

@protocol ServiceStrategy <NSObject>
- (void)executeWorkWithData:(NSDictionary *)data;
@end

@protocol PaymentPlugin <NSObject>
- (void)payWithOrder:(NSDictionary *)orderInfo completion:(void(^)(BOOL success))completion;
@end

@protocol SDKLoginPlugin <NSObject>
- (void)logincompletion:(void(^)(BOOL success))completion;
- (void)initSDK:(NSDictionary *)order;
@end
