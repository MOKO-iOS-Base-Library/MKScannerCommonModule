//
//  MKScannerMQTTGeneralParamsView.m
//  MKScannerCommonModule
//
//  Created by aa on 2026/12/31.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKScannerMQTTGeneralParamsView.h"

#import "Masonry.h"

#import "MKMacroDefines.h"
#import "NSString+MKAdd.h"
#import "UISegmentedControl+MKAdd.h"

#import "MKCustomUIAdopter.h"
#import "MKTextField.h"

static CGFloat const generalViewRowHeight = 30.f;

static CGFloat const generalViewSegmentLeft = 165.f;

static NSString *const advancedNoteMsg = @"The Quality of Service (QoS) for the reporting of historical T&H data from MK sensors to the MQTT Broker.";

@implementation MKScannerMQTTGeneralParamsViewModel
@end

@interface MKScannerMQTTGeneralParamsView ()

@property (nonatomic, strong)UILabel *cleanLabel;

@property (nonatomic, strong)UIButton *cleanButton;

@property (nonatomic, strong)UILabel *cmdQosLabel;

@property (nonatomic, strong)UISegmentedControl *cmdQosSegment;

@property (nonatomic, strong)UILabel *advPublishQosLabel;

@property (nonatomic, strong)UISegmentedControl *advPublishQosSegment;

@property (nonatomic, strong)UILabel *keepAliveLabel;

@property (nonatomic, strong)MKTextField *keepAliveTextField;

@property (nonatomic, strong)UILabel *unitLabel;

@property (nonatomic, strong)UIView *advancedView;

@property (nonatomic, strong)UILabel *advancedLabel;

@property (nonatomic, strong)UIButton *advancedButton;

@property (nonatomic, strong)UILabel *thLoggerQosLabel;

@property (nonatomic, strong)UISegmentedControl *thLoggerQosSegment;

@property (nonatomic, strong)UILabel *advancedNoteLabel;

/// Advanced仅控制扩展项展示，不对应设备指令，默认关闭
@property (nonatomic, assign)BOOL advanced;

@end

