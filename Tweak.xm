#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

static NSString *const kBaseTemplateTweakEnabledKey = @"BaseTemplateTweakEnabled";

static BOOL BaseTemplateTweakEnabled(void) {
    return [[NSUserDefaults standardUserDefaults] boolForKey:kBaseTemplateTweakEnabledKey];
}

static void BaseTemplateTweakRegisterDefaults(void) {
    [[NSUserDefaults standardUserDefaults] registerDefaults:@{
        kBaseTemplateTweakEnabledKey: @YES,
    }];
}

%hook UIApplication

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    BaseTemplateTweakRegisterDefaults();

    if (BaseTemplateTweakEnabled()) {
        NSLog(@"[BaseTemplateTweak] App launch intercepted successfully.");
    }

    return %orig;
}

%end

// This file is intentionally kept minimal so it can be reused as a base for any
// iOS tweak. Replace the example `UIApplication` hook with your own target-specific
// hook and keep the rest of the build/package scaffolding intact.
//
// Typical next steps:
// - Hook a class or method needed for your target app.
// - Add or read preferences with NSUserDefaults.
// - Keep the bundle filter in BaseTemplateTweak.plist aligned with the target app.
// - Update the package metadata in control when you are ready to distribute it.

