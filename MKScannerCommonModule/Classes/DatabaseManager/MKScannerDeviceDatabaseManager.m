//
//  MKScannerDeviceDatabaseManager.m
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/7.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKScannerDeviceDatabaseManager.h"

#import "FMDB.h"

#import "MKMacroDefines.h"

@implementation MKScannerDeviceDatabaseManager

+ (BOOL)initDataBaseWithConfig:(MKScannerDeviceDBConfig *)config {
    if (!config) {
        return NO;
    }
    FMDatabase* db = [FMDatabase databaseWithPath:kFilePath(config.dbName)];
    if (![db open]) {
        return NO;
    }
    NSString *sqlCreateTable = [self createTableSQLWithConfig:config];
    BOOL resCreate = [db executeUpdate:sqlCreateTable];
    if (!resCreate) {
        [db close];
        return NO;
    }
    return YES;
}

+ (void)insertDeviceList:(NSArray *)deviceList
                  config:(MKScannerDeviceDBConfig *)config
                sucBlock:(void (^)(void))sucBlock
             failedBlock:(void (^)(NSError *error))failedBlock {
    if (!deviceList || !config) {
        [self operationInsertFailedBlock:failedBlock];
        return ;
    }
    FMDatabase* db = [FMDatabase databaseWithPath:kFilePath(config.dbName)];
    if (![db open]) {
        [self operationInsertFailedBlock:failedBlock];
        return;
    }
    NSString *sqlCreateTable = [self createTableSQLWithConfig:config];
    BOOL resCreate = [db executeUpdate:sqlCreateTable];
    if (!resCreate) {
        [db close];
        [self operationInsertFailedBlock:failedBlock];
        return;
    }
    [[FMDatabaseQueue databaseQueueWithPath:kFilePath(config.dbName)] inDatabase:^(FMDatabase *db) {
        
        for (id device in deviceList) {
            NSString *macAddress = [self valueForColumn:@"macAddress" object:device];
            BOOL exist = NO;
            FMResultSet * result = [db executeQuery:[NSString stringWithFormat:@"select * from %@ where macAddress = ?",config.tableName],macAddress];
            while (result.next) {
                if ([macAddress isEqualToString:[result stringForColumn:@"macAddress"]]) {
                    exist = YES;
                }
            }
            if (exist) {
                //存在该设备，更新设备
                NSMutableArray *setItems = [NSMutableArray array];
                NSMutableArray *arguments = [NSMutableArray array];
                for (NSString *column in config.columns) {
                    if ([column isEqualToString:@"macAddress"]) {
                        continue;
                    }
                    [setItems addObject:[NSString stringWithFormat:@"%@ = ?",column]];
                    [arguments addObject:[self valueForColumn:column object:device]];
                }
                [arguments addObject:macAddress];
                NSString *sqlUpdate = [NSString stringWithFormat:@"UPDATE %@ SET %@ WHERE macAddress = ?",config.tableName,[setItems componentsJoinedByString:@", "]];
                [db executeUpdate:sqlUpdate withArgumentsInArray:arguments];
            }else{
                //不存在，插入设备
                NSMutableArray *columns = [NSMutableArray array];
                NSMutableArray *placeholders = [NSMutableArray array];
                NSMutableArray *arguments = [NSMutableArray array];
                for (NSString *column in config.columns) {
                    [columns addObject:column];
                    [placeholders addObject:@"?"];
                    [arguments addObject:[self valueForColumn:column object:device]];
                }
                NSString *sqlInsert = [NSString stringWithFormat:@"INSERT INTO %@ (%@) VALUES (%@)",config.tableName,[columns componentsJoinedByString:@","],[placeholders componentsJoinedByString:@","]];
                [db executeUpdate:sqlInsert withArgumentsInArray:arguments];
            }
        }
        
        if (sucBlock) {
            moko_dispatch_main_safe(^{
                sucBlock();
            });
        }
        [db close];
    }];
}

