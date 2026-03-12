#ifdef __OBJC__
#import <UIKit/UIKit.h>
#else
#ifndef FOUNDATION_EXPORT
#if defined(__cplusplus)
#define FOUNDATION_EXPORT extern "C"
#else
#define FOUNDATION_EXPORT extern
#endif
#endif
#endif

#import "CoreProtocolSDK.h"
#import "InternalProtocols.h"

FOUNDATION_EXPORT double CoreProtocolSDKVersionNumber;
FOUNDATION_EXPORT const unsigned char CoreProtocolSDKVersionString[];