@implementation MKScannerMQTTGeneralParamsView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self addSubview:self.cleanLabel];
        [self addSubview:self.cleanButton];
        [self addSubview:self.cmdQosLabel];
        [self addSubview:self.cmdQosSegment];
        [self addSubview:self.advPublishQosLabel];
        [self addSubview:self.advPublishQosSegment];
        [self addSubview:self.keepAliveLabel];
        [self addSubview:self.keepAliveTextField];
        [self addSubview:self.unitLabel];
        [self addSubview:self.advancedView];
        [self.advancedView addSubview:self.advancedLabel];
        [self.advancedView addSubview:self.advancedButton];
        [self addSubview:self.thLoggerQosLabel];
        [self addSubview:self.thLoggerQosSegment];
        [self addSubview:self.advancedNoteLabel];
        [self updateAdvancedViewsHidden];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.cleanButton mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15.f);
        make.width.mas_equalTo(40.f);
        make.top.mas_equalTo(10.f);
        make.height.mas_equalTo(generalViewRowHeight);
    }];
    [self.cleanLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(self.cleanButton.mas_left).mas_offset(-15.f);
        make.centerY.mas_equalTo(self.cleanButton.mas_centerY);
        make.height.mas_equalTo(MKFont(14.f).lineHeight);
    }];
    [self.cmdQosSegment mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(generalViewSegmentLeft);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.cleanButton.mas_bottom).mas_offset(8.f);
        make.height.mas_equalTo(generalViewRowHeight);
    }];
    [self.cmdQosLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(self.cmdQosSegment.mas_left).mas_offset(-10.f);
        make.centerY.mas_equalTo(self.cmdQosSegment.mas_centerY);
        make.height.mas_equalTo(MKFont(14.f).lineHeight);
    }];
    [self.advPublishQosSegment mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(generalViewSegmentLeft);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.cmdQosSegment.mas_bottom).mas_offset(8.f);
        make.height.mas_equalTo(generalViewRowHeight);
    }];
    [self.advPublishQosLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(self.advPublishQosSegment.mas_left).mas_offset(-10.f);
        make.centerY.mas_equalTo(self.advPublishQosSegment.mas_centerY);
        make.height.mas_equalTo(MKFont(14.f).lineHeight);
    }];
    [self.unitLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15.f);
        make.width.mas_equalTo(20.f);
        make.centerY.mas_equalTo(self.keepAliveTextField.mas_centerY);
        make.height.mas_equalTo(MKFont(13.f).lineHeight);
    }];
    [self.keepAliveTextField mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(generalViewSegmentLeft);
        make.right.mas_equalTo(self.unitLabel.mas_left).mas_offset(-5.f);
        make.top.mas_equalTo(self.advPublishQosSegment.mas_bottom).mas_offset(8.f);
        make.height.mas_equalTo(generalViewRowHeight);
    }];
    [self.keepAliveLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(self.keepAliveTextField.mas_left).mas_offset(-10.f);
        make.centerY.mas_equalTo(self.keepAliveTextField.mas_centerY);
        make.height.mas_equalTo(MKFont(14.f).lineHeight);
    }];
    [self.advancedView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.right.mas_equalTo(0);
        make.top.mas_equalTo(self.keepAliveTextField.mas_bottom).mas_offset(10.f);
        make.height.mas_equalTo(44.f);
    }];
    [self.advancedButton mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15.f);
        make.width.mas_equalTo(40.f);
        make.centerY.mas_equalTo(self.advancedView.mas_centerY);
        make.height.mas_equalTo(generalViewRowHeight);
    }];
    [self.advancedLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(self.advancedButton.mas_left).mas_offset(-15.f);
        make.centerY.mas_equalTo(self.advancedButton.mas_centerY);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    [self.thLoggerQosSegment mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(generalViewSegmentLeft);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.advancedView.mas_bottom).mas_offset(8.f);
        make.height.mas_equalTo(generalViewRowHeight);
    }];
    [self.thLoggerQosLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(self.thLoggerQosSegment.mas_left).mas_offset(-10.f);
        make.centerY.mas_equalTo(self.thLoggerQosSegment.mas_centerY);
        make.height.mas_equalTo(MKFont(14.f).lineHeight);
    }];
    [self.advancedNoteLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.mas_equalTo(self.thLoggerQosSegment.mas_bottom).mas_offset(5.f);
    }];
}

#pragma mark - event method
- (void)cleanButtonPressed {
    self.cleanButton.selected = !self.cleanButton.selected;
    [self updateCleanButtonIcon];
    if ([self.delegate respondsToSelector:@selector(mk_scanner_mqtt_generalParams_cleanSessionStatusChanged:)]) {
        [self.delegate mk_scanner_mqtt_generalParams_cleanSessionStatusChanged:self.cleanButton.selected];
    }
}

- (void)cmdQosSegmentChanged {
    if ([self.delegate respondsToSelector:@selector(mk_scanner_mqtt_generalParams_qosChanged:qosType:)]) {
        [self.delegate mk_scanner_mqtt_generalParams_qosChanged:self.cmdQosSegment.selectedSegmentIndex qosType:0];
    }
}

- (void)advPublishQosSegmentChanged {
    if ([self.delegate respondsToSelector:@selector(mk_scanner_mqtt_generalParams_qosChanged:qosType:)]) {
        [self.delegate mk_scanner_mqtt_generalParams_qosChanged:self.advPublishQosSegment.selectedSegmentIndex qosType:1];
    }
}

- (void)thLoggerQosSegmentChanged {
    if ([self.delegate respondsToSelector:@selector(mk_scanner_mqtt_generalParams_qosChanged:qosType:)]) {
        [self.delegate mk_scanner_mqtt_generalParams_qosChanged:self.thLoggerQosSegment.selectedSegmentIndex qosType:2];
    }
}

