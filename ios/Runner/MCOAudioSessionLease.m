#import "MCOAudioSessionLease.h"
#import <AVFoundation/AVFoundation.h>

static NSMutableSet<NSString *> *owners;
static NSString *savedCategory;
static NSString *savedMode;
static AVAudioSessionCategoryOptions savedOptions;

BOOL MCOAudioSessionAcquire(NSString *owner, NSError **error) {
    @synchronized(AVAudioSession.sharedInstance) {
        AVAudioSession *session = AVAudioSession.sharedInstance;
        if (!owners) owners = [NSMutableSet set];
        BOOL first = owners.count == 0;
        NSString *category = session.category;
        NSString *mode = session.mode;
        AVAudioSessionCategoryOptions options = session.categoryOptions;
        if (![session setCategory:AVAudioSessionCategoryPlayback mode:AVAudioSessionModeDefault
                options:AVAudioSessionCategoryOptionMixWithOthers error:error]) return NO;
        if (![session setActive:YES error:error]) {
            if (first) [session setCategory:category mode:mode options:options error:nil];
            return NO;
        }
        if (first) { savedCategory = category; savedMode = mode; savedOptions = options; }
        [owners addObject:owner];
        return YES;
    }
}

void MCOAudioSessionRelease(NSString *owner, BOOL notifyOthers) {
    @synchronized(AVAudioSession.sharedInstance) {
        if (![owners containsObject:owner]) return;
        [owners removeObject:owner];
        if (owners.count != 0) return;
        AVAudioSession *session = AVAudioSession.sharedInstance;
        if ([session.category isEqualToString:AVAudioSessionCategoryPlayback] &&
                [session.mode isEqualToString:AVAudioSessionModeDefault] &&
                session.categoryOptions == AVAudioSessionCategoryOptionMixWithOthers) {
            [session setActive:NO withOptions:notifyOthers ? AVAudioSessionSetActiveOptionNotifyOthersOnDeactivation : 0 error:nil];
            [session setCategory:savedCategory mode:savedMode options:savedOptions error:nil];
        }
        savedCategory = nil; savedMode = nil;
    }
}
