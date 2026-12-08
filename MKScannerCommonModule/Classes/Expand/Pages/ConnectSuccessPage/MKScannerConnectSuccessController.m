//
//  MKScannerConnectSuccessController.m
//  MKScannerCommonModule_Example
//
//  Created by aa on 2026/12/7.
//  Copyright © 2026 lovexiaoxia. All rights reserved.
//

#import "MKScannerConnectSuccessController.h"

#import "Masonry.h"

#import "MLInputDodger.h"

#import "MKMacroDefines.h"
#import "UIView+MKAdd.h"

#import "MKCustomUIAdopter.h"
#import "MKTextField.h"
#import "MKHudManager.h"

@interface MKScannerConnectSuccessController ()

@property (nonatomic, strong)id <MKScannerConnectSuccessProtocol>protocol;

@property (nonatomic, strong)UILabel *msgLabel;

@property (nonatomic, strong)MKTextField *textField;

@property (nonatomic, strong)UIButton *saveButton;

@end

@implementation MKScannerConnectSuccessController

- (instancetype)initWithProtocol:(id <MKScannerConnectSuccessProtocol>)protocol {
    self = [super init];
    if (self) {
        _protocol = protocol;
    }
    return self;
}

- (void)dealloc {
    NSLog(@"MKScannerConnectSuccessController销毁");
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    //本页面禁止右划退出手势
    self.navigationController.interactivePopGestureRecognizer.enabled = NO;
    self.view.shiftHeightAsDodgeViewForMLInputDodger = 50.0f;
    [self.view registerAsDodgeViewForMLInputDodgerWithOriginalY:self.view.frame.origin.y];
    [self.textField becomeFirstResponder];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    self.navigationController.interactivePopGestureRecognizer.enabled = YES;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self loadSubViews];
    self.textField.text = SafeStr(self.protocol.deviceName);
}

#pragma mark - event method
- (void)saveButtonPressed {
    if (!ValidStr(self.textField.text) || self.textField.text.length > 20) {
        [self.view showCentralToast:@"Device name must be 1-20 Characters!"];
        return;
    }
    self.protocol.deviceName = SafeStr(self.textField.text);
    [[MKHudManager share] showHUDWithTitle:@"Save..." inView:self.view isPenetration:NO];
    [self.protocol saveDeviceWithSucBlock:^{
        [[MKHudManager share] hide];
        [self popToViewControllerWithClassName:[self.protocol backViewControllerClassName]];
        
        NSString *notificationName = [self.protocol addDeviceSuccessNotificationName];
        id deviceModel = [self.protocol deviceModelForNotification];
        if (ValidStr(notificationName) && deviceModel) {
            [[NSNotificationCenter defaultCenter] postNotificationName:notificationName
                                                                object:nil
                                                              userInfo:@{@"deviceModel":deviceModel}];
        }
    } failedBlock:^(NSError * _Nonnull error) {
        [[MKHudManager share] hide];
        [self.view showCentralToast:error.userInfo[@"errorInfo"]];
    }];
}

#pragma mark - UI
- (void)loadSubViews {
    self.defaultTitle = @"Add Device";
    self.leftButton.hidden = YES;
    [self.view addSubview:self.msgLabel];
    [self.msgLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.equalTo(self.view).offset(kTopBarHeight + 20.f);
        make.height.mas_equalTo(MKFont(15.f).lineHeight);
    }];
    [self.view addSubview:self.textField];
    [self.textField mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15.f);
        make.right.mas_equalTo(-15.f);
        make.top.equalTo(self.view).offset(kTopBarHeight + 20.f);
        make.height.mas_equalTo(35.f);
    }];
    [self.view addSubview:self.saveButton];
    [self.saveButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(30.f);
        make.right.mas_equalTo(-30.f);
        make.bottom.equalTo(self.view).offset(-(kSafeAreaHeight + 50.f));
        make.height.mas_equalTo(40.f);
    }];
}

#pragma mark - getter
- (UILabel *)msgLabel {
    if (!_msgLabel) {
        _msgLabel = [[UILabel alloc] init];
        _msgLabel.textColor = NAVBAR_COLOR_MACROS;
        _msgLabel.textAlignment = NSTextAlignmentCenter;
        _msgLabel.font = MKFont(15.f);
        _msgLabel.text = @"Connection successful!";
    }
    return _msgLabel;
}

- (MKTextField *)textField {
    if (!_textField) {
        _textField = [[MKTextField alloc] initWithTextFieldType:mk_normal];
        @weakify(self);
        _textField.textChangedBlock = ^(NSString * _Nonnull text) {
            @strongify(self);
            
        };
        _textField.maxLength = 20;
        _textField.placeholder = @"1-20 Characters";
        _textField.borderStyle = UITextBorderStyleNone;
        _textField.font = MKFont(14.f);
        
        _textField.backgroundColor = COLOR_WHITE_MACROS;
        _textField.layer.masksToBounds = YES;
        _textField.layer.borderWidth = CUTTING_LINE_HEIGHT;
        _textField.layer.borderColor = CUTTING_LINE_COLOR.CGColor;
        _textField.layer.cornerRadius = 6.f;
    }
    return _textField;
}

- (UIButton *)saveButton {
    if (!_saveButton) {
        _saveButton = [MKCustomUIAdopter customButtonWithTitle:@"Done" target:self action:@selector(saveButtonPressed)];
    }
    return _saveButton;
}

@end
