//
//  MKScannerDeviceDBConfig.h
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/7.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKScannerDeviceDBConfig : NSObject

/// 数据库文件名，例如 @"GWDeviceDB"
@property (nonatomic, copy, readonly)NSString *dbName;

/// 数据表名，例如 @"GWDeviceTable"
@property (nonatomic, copy, readonly)NSString *tableName;

/// 入库时实例化的模型类，必须是当前模块的MKScannerDeviceModel子类
@property (nonatomic, assign, readonly)Class deviceClass;

/// 可选列，支持networkType、deviceID、lwtStatus、lwtTopic
@property (nonatomic, copy, readonly)NSArray<NSString *> *extraColumns;

/// 建表和写入时的完整列顺序
@property (nonatomic, copy, readonly)NSArray<NSString *> *columns;

/// 通用配置
/// @param dbName 数据库文件名
/// @param tableName 数据表名
/// @param deviceClass 模型类
/// @param extraColumns 可选列，例如 @[@"networkType", @"lwtStatus", @"lwtTopic"]
+ (instancetype)configWithDBName:(NSString *)dbName
                       tableName:(NSString *)tableName
                     deviceClass:(Class)deviceClass
                    extraColumns:(NSArray<NSString *> *)extraColumns;

@end

NS_ASSUME_NONNULL_END
