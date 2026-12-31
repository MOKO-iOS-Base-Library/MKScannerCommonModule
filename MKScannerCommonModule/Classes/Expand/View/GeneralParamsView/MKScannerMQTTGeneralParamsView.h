//
//  MKScannerMQTTGeneralParamsView.h
//  MKScannerCommonModule
//
//  Created by aa on 2026/12/31.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKScannerMQTTGeneralParamsViewModel : NSObject

@property (nonatomic, assign)BOOL cleanSession;

/// Config CMD Qos，0、1、2，对应指令0X27
@property (nonatomic, assign)NSInteger cmdQos;

/// ADV Publish Qos，0、1、2，对应指令0X35
@property (nonatomic, assign)NSInteger advPublishQos;

/// 10-120，单位s
@property (nonatomic, copy)NSString *keepAlive;

/// TH Logger Report Qos，0、1、2，对应指令0X36
@property (nonatomic, assign)NSInteger thLoggerQos;

@end

@protocol MKScannerMQTTGeneralParamsViewDelegate <NSObject>

- (void)mk_scanner_mqtt_generalParams_cleanSessionStatusChanged:(BOOL)isOn;

/// Qos发生改变
/// @param qos qos
/// @param qosType 0:Config CMD Qos(0X27)   1:ADV Publish Qos(0X35)   2:TH Logger Report Qos(0X36)
- (void)mk_scanner_mqtt_generalParams_qosChanged:(NSInteger)qos qosType:(NSInteger)qosType;

- (void)mk_scanner_mqtt_generalParams_keepAliveChanged:(NSString *)keepAlive;

/// Advanced开关，仅控制扩展项展示，不对应设备指令
- (void)mk_scanner_mqtt_generalParams_advancedStatusChanged:(BOOL)isOn;

@end

@interface MKScannerMQTTGeneralParamsView : UIView

@property (nonatomic, strong)MKScannerMQTTGeneralParamsViewModel *dataModel;

@property (nonatomic, weak)id <MKScannerMQTTGeneralParamsViewDelegate>delegate;

@end

NS_ASSUME_NONNULL_END
