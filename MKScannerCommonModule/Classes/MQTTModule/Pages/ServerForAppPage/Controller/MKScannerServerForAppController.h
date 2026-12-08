//
//  MKScannerServerForAppController.h
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/8.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKScannerBaseController.h"

#import "MKScannerServerForAppProtocol.h"

NS_ASSUME_NONNULL_BEGIN

@interface MKScannerServerForAppController : MKScannerBaseController

- (instancetype)initWithProtocol:(id <MKScannerServerForAppProtocol>)protocol;

@end

NS_ASSUME_NONNULL_END
