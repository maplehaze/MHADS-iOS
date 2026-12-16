#source 'https://github.com/CocoaPods/Specs.git'
source 'https://mirrors.tuna.tsinghua.edu.cn/git/CocoaPods/Specs.git'
source 'https://github.com/maplehaze/MHADS-iOS.git'

platform :ios, '11.0'

target 'MHAdSDK' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for MHAdSDK
  
  target 'MHAdSDKDemo' do
    pod 'MHAdSDK', '~> 1.5.0'
    #pod 'MJRefresh'
    pod 'iAdSDK_NoUDID', '~> 2.9.109'
    pod 'GDTMobSDK', '4.16.11'
    pod 'KSAdSDK', '~> 5.5.10.1'
    pod 'Ads-CN', '~> 7.4.0.9'
    
    # jdsdk
    pod 'JADYun', '~> 2.6.10'
    pod 'JADYunMotion', '~> 2.6.10'
    
    pod 'WechatOpenSDK', '2.0.4'
    
  end

  
end


# 统一设置 Pods 中低于 iOS 15 的 Target
post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      current = config.build_settings['IPHONEOS_DEPLOYMENT_TARGET']

      if current.nil? || Gem::Version.new(current) < Gem::Version.new('15.0')
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
      end
    end
  end
end