+ (void)deleteDeviceWithMacAddress:(NSString *)macAddress
                            config:(MKScannerDeviceDBConfig *)config
                          sucBlock:(void (^)(void))sucBlock
                       failedBlock:(void (^)(NSError *error))failedBlock {
    if (!ValidStr(macAddress) || !config) {
        [self operationDeleteFailedBlock:failedBlock];
        return;
    }
    
    [[FMDatabaseQueue databaseQueueWithPath:kFilePath(config.dbName)] inDatabase:^(FMDatabase *db) {
        
        BOOL result = [db executeUpdate:[NSString stringWithFormat:@"DELETE FROM %@ WHERE macAddress = ?",config.tableName],macAddress];
        if (!result) {
            [self operationDeleteFailedBlock:failedBlock];
            return;
        }
        if (sucBlock) {
            moko_dispatch_main_safe(^{
                sucBlock();
            });
        }
        [db close];
    }];
}

+ (void)readLocalDeviceWithConfig:(MKScannerDeviceDBConfig *)config
                         sucBlock:(void (^)(NSArray *deviceList))sucBlock
                      failedBlock:(void (^)(NSError *error))failedBlock {
    if (!config) {
        [self operationGetDataFailedBlock:failedBlock];
        return;
    }
    FMDatabase* db = [FMDatabase databaseWithPath:kFilePath(config.dbName)];
    if (![db open]) {
        [self operationGetDataFailedBlock:failedBlock];
        return;
    }
    [[FMDatabaseQueue databaseQueueWithPath:kFilePath(config.dbName)] inDatabase:^(FMDatabase *db) {
        NSMutableArray *tempDataList = [NSMutableArray array];
        FMResultSet * result = [db executeQuery:[NSString stringWithFormat:@"SELECT * FROM %@",config.tableName]];
        while ([result next]) {
            id dataModel = [[config.deviceClass alloc] init];
            for (NSString *column in config.columns) {
                [self setValue:[result stringForColumn:column] forColumn:column object:dataModel];
            }
            [tempDataList addObject:dataModel];
        }
        if (sucBlock) {
            moko_dispatch_main_safe(^{
                sucBlock(tempDataList);
            });
        }
        [db close];
    }];
}

+ (void)updateLocalName:(NSString *)localName
             macAddress:(NSString *)macAddress
                 config:(MKScannerDeviceDBConfig *)config
               sucBlock:(void (^)(void))sucBlock
            failedBlock:(void (^)(NSError *error))failedBlock {
    if (!ValidStr(localName) || !ValidStr(macAddress) || !config) {
        [self operationDeleteFailedBlock:failedBlock];
        return;
    }
    FMDatabase* db = [FMDatabase databaseWithPath:kFilePath(config.dbName)];
    if (![db open]) {
        [self operationInsertFailedBlock:failedBlock];
        return;
    }
    [[FMDatabaseQueue databaseQueueWithPath:kFilePath(config.dbName)] inDatabase:^(FMDatabase *db) {
        
        BOOL exist = NO;
        FMResultSet * result = [db executeQuery:[NSString stringWithFormat:@"select * from %@ where macAddress = ?",config.tableName],macAddress];
        while (result.next) {
            if ([macAddress isEqualToString:[result stringForColumn:@"macAddress"]]) {
                exist = YES;
            }
        }
        if (!exist) {
            [self operationUpdateFailedBlock:failedBlock];
            [db close];
            return;
        }
        //存在该设备，更新设备
        [db executeUpdate:[NSString stringWithFormat:@"UPDATE %@ SET deviceName = ? WHERE macAddress = ?",config.tableName],localName,macAddress];
        if (sucBlock) {
            moko_dispatch_main_safe(^{
                sucBlock();
            });
        }
        [db close];
    }];
}

