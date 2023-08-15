//
//  SGStepperButton.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/10.
//

#import "SGStepperButton.h"
#import <Masonry/Masonry.h>
#import "SGStepperDefaultTheme.h"

@interface SGStepperButton ()
{
    UIFont *_titleFont;
    UIColor *_titleColor;
    SGStepperTheme _theme;
    BOOL _disabled;
    BOOL _readonly;
}

/// 按钮类型
@property (nonatomic, assign) SGStepperOpearateType type;

@end

@implementation SGStepperButton

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

/// 初始化方法,根据类型及主题初始化步进器按钮
/// - Parameters:
///   - type: 按钮类型
///   - theme: 步进器主题
- (instancetype)initWithType:(SGStepperOpearateType)type theme:(SGStepperTheme)theme {
    self = [super init];
    if (self) {
        [self initViews];
        _type = type;
        _theme = theme;
        [self initDefaultTheme];
    }
    return self;
}

/// 初始化视图
- (void)initViews {
    self.backgroundColor = [UIColor clearColor];
    [self addSubview:self.button];
}

/// 初始化默认样式
- (void)initDefaultTheme {
    self.titleFont = [SGStepperDefaultTheme stepperButtonTitleFont];
//    self.titleColor = [SGStepperDefaultTheme stepperButtonTitleColor];
    self.backgroundColor = [SGStepperDefaultTheme stepperButtonDefaultBackgroundColorWithTheme:self.theme];
    NSString *title = nil;
    switch (self.type) {
        case SGStepperOpearateTypeIncrease:
            title = @"+";
            break;
        case SGStepperOpearateTypeeDecrease:
            title = @"-";
            break;
        default:
            break;
    }
    [self.button setTitle:title forState:UIControlStateNormal];
    self.disabled = NO;
    [self refreshTheme];
}

/// 更新主题:会更新背景色及圆角
- (void)refreshTheme {
    //更新背景色
    self.backgroundColor = [SGStepperDefaultTheme stepperButtonDefaultBackgroundColorWithTheme:self.theme];
    //更新圆角
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

/// 更新禁用状态,更新按钮可用性及按钮标题颜色
- (void)refreshDisabledState {
    self.readonly = self.disabled;
    if (!self.disabled) {
        self.titleColor = [SGStepperDefaultTheme stepperButtonTitleColor];
    }else{
        self.titleColor = [SGStepperDefaultTheme stepperButtonTitleDisabledColor];
    }
}

/// 更新只读状态,更新按钮可用性
- (void)refreshReadonlyState {
    self.userInteractionEnabled = !self.readonly;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.button mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.offset(0);
    }];
    switch (self.theme) {
        case SGStepperThemeRound:
            self.clipsToBounds = YES;
            self.layer.cornerRadius = self.frame.size.height/2.0;
            break;
            
        default:
            self.clipsToBounds = NO;
            self.layer.cornerRadius = 0;
            break;
    }
}

#pragma mark - Setter And Getter
- (UIButton *)button {
    if (!_button) {
        _button = [UIButton buttonWithType:UIButtonTypeCustom];
    }
    return _button;
}

- (void)setTitleFont:(UIFont *)titleFont {
    self.button.titleLabel.font = titleFont;
}

//- (UIFont *)titleFont {
//    if (!_titleFont) {
//        _titleFont = [SGStepperDefaultTheme stepperButtonTitleFont];
//    }
//    return _titleFont;
//}

- (void)setTitleColor:(UIColor *)titleColor {
    [self.button setTitleColor:titleColor forState:UIControlStateNormal];
}

//- (UIColor *)titleColor {
//    if (!_titleColor) {
//        _titleColor = [SGStepperDefaultTheme stepperButtonTitleColor];
//    }
//    return _titleColor;
//}

- (void)setBackgroundColor:(UIColor *)backgroundColor {
    [self.button setBackgroundColor:backgroundColor];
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
    [self refreshReadonlyState];
}

@end
