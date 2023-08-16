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
{
    UIFont *_titleFont;
    UIColor *_titleColor;
    SGStepperTheme _theme;
    BOOL _disabled;
    BOOL _readonly;
}

/// 输入框
@property (nonatomic, strong, nonnull) UITextField *textFiled;

@end

@implementation SGStepperInputView

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

/// 初始化方法,根据类型及主题初始化步进器输入视图
/// - Parameters:
///   - theme: 步进器主题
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
        self.titleColor = [SGStepperDefaultTheme stepperButtonTitleColor];
    }else{
        self.titleColor = [SGStepperDefaultTheme stepperButtonTitleDisabledColor];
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

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.textFiled mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self).insets(UIEdgeInsetsMake(SGStepperInputViewMargin, SGStepperInputViewMargin, SGStepperInputViewMargin, SGStepperInputViewMargin));
    }];
}

#pragma mark - UITextFieldDelegate
- (BOOL)textFieldShouldEndEditing:(UITextField *)textField {
    if (self.delegate && [self.delegate respondsToSelector:@selector(valueShouldEndEditing:)]) {
        return [self.delegate valueShouldEndEditing:textField.text];
    }
    return YES;
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (self.delegate && [self.delegate respondsToSelector:@selector(valueDidEndEditing:)]) {
        [self.delegate valueDidEndEditing:textField.text];
    }
}

#pragma mark - Setter And Getter
- (UITextField *)textFiled {
    if (!_textFiled) {
        _textFiled = [[UITextField alloc] init];
        _textFiled.textAlignment = NSTextAlignmentCenter;
        _textFiled.keyboardType = UIKeyboardTypeDecimalPad;
        _textFiled.delegate = self;
    }
    return _textFiled;
}

- (void)setTitleFont:(UIFont *)titleFont {
    self.textFiled.font = titleFont;
}

- (void)setTitleColor:(UIColor *)titleColor {
    self.textFiled.textColor = titleColor;
}

- (void)setTheme:(SGStepperTheme)theme {
    _theme = theme;
    [self refreshTheme];
}

- (void)setDisabled:(BOOL)disabled {
    _disabled = disabled;
    [self refreshDisabledState];
}

- (void)setReadonly:(BOOL)readonly {
    _readonly = readonly;
    [self refreshReadOnlyState];
}

- (void)setValue:(NSString *)value {
    _value = value;
    self.textFiled.text = value;
}

@end