+ (void)updateClientID:(NSString *)clientID
       subscribedTopic:(NSString *)subscribedTopic
        publishedTopic:(NSString *)publishedTopic
             lwtStatus:(BOOL)lwtStatus
              lwtTopic:(NSString *)lwtTopic
            macAddress:(NSString *)macAddress
           networkType:(nullable NSString *)networkType
                config:(MKScannerDeviceDBConfig *)config
              sucBlock:(void (^)(void))sucBlock
           failedBlock:(void (^)(NSError *error))failedBlock {
    if (!ValidStr(clientID) || !ValidStr(macAddress) || !ValidStr(subscribedTopic) || !ValidStr(publishedTopic) || !config) {
        [self operationDeleteFailedBlock:failedBlock];
        return;
    }
    if (lwtStatus && !ValidStr(lwtTopic)) {
        [self operationDeleteFailedBlock:failedBlock];
        return;
    }
    FMDatabase* db = [FMDatabase databaseWithPath:kFilePath(config.dbName)];
    if (![db open]) {
        [self operationInsertFailedBlock:failedBlock];
        return;
    }
    [[FMDatabaseQueue databaseQueueWithPath:kFilePath(config.dbName)] inDatabase:^(FMDatabase *db) {
        
        BOOL exist = NO;
        FMResultSet * result = [db executeQuery:[NSString stringWithFormat:@"select * from %@ where macAddress = ?",config.tableName],macAddress];
        while (result.next) {
            if ([macAddress isEqualToString:[result stringForColumn:@"macAddress"]]) {
                exist = YES;
            }
        }
        if (!exist) {
            [self operationUpdateFailedBlock:failedBlock];
            [db close];
            return;
        }
        //存在该设备，更新设备
        NSMutableArray *setItems = [NSMutableArray array];
        NSMutableArray *arguments = [NSMutableArray array];
        [setItems addObject:@"clientID = ?"];
        [arguments addObject:SafeStr(clientID)];
        [setItems addObject:@"subscribedTopic = ?"];
        [arguments addObject:SafeStr(subscribedTopic)];
        [setItems addObject:@"publishedTopic = ?"];
        [arguments addObject:SafeStr(publishedTopic)];
        if ([config.columns containsObject:@"lwtStatus"]) {
            [setItems addObject:@"lwtStatus = ?"];
            [arguments addObject:(lwtStatus ? @"1" : @"0")];
        }
        if ([config.columns containsObject:@"lwtTopic"]) {
            [setItems addObject:@"lwtTopic = ?"];
            [arguments addObject:SafeStr(lwtTopic)];
        }
        if ([config.columns containsObject:@"networkType"]) {
            [setItems addObject:@"networkType = ?"];
            [arguments addObject:SafeStr(networkType)];
        }
        [arguments addObject:SafeStr(macAddress)];
        NSString *sqlUpdate = [NSString stringWithFormat:@"UPDATE %@ SET %@ WHERE macAddress = ?",config.tableName,[setItems componentsJoinedByString:@", "]];
        [db executeUpdate:sqlUpdate withArgumentsInArray:arguments];
        if (sucBlock) {
            moko_dispatch_main_safe(^{
                sucBlock();
            });
        }
        [db close];
    }];
}

#pragma mark - private method
+ (NSString *)createTableSQLWithConfig:(MKScannerDeviceDBConfig *)config {
    NSMutableArray *items = [NSMutableArray array];
    for (NSString *column in config.columns) {
        [items addObject:[NSString stringWithFormat:@"%@ text",column]];
    }
    return [NSString stringWithFormat:@"create table if not exists %@ (%@)",config.tableName,[items componentsJoinedByString:@","]];
}

+ (NSString *)valueForColumn:(NSString *)column object:(id)object {
    if (![object respondsToSelector:NSSelectorFromString(column)]) {
        return @"";
    }
    id value = [object valueForKey:column];
    if ([column isEqualToString:@"lwtStatus"]) {
        return ([value boolValue] ? @"1" : @"0");
    }
    if (!value) {
        return @"";
    }
    return [NSString stringWithFormat:@"%@",value];
}

+ (void)setValue:(NSString *)value forColumn:(NSString *)column object:(id)object {
    if (![object respondsToSelector:NSSelectorFromString(column)]) {
        return;
    }
    if ([column isEqualToString:@"lwtStatus"]) {
        [object setValue:@([value integerValue] == 1) forKey:column];
        return;
    }
    [object setValue:SafeStr(value) forKey:column];
}

+ (void)operationFailedBlock:(void (^)(NSError *error))block msg:(NSString *)msg{
    if (block) {
        NSError *error = [[NSError alloc] initWithDomain:@"com.moko.databaseOperation"
                                                    code:-111111
                                                userInfo:@{@"errorInfo":msg}];
        moko_dispatch_main_safe(^{
            block(error);
        });
    }
}

+ (void)operationInsertFailedBlock:(void (^)(NSError *error))block{
    [self operationFailedBlock:block msg:@"insert data error"];
}

+ (void)operationUpdateFailedBlock:(void (^)(NSError *error))block{
    [self operationFailedBlock:block msg:@"update data error"];
}

+ (void)operationDeleteFailedBlock:(void (^)(NSError *error))block{
    [self operationFailedBlock:block msg:@"fail to delete"];
}

+ (void)operationGetDataFailedBlock:(void (^)(NSError *error))block{
    [self operationFailedBlock:block msg:@"get data error"];
}

@end
