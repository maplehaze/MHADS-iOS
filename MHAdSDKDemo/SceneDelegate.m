
#import "SceneDelegate.h"
#import "AppDelegate.h"
#import "MHMainViewController.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene
willConnectToSession:(UISceneSession *)session
      options:(UISceneConnectionOptions *)connectionOptions {

    if (![scene isKindOfClass:[UIWindowScene class]]) {
        return;
    }

    UIWindowScene *windowScene = (UIWindowScene *)scene;

    self.window = [[UIWindow alloc] initWithWindowScene:windowScene];

    self.window.backgroundColor = [UIColor whiteColor];

    MHMainViewController *vc =
    [[MHMainViewController alloc] init];

    UINavigationController *navigationController =
    [[UINavigationController alloc] initWithRootViewController:vc];

    self.window.rootViewController = navigationController;

    [self.window makeKeyAndVisible];

    // 通知 AppDelegate：当前 Scene 的窗口已经创建
    AppDelegate *appDelegate =
    (AppDelegate *)[UIApplication sharedApplication].delegate;

    [appDelegate sceneDidConnectWithWindow:self.window];
}

- (void)sceneDidBecomeActive:(UIScene *)scene {
}

- (void)sceneWillResignActive:(UIScene *)scene {
}

- (void)sceneWillEnterForeground:(UIScene *)scene {
}

- (void)sceneDidEnterBackground:(UIScene *)scene {
}

- (void)sceneDidDisconnect:(UIScene *)scene {

    AppDelegate *appDelegate =
    (AppDelegate *)[UIApplication sharedApplication].delegate;

    if (appDelegate.activeWindow == self.window) {
        appDelegate.activeWindow = nil;
    }
}

@end
