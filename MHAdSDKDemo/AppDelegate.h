//
//  AppDelegate.h
//  MHAdSDKDemo
//
//  Created by Abenx on 2021/9/8.
//

#import <UIKit/UIKit.h>

@interface AppDelegate : UIResponder <UIApplicationDelegate>

@property (nonatomic, weak) UIWindow *activeWindow;

/// Scene 创建完成后调用
- (void)sceneDidConnectWithWindow:(UIWindow *)window;

@end
