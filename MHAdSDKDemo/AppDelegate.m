
#import "AppDelegate.h"
#import <AppTrackingTransparency/AppTrackingTransparency.h>
#import <MHAdSDK/MHAdSDK.h>
#import "UIView+toast.h"
#import <CoreLocation/CoreLocation.h>

@interface AppDelegate () <MHSplashAdDelegete>

@property (nonatomic, strong) MHSplashAd *splashAd;

#pragma mark - 模拟多线程请求

@property (nonatomic, assign) NSInteger loadTimes;
@property (nonatomic, strong) dispatch_source_t timer;
@property (nonatomic, assign) NSInteger deviceCount;
@property (nonatomic, assign) NSInteger totalExecuteCount;
@property (nonatomic, assign) NSInteger roopTime;

@property (nonatomic, strong) CLLocationManager *locationManager;

@end

@implementation AppDelegate

#pragma mark - UIApplicationDelegate

- (BOOL)application:(UIApplication *)application
didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {

    // 导航栏外观配置
    if (@available(iOS 13.0, *)) {

        UINavigationBarAppearance *appearance =
        [[UINavigationBarAppearance alloc] init];

        [appearance configureWithOpaqueBackground];

        appearance.backgroundColor =
        [UIColor colorWithRed:226/255.0
                        green:142/255.0
                         blue:100/255.0
                        alpha:1];

        [UINavigationBar appearance].standardAppearance = appearance;
        [UINavigationBar appearance].scrollEdgeAppearance = appearance;
        [UINavigationBar appearance].compactAppearance = appearance;

    } else {

        [[UINavigationBar appearance] setBarTintColor:[UIColor redColor]];
        [[UINavigationBar appearance] setTranslucent:NO];

        [[UINavigationBar appearance] setTitleTextAttributes:@{
            NSForegroundColorAttributeName: [UIColor whiteColor]
        }];
    }

    self.loadTimes = 0;
    self.totalExecuteCount = 1;
    self.deviceCount = 50;
    self.roopTime = 1;

    // MHAdSDK 初始化
    [self configMHAd];

    [[MHAdManager sharedManager] registerApp];

    NSLog(@"MHAdSDK version: %@",
          [[MHAdManager sharedManager] version]);

    // 延迟请求定位权限和 ATT
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW,
                                 (int64_t)(5 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{

        self.locationManager = [[CLLocationManager alloc] init];
        self.locationManager.desiredAccuracy = kCLLocationAccuracyKilometer;

        [self.locationManager requestWhenInUseAuthorization];

        if (@available(iOS 14, *)) {

            [ATTrackingManager requestTrackingAuthorizationWithCompletionHandler:
             ^(ATTrackingManagerAuthorizationStatus status) {

                if (status == ATTrackingManagerAuthorizationStatusAuthorized) {

                } else {

                    NSLog(@"MHAdManager error: 无法请求到IDFA。");
                }
            }];

        } else {

            NSLog(@"MHAdManager error: iOS 版本较低,无法正常获取IDFA.");
        }
    });

    // 注意：
    // 这里不再创建 UIWindow。
    // UIWindow 和根控制器交给 SceneDelegate 管理。

    return YES;
}

#pragma mark - Scene 生命周期回调

/// SceneDelegate 创建窗口后调用
- (void)sceneDidConnectWithWindow:(UIWindow *)window {

    self.activeWindow = window;

    // 窗口创建完成后再执行广告加载
    [self loadAllAd];
}

#pragma mark - MHAdSDK 配置

- (void)configMHAd {

    [MHAdConfiguration sharedConfig].appID = @"10016";

    [MHAdConfiguration sharedConfig].aliAaid = @"test_ali_aaid";

    [MHAdConfiguration sharedConfig].allowShake = NO;
    [MHAdConfiguration sharedConfig].allowLocation = NO;
}

#pragma mark - 广告加载

- (void)loadAllAd {

    // 并行加载原生广告和激励视频广告

    // [self loadSplashAd];
}

- (void)loadSplashAd {

    self.splashAd = [[MHSplashAd alloc] initWithPlacementID:@"64117"];

    self.splashAd.delegate = self;

    [self.splashAd loadAd];
}

#pragma mark - 获取 App 图标

- (UIImage *)getAppIcon {

    NSDictionary *infoDictionary =
    [[NSBundle mainBundle] infoDictionary];

    NSDictionary *iconsDictionary =
    infoDictionary[@"CFBundleIcons"];

    NSDictionary *primaryIconsDictionary =
    iconsDictionary[@"CFBundlePrimaryIcon"];

    NSArray *iconFiles =
    primaryIconsDictionary[@"CFBundleIconFiles"];

    NSString *iconName = [iconFiles lastObject];

    return [UIImage imageNamed:iconName];
}

#pragma mark - MHSplashAdDelegate

- (void)splashAdDidLoad:(MHSplashAd *)splashAd
            placementID:(NSString *)placementID {

    UILabel *customSkipLabel = [[UILabel alloc] init];

    customSkipLabel.tag = 1301;
    customSkipLabel.text = @"自定义关闭";
    customSkipLabel.userInteractionEnabled = YES;

    [customSkipLabel sizeToFit];

    customSkipLabel.shadowOffset = CGSizeMake(1.0f, 1.0f);
    customSkipLabel.shadowColor = [UIColor grayColor];
    customSkipLabel.textColor = [UIColor whiteColor];

    customSkipLabel.frame =
    CGRectMake(CGRectGetWidth(self.activeWindow.bounds) -
               customSkipLabel.frame.size.width - 10,
               50,
               customSkipLabel.frame.size.width,
               customSkipLabel.frame.size.height);

    UIView *bottomView =
    [[UIView alloc] initWithFrame:
     CGRectMake(0, 0,
                CGRectGetWidth(self.activeWindow.bounds),
                120)];

    bottomView.backgroundColor = [UIColor whiteColor];

    UIImageView *logoImageView =
    [[UIImageView alloc] initWithImage:[self getAppIcon]];

    logoImageView.frame = CGRectMake(0, 0, 80, 80);
    logoImageView.center = bottomView.center;

    [bottomView addSubview:logoImageView];

    // 上报竞胜
    [self.splashAd sendWinNotification:100];

    // 使用当前 Scene 的 Window 展示开屏广告
    if (self.activeWindow) {

        [splashAd showInWindow:self.activeWindow
                withBottomView:bottomView
                      skipView:nil];

    } else {

        NSLog(@"MHAdSDK error: 当前 Window 不存在，无法展示开屏广告。");
    }
}

- (void)splashAdLoadFailed:(MHSplashAd *)splashAd
                 errorCode:(NSInteger)errorCode
              errorMessage:(NSString *)errorMessage {

    UIView *view = self.activeWindow.rootViewController.view;

    [view makeToast:errorMessage
           duration:2.0F
           position:CSToastPositionCenter];
}

- (void)splashAdDidAppear:(MHSplashAd *)splashAd
              placementID:(NSString *)placementID {

    NSLog(@"AppDelegate 开屏广告展现");
}

- (void)splashAdDidClicked:(MHSplashAd *)splashAd
               placementID:(NSString *)placementID {

    NSLog(@"AppDelegate 开屏广告点击");
}

- (void)splashAdDidSkipped:(MHSplashAd *)splashAd
               placementID:(NSString *)placementID {

    NSLog(@"AppDelegate 开屏广告跳过");
}

- (void)splashAdDidDisappear:(MHSplashAd *)splashAd
                 placementID:(NSString *)placementID {

    NSLog(@"AppDelegate 开屏广告结束");
}

@end
