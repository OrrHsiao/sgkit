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

/// 按钮类型
@property (nonatomic, assign) SGStepperOpearateType type;

@end

@implementation SGStepperButton

/// 初始化方法,根据类型及主题初始化步进器按钮
/// - Parameters:
///   - type: 按钮类型
///   - theme: 步进器主题
///   - return: 实例对象
- (instancetype)initWithType:(SGStepperOpearateType)type
                       theme:(SGStepperTheme)theme {
    self = [super init];
    if (self) {
        [self initViews];
        [self layoutViews];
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

/// 布局
- (void)layoutViews {
    [self.button mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.offset(0);
    }];
}

/// 初始化默认样式
- (void)initDefaultTheme {
    self.titleFont = [SGStepperDefaultTheme stepperButtonTitleFont];
    self.backgroundColor = [SGStepperDefaultTheme stepperButtonDefaultBackgroundColorWithTheme:self.theme];
    switch (self.type) {
        case SGStepperOpearateTypeIncrease:
            [self.button setImage:[UIImage imageNamed:@"SGSteperIncrease_normal"] forState:UIControlStateNormal];
            [self.button setImage:[UIImage imageNamed:@"SGSteperIncrease_gray"] forState:UIControlStateDisabled];
            break;
        case SGStepperOpearateTypeDecrease:
            [self.button setImage:[UIImage imageNamed:@"SGSteperDecrease_normal"] forState:UIControlStateNormal];
            [self.button setImage:[UIImage imageNamed:@"SGSteperDecrease_gray"] forState:UIControlStateDisabled];
            break;
        default:
            break;
    }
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
        self.button.enabled = YES;
    } else {
        self.button.enabled = NO;
    }
}

/// 更新只读状态,更新按钮可用性
- (void)refreshReadonlyState {
    self.userInteractionEnabled = !self.readonly;
}

/// 布局
- (void)layoutSubviews {
    [super layoutSubviews];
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

/// 按钮get方法
- (UIButton *)button {
    if (!_button) {
        _button = [UIButton buttonWithType:UIButtonTypeCustom];
    }
    return _button;
}

/// 设置标题字体样式
/// - Parameter titleFont: 字体样式
- (void)setTitleFont:(UIFont *)titleFont {
    self.button.titleLabel.font = titleFont;
}

/// 设置标题颜色
/// - Parameter titleColor: 颜色
- (void)setTitleColor:(UIColor *)titleColor {
    [self.button setTitleColor:titleColor forState:UIControlStateNormal];
}

/// 设置背景色
/// - Parameter backgroundColor: 背景色
- (void)setBackgroundColor:(UIColor *)backgroundColor {
    [self.button setBackgroundColor:backgroundColor];
}

/// 设置主题样式
/// - Parameter theme: 主题
- (void)setTheme:(SGStepperTheme)theme {
    _theme = theme;
    [self refreshTheme];
}

/// 设置是否禁用,会同步更新readonly属性
/// - Parameter disabled: YES:禁用 NO:不禁用
- (void)setDisabled:(BOOL)disabled {
    _disabled = disabled;
    [self refreshDisabledState];
}

/// 设置是否只读
/// - Parameter readonly: YES:只读 NO:可点击
- (void)setReadonly:(BOOL)readonly {
    _readonly = readonly;
    [self refreshReadonlyState];
}

@end