- (void)advancedButtonPressed {
    self.advanced = !self.advanced;
    [self updateAdvancedButtonIcon];
    [self updateAdvancedViewsHidden];
    if ([self.delegate respondsToSelector:@selector(mk_scanner_mqtt_generalParams_advancedStatusChanged:)]) {
        [self.delegate mk_scanner_mqtt_generalParams_advancedStatusChanged:self.advanced];
    }
}

#pragma mark - setter
- (void)setDataModel:(MKScannerMQTTGeneralParamsViewModel *)dataModel {
    _dataModel = nil;
    _dataModel = dataModel;
    if (!_dataModel || ![_dataModel isKindOfClass:MKScannerMQTTGeneralParamsViewModel.class]) {
        return;
    }
    self.cleanButton.selected = _dataModel.cleanSession;
    [self updateCleanButtonIcon];
    self.cmdQosSegment.selectedSegmentIndex = _dataModel.cmdQos;
    self.advPublishQosSegment.selectedSegmentIndex = _dataModel.advPublishQos;
    self.thLoggerQosSegment.selectedSegmentIndex = _dataModel.thLoggerQos;
    self.keepAliveTextField.text = SafeStr(_dataModel.keepAlive);
}

#pragma mark - private method
- (void)updateCleanButtonIcon {
    UIImage *icon = (self.cleanButton.selected ? LOADICON(@"MKScannerCommonModule", @"MKScannerMQTTGeneralParamsView", @"mk_scanner_switchSelectedIcon.png") : LOADICON(@"MKScannerCommonModule", @"MKScannerMQTTGeneralParamsView", @"mk_scanner_switchUnselectedIcon.png"));
    [self.cleanButton setImage:icon forState:UIControlStateNormal];
}

- (void)updateAdvancedButtonIcon {
    self.advancedButton.selected = self.advanced;
    UIImage *icon = (self.advancedButton.selected ? LOADICON(@"MKScannerCommonModule", @"MKScannerMQTTGeneralParamsView", @"mk_scanner_switchSelectedIcon.png") : LOADICON(@"MKScannerCommonModule", @"MKScannerMQTTGeneralParamsView", @"mk_scanner_switchUnselectedIcon.png"));
    [self.advancedButton setImage:icon forState:UIControlStateNormal];
}

- (void)updateAdvancedViewsHidden {
    self.thLoggerQosLabel.hidden = !self.advanced;
    self.thLoggerQosSegment.hidden = !self.advanced;
    self.advancedNoteLabel.hidden = !self.advanced;
}

#pragma mark - getter
- (UILabel *)cleanLabel {
    if (!_cleanLabel) {
        _cleanLabel = [self msgLabelWithMsg:@"Clean Session" font:MKFont(14.f)];
    }
    return _cleanLabel;
}

- (UIButton *)cleanButton {
    if (!_cleanButton) {
        _cleanButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [_cleanButton setImage:LOADICON(@"MKScannerCommonModule", @"MKScannerMQTTGeneralParamsView", @"mk_scanner_switchUnselectedIcon.png") forState:UIControlStateNormal];
        [_cleanButton addTarget:self
                         action:@selector(cleanButtonPressed)
               forControlEvents:UIControlEventTouchUpInside];
    }
    return _cleanButton;
}

- (UILabel *)cmdQosLabel {
    if (!_cmdQosLabel) {
        _cmdQosLabel = [self msgLabelWithMsg:@"Config CMD Qos" font:MKFont(14.f)];
    }
    return _cmdQosLabel;
}

- (UISegmentedControl *)cmdQosSegment {
    if (!_cmdQosSegment) {
        _cmdQosSegment = [self segmentWithAction:@selector(cmdQosSegmentChanged)];
    }
    return _cmdQosSegment;
}

- (UILabel *)advPublishQosLabel {
    if (!_advPublishQosLabel) {
        _advPublishQosLabel = [self msgLabelWithMsg:@"ADV Publish Qos" font:MKFont(14.f)];
    }
    return _advPublishQosLabel;
}

- (UISegmentedControl *)advPublishQosSegment {
    if (!_advPublishQosSegment) {
        _advPublishQosSegment = [self segmentWithAction:@selector(advPublishQosSegmentChanged)];
    }
    return _advPublishQosSegment;
}

