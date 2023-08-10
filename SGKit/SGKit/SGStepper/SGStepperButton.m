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
//{
//    UIFont *_titleFont;
//    UIColor *_titleColor;
//}

/// 按钮
@property (nonatomic, strong, nonnull) UIButton *button;

/// 按钮类型
@property (nonatomic, assign) SGStepperButtonType type;

/// 主题
@property (nonatomic, assign) SGStepperTheme theme;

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
- (instancetype)initWithType:(SGStepperButtonType)type theme:(SGStepperTheme)theme {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        self.type = type;
        self.theme = theme;
        [self initViews];
        [self configViewStyle];
    }
    return self;
}

/// 初始化视图
- (void)initViews {
    self.backgroundColor = [UIColor clearColor];
    [self addSubview:self.button];
}

/// 配置视图样式
- (void)configViewStyle {
    self.titleFont = [SGStepperDefaultTheme stepperButtonTitleFont];
    self.titleColor = [SGStepperDefaultTheme stepperButtonTitleColor];
    NSString *title = nil;
    switch (self.type) {
        case SGStepperButtonTypeIncrease:
            title = @"+";
            break;
        case SGStepperButtonTypeDecrease:
            title = @"-";
            break;
        default:
            break;
    }
    [self.button setTitle:title forState:UIControlStateNormal];
    self.backgroundColor = [SGStepperDefaultTheme stepperButtonDefaultBackgroundColorWithTheme:self.theme];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.button mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.offset(0);
    }];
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

@end
