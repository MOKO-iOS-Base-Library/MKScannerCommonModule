//
//  MKScannerConnectSuccessController.h
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/7.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKScannerBaseController.h"

#import "MKScannerConnectSuccessProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKScannerConnectSuccessController : MKScannerBaseController

/// 初始化
/// @param protocol 添加设备的协议实现
- (instancetype)initWithProtocol:(id <MKScannerConnectSuccessProtocol>)protocol;

@end

NS_ASSUME_NONNULL_END
