//
//  MHNativeAdView.h
//  MHAdSDK
//
//  Created by Abenx on 2021/9/14.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class MHNativeAdModel;
@class MHNativeAdMediaView;
@protocol MHNativeAdViewDelegate;

@interface MHNativeAdView : UIView

@property(nonatomic, weak) id<MHNativeAdViewDelegate> delegate;

@property(nonatomic, strong) MHNativeAdModel *nativeAdModel;

@property (nonatomic, weak) UIView *adView;

/// 原生广告媒体视图（视频广告返回播放器视图，图片广告返回 nil）请在曝光之后获取
/// registerContainer 时绑定数据,根据是不是videoAd来创建 mediaView
/// 所以 registerContainer 之前调用为空
@property(nonatomic, strong, readonly, nullable) MHNativeAdMediaView *mediaView;

/// 视频结束页"查看详情"按钮是否显示，默认 NO（隐藏）
@property (nonatomic, assign) BOOL videoPlayFinishClickEnable;

@end

@protocol MHNativeAdViewDelegate <NSObject>

- (void)adViewDidAppear:(MHNativeAdView *)adView
      withNativeAdModel:(MHNativeAdModel *)nativeAdModel;

@end

NS_ASSUME_NONNULL_END
