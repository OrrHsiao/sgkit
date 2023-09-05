//
//  SGStepperInputView.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/11.
//

#import "SGStepperInputView.h"
#import "SGStepperDefaultTheme.h"
#import <Masonry/Masonry.h>

/// textFiled与父视图边距
static CGFloat SGStepperInputViewMargin = 3;

@interface SGStepperInputView() <UITextFieldDelegate>

@end

@implementation SGStepperInputView

/// 初始化方法,根据类型及主题初始化步进器输入视图
/// - Parameters:
///   - theme: 步进器主题
///   - return 实例对象
- (instancetype)initWithTheme:(SGStepperTheme)theme {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        self.theme = theme;
        [self initViews];
        [self initDefaultTheme];
    }
    return self;
}

/// 初始化视图
- (void)initViews {
    self.backgroundColor = [UIColor whiteColor];
    [self addSubview:self.textFiled];
}

/// 初始化默认值
- (void)initDefaultTheme {
    self.titleFont = [SGStepperDefaultTheme stepperInputViewTitleFont];
    self.titleColor = [SGStepperDefaultTheme stepperInputViewTitleColor];
    [self refreshTheme];
}

/// 更新主题
- (void)refreshTheme {
    self.backgroundColor = [SGStepperDefaultTheme stepperInputViewDefaultBackgroundColorWithTheme:self.theme];
}

/// 更新禁用状态,更新按钮可用性及按钮标题颜色
- (void)refreshDisabledState {
    self.readonly = self.disabled;
    if (self.disabled == NO) {
        self.titleColor = [SGStepperDefaultTheme stepperInputViewTitleColor];
    } else {
        self.titleColor = [SGStepperDefaultTheme stepperInputViewTitleDisabledColor];
    }
}

/// 更新只读状态,更新按钮可用性
- (void)refreshReadOnlyState {
    self.userInteractionEnabled = !self.readonly;
    if (self.disabled == YES) {
        //收回键盘
        [self.textFiled resignFirstResponder];
    }
}

/// 布局
- (void)layoutSubviews {
    [super layoutSubviews];
    [self.textFiled mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self).insets(UIEdgeInsetsMake(SGStepperInputViewMargin, SGStepperInputViewMargin, SGStepperInputViewMargin, SGStepperInputViewMargin));
    }];
}

#pragma mark - UITextFieldDelegate
/// 即将结束编辑内容
/// - Parameter value: 内容
- (BOOL)textFieldShouldEndEditing:(UITextField *)textField {
    if (self.delegate && [self.delegate respondsToSelector:@selector(valueShouldEndEditing:)]) {
        return [self.delegate valueShouldEndEditing:textField.text];
    }
    return YES;
}

/// 结束编辑内容
/// - Parameter value: 内容
- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (self.delegate && [self.delegate respondsToSelector:@selector(valueDidEndEditing:)]) {
        [self.delegate valueDidEndEditing:textField.text];
    }
}

/// 输入内容即将改变
/// - Parameters:
///   - textField: 输入框
///   - range: 改变的内容的range
///   - string: 改变的内容
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    NSMutableString *text = [NSMutableString stringWithString:textField.text];
    [text replaceCharactersInRange:range withString:string];
    if (self.delegate && [self.delegate respondsToSelector:@selector(valueWillChange:)]) {
        return [self.delegate valueWillChange:text];
    } else {
        return YES;
    }
}

#pragma mark - Setter And Getter
/// 输入框get方法
- (UITextField *)textFiled {
    if (!_textFiled) {
        _textFiled = [[UITextField alloc] init];
        _textFiled.textAlignment = NSTextAlignmentCenter;
        _textFiled.keyboardType = UIKeyboardTypeDecimalPad;
        _textFiled.delegate = self;
    }
    return _textFiled;
}

/// 设置标题字体
/// - Parameter titleFont: 字体
- (void)setTitleFont:(UIFont *)titleFont {
    self.textFiled.font = titleFont;
}

/// 设置标题颜色
/// - Parameter titleColor: 颜色
- (void)setTitleColor:(UIColor *)titleColor {
    self.textFiled.textColor = titleColor;
}

/// 设置主题
/// - Parameter theme: 主题样式
- (void)setTheme:(SGStepperTheme)theme {
    _theme = theme;
    [self refreshTheme];
}

/// 设置是否禁用,同步更新readonly属性
/// - Parameter disabled: YES:禁用 NO:可编辑
- (void)setDisabled:(BOOL)disabled {
    _disabled = disabled;
    [self refreshDisabledState];
}

/// 设置是否只读
/// - Parameter readonly: YES:只读 NO:可编辑
- (void)setReadonly:(BOOL)readonly {
    _readonly = readonly;
    [self refreshReadOnlyState];
}

/// 设置输入框显示内容
/// - Parameter value: 内容
- (void)setValue:(NSString *)value {
    _value = value;
    self.textFiled.text = value;
}

@end
