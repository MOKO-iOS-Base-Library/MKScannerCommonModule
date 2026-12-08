//
//  MKScannerMQTTServerManager.h
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerServerConfigDefines.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKScannerMQTTServerManager : NSObject

@property (nonatomic, assign, readonly)MKScannerMQTTSessionManagerState state;

/// 服务器参数模型，由各个模块在启动的时候设置
@property (nonatomic, strong, nullable)id <MKScannerServerParamsManagerProtocol>serverParamsModel;

@property (nonatomic, strong, readonly, getter=currentServerParams, nullable)id <MKScannerServerParamsProtocol>serverParams;

@property (nonatomic, strong, readonly)NSMutableArray <id <MKScannerServerManagerProtocol>>*managerList;

/// MQTT日志文件名字
@property (nonatomic, copy)NSString *mqttLogName;

+ (MKScannerMQTTServerManager *)shared;

/// 销毁单例
+ (void)singleDealloc;

/// 将一个满足MKScannerServerManagerProtocol的对象加入到管理列表
/// @param dataManager MKScannerServerManagerProtocol
- (void)loadDataManager:(nonnull id <MKScannerServerManagerProtocol>)dataManager;

/// 将满足MKScannerServerManagerProtocol的对象移除管理列表
/// @param dataManager MKScannerServerManagerProtocol的对象
- (BOOL)removeDataManager:(nonnull id <MKScannerServerManagerProtocol>)dataManager;

/// 将参数保存到本地，下次启动通过该参数连接服务器
/// @param protocol protocol
- (BOOL)saveServerParams:(id <MKScannerServerParamsProtocol>)protocol;

/// 清除本地记录的设置信息
- (BOOL)clearLocalData;

#pragma mark - *****************************服务器交互部分******************************

/// 开始连接服务器，前提是必须服务器参数不能为空
- (BOOL)connect;

/// 如果是从壳工程进入的设备列表页面，接收不到需要网络改变导致需要联网的通知，所以需要走网络改变的流程
- (void)startWork;

- (void)disconnect;

/// 订阅主题
/// @param topicList topicList
- (void)subscriptions:(NSArray <NSString *>*)topicList;

- (void)clearAllSubscriptions;

/// 取消订阅主题
/// @param topicList topicList
- (void)unsubscriptions:(NSArray <NSString *>*)topicList;

- (void)sendData:(NSDictionary *)data
           topic:(NSString *)topic
        sucBlock:(void (^)(void))sucBlock
     failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
