//
//  MKScannerConnectSuccessProtocol.h
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/7.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@protocol MKScannerConnectSuccessProtocol <NSObject>

/// 设备名字
@property (nonatomic, copy)NSString *deviceName;

/// 保存设备
/// @param sucBlock 成功回调
/// @param failedBlock 失败回调
- (void)saveDeviceWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock;

/// 保存成功后返回的页面类名
- (NSString *)backViewControllerClassName;

/// 添加成功的通知名，返回空则不发送通知
- (NSString *)addDeviceSuccessNotificationName;

/// 通知中携带的模型
- (id)deviceModelForNotification;

@end

NS_ASSUME_NONNULL_END
