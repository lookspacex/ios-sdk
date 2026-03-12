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

#import "MainSDK.h"
#import "MainSDKTool.h"

FOUNDATION_EXPORT double MainSDKVersionNumber;
FOUNDATION_EXPORT const unsigned char MainSDKVersionString[];