- (UILabel *)keepAliveLabel {
    if (!_keepAliveLabel) {
        _keepAliveLabel = [self msgLabelWithMsg:@"Keep Alive" font:MKFont(14.f)];
    }
    return _keepAliveLabel;
}

- (MKTextField *)keepAliveTextField {
    if (!_keepAliveTextField) {
        _keepAliveTextField = [MKCustomUIAdopter customNormalTextFieldWithText:@""
                                                                   placeHolder:@"10-120"
                                                                      textType:mk_realNumberOnly];
        @weakify(self);
        _keepAliveTextField.textChangedBlock = ^(NSString * _Nonnull text) {
            @strongify(self);
            if ([self.delegate respondsToSelector:@selector(mk_scanner_mqtt_generalParams_keepAliveChanged:)]) {
                [self.delegate mk_scanner_mqtt_generalParams_keepAliveChanged:text];
            }
        };
        _keepAliveTextField.maxLength = 3;
    }
    return _keepAliveTextField;
}

- (UILabel *)unitLabel {
    if (!_unitLabel) {
        _unitLabel = [self msgLabelWithMsg:@"s" font:MKFont(13.f)];
    }
    return _unitLabel;
}

- (UIView *)advancedView {
    if (!_advancedView) {
        _advancedView = [[UIView alloc] init];
        _advancedView.backgroundColor = RGBCOLOR(242, 242, 242);
    }
    return _advancedView;
}

- (UILabel *)advancedLabel {
    if (!_advancedLabel) {
        _advancedLabel = [self msgLabelWithMsg:@"Advanced" font:MKFont(15.f)];
    }
    return _advancedLabel;
}

- (UIButton *)advancedButton {
    if (!_advancedButton) {
        _advancedButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [_advancedButton setImage:LOADICON(@"MKScannerCommonModule", @"MKScannerMQTTGeneralParamsView", @"mk_scanner_switchUnselectedIcon.png") forState:UIControlStateNormal];
        [_advancedButton addTarget:self
                            action:@selector(advancedButtonPressed)
                  forControlEvents:UIControlEventTouchUpInside];
    }
    return _advancedButton;
}

- (UILabel *)thLoggerQosLabel {
    if (!_thLoggerQosLabel) {
        _thLoggerQosLabel = [self msgLabelWithMsg:@"TH Logger Report Qos" font:MKFont(14.f)];
        _thLoggerQosLabel.adjustsFontSizeToFitWidth = YES;
        _thLoggerQosLabel.minimumScaleFactor = 0.7f;
    }
    return _thLoggerQosLabel;
}

- (UISegmentedControl *)thLoggerQosSegment {
    if (!_thLoggerQosSegment) {
        _thLoggerQosSegment = [self segmentWithAction:@selector(thLoggerQosSegmentChanged)];
    }
    return _thLoggerQosSegment;
}

- (UILabel *)advancedNoteLabel {
    if (!_advancedNoteLabel) {
        _advancedNoteLabel = [self msgLabelWithMsg:advancedNoteMsg font:MKFont(13.f)];
        _advancedNoteLabel.textColor = RGBCOLOR(160, 160, 160);
        _advancedNoteLabel.numberOfLines = 0;
    }
    return _advancedNoteLabel;
}

- (UISegmentedControl *)segmentWithAction:(SEL)action {
    UISegmentedControl *segment = [[UISegmentedControl alloc] initWithItems:@[@"0",@"1",@"2"]];
    [segment mk_setTintColor:NAVBAR_COLOR_MACROS];
    [segment addTarget:self
                action:action
      forControlEvents:UIControlEventValueChanged];
    return segment;
}

- (UILabel *)msgLabelWithMsg:(NSString *)msg font:(UIFont *)font {
    UILabel *msgLabel = [[UILabel alloc] init];
    msgLabel.textColor = DEFAULT_TEXT_COLOR;
    msgLabel.textAlignment = NSTextAlignmentLeft;
    msgLabel.font = font;
    msgLabel.text = SafeStr(msg);
    return msgLabel;
}

@end
