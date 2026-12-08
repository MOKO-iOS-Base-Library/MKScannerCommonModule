//
//  MKScannerDeviceDBConfig.m
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/7.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKScannerDeviceDBConfig.h"

@interface MKScannerDeviceDBConfig ()

@property (nonatomic, copy)NSString *dbName;

@property (nonatomic, copy)NSString *tableName;

@property (nonatomic, assign)Class deviceClass;

@property (nonatomic, copy)NSArray<NSString *> *extraColumns;

@property (nonatomic, copy)NSArray<NSString *> *columns;

@end

@implementation MKScannerDeviceDBConfig

+ (instancetype)configWithDBName:(NSString *)dbName
                       tableName:(NSString *)tableName
                     deviceClass:(Class)deviceClass
                    extraColumns:(NSArray<NSString *> *)extraColumns {
    MKScannerDeviceDBConfig *config = [[MKScannerDeviceDBConfig alloc] init];
    config.dbName = dbName;
    config.tableName = tableName;
    config.deviceClass = deviceClass;
    config.extraColumns = extraColumns;
    config.columns = [self columnsWithExtraColumns:extraColumns];
    return config;
}

+ (NSArray<NSString *> *)columnsWithExtraColumns:(NSArray<NSString *> *)extraColumns {
    NSMutableArray *columns = [NSMutableArray arrayWithObject:@"deviceType"];
    if ([extraColumns containsObject:@"networkType"]) {
        [columns addObject:@"networkType"];
    }
    if ([extraColumns containsObject:@"deviceID"]) {
        [columns addObject:@"deviceID"];
    }
    [columns addObjectsFromArray:@[@"clientID",@"deviceName",@"subscribedTopic",@"publishedTopic",@"macAddress"]];
    if ([extraColumns containsObject:@"lwtStatus"]) {
        [columns addObject:@"lwtStatus"];
    }
    if ([extraColumns containsObject:@"lwtTopic"]) {
        [columns addObject:@"lwtTopic"];
    }
    return columns;
}

@end
