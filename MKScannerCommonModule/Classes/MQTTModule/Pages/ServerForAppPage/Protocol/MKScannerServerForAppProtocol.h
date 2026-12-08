//
//  MKScannerServerForAppProtocol.h
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerServerConfigDefines.h"

#import "MKScannerExcelProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@protocol MKScannerServerForAppProtocol <MKScannerServerParamsProtocol,MKScannerExcelAppProtocol>

/// 清除所有参数
- (void)clearAllParams;

/// 校验参数，如果有问题则提示具体问题，如果参数全部校验通过则返回空
- (NSString *)checkParams;

/// 更新数据
/// @param json 导入的配置文件解析结果
- (void)updateValue:(NSDictionary *)json;

/// 保存服务器参数并且连接服务器
- (void)saveServerParamsAndConnect;

/// 断开服务器
- (void)disconnectServer;

/// 当前的连接状态
- (MKScannerMQTTSessionManagerState)sessionState;

/// 连接状态发生改变的通知名
- (NSString *)sessionStateChangedNotificationName;

/// 连接成功需要刷新topic的通知名
- (NSString *)needReloadTopicsNotificationName;

/// 连接失败的通知名
- (NSString *)connectFailedNotificationName;

@end

NS_ASSUME_NONNULL_END
