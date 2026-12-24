#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
FOUNDATION_EXPORT BOOL MCOAudioSessionAcquire(NSString *owner, NSError * _Nullable * _Nullable error);
FOUNDATION_EXPORT void MCOAudioSessionRelease(NSString *owner, BOOL notifyOthers);
NS_ASSUME_NONNULL_END
