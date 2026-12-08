//
//  MKScannerDeviceDatabaseManager.h
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/7.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

#import "MKScannerDeviceDBConfig.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKScannerDeviceDatabaseManager : NSObject

/// 创建数据库
/// @param config 数据库配置
+ (BOOL)initDataBaseWithConfig:(MKScannerDeviceDBConfig *)config;

/// 设备入库，key为mac地址，如果本地已经存在则覆盖，不存在则插入
/// @param deviceList 设备列表
/// @param config 数据库配置
/// @param sucBlock 成功回调
/// @param failedBlock 失败回调
+ (void)insertDeviceList:(NSArray *)deviceList
                  config:(MKScannerDeviceDBConfig *)config
                sucBlock:(void (^)(void))sucBlock
             failedBlock:(void (^)(NSError *error))failedBlock;

/// 根据mac地址删除本地设备
/// @param macAddress mac地址
/// @param config 数据库配置
/// @param sucBlock 成功回调
/// @param failedBlock 失败回调
+ (void)deleteDeviceWithMacAddress:(NSString *)macAddress
                            config:(MKScannerDeviceDBConfig *)config
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock;

/// 读取本地设备
/// @param config 数据库配置
/// @param sucBlock 成功回调
/// @param failedBlock 失败回调
+ (void)readLocalDeviceWithConfig:(MKScannerDeviceDBConfig *)config
                         sucBlock:(void (^)(NSArray *deviceList))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock;

/// 更新本地存储的名字
/// @param localName 名字
/// @param macAddress 本地存储的key
/// @param config 数据库配置
/// @param sucBlock 成功回调
/// @param failedBlock 失败回调
+ (void)updateLocalName:(NSString *)localName
             macAddress:(NSString *)macAddress
                 config:(MKScannerDeviceDBConfig *)config
               sucBlock:(void (^)(void))sucBlock
            failedBlock:(void (^)(NSError *error))failedBlock;

/// 根据mac地址更新本地数据库
/// @param clientID clientID
/// @param subscribedTopic 订阅主题
/// @param publishedTopic 发布主题
/// @param lwtStatus 用户是否打开了遗嘱功能
/// @param lwtTopic 遗言topic(用户打开了遗嘱功能的时候不能为空)
/// @param macAddress 本地存储的key
/// @param networkType 网络类型，没有该列的模块传nil
/// @param config 数据库配置
/// @param sucBlock 成功回调
/// @param failedBlock 失败回调
+ (void)updateClientID:(NSString *)clientID
       subscribedTopic:(NSString *)subscribedTopic
        publishedTopic:(NSString *)publishedTopic
             lwtStatus:(BOOL)lwtStatus
              lwtTopic:(NSString *)lwtTopic
            macAddress:(NSString *)macAddress
           networkType:(nullable NSString *)networkType
                config:(MKScannerDeviceDBConfig *)config
              sucBlock:(void (^)(void))sucBlock
           failedBlock:(void (^)(NSError *error))failedBlock;

@end

NS_ASSUME_NONNULL_END
