#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

static NSString * const RTCPreferencesDomain = @"com.wings.rtcp";

%hook UIWindow

- (void)layoutSubviews {
    %orig;

    NSUserDefaults *prefs = [[NSUserDefaults alloc] initWithSuiteName:RTCPreferencesDomain];
    CGFloat radius = [prefs floatForKey:@"cornerRadius"];

    if (radius <= 0.0) {
        self.layer.cornerRadius = 0.0;
        self.layer.masksToBounds = NO;
        return;
    }

    self.layer.cornerRadius = radius;
    self.layer.masksToBounds = YES;
}

%end
