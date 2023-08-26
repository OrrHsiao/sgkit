//
//  SGStepperDefaultTheme.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/10.
//

#import "SGStepperDefaultTheme.h"
#import "UIColor+SGTheme.h"

@implementation SGStepperDefaultTheme

/// 步进按钮默认标题颜色,默认值:SGTheme text5
+ (nonnull UIColor *)stepperButtonTitleColor {
    return [UIColor text5];
}

/// 步进按钮标题禁用时颜色,默认值:SGTheme text2
+ (nonnull UIColor *)stepperButtonTitleDisabledColor {
    return [UIColor text2];
}

/// 步进按钮默认标题字体,默认值:系统字体17大小
+ (nonnull UIFont *)stepperButtonTitleFont {
    return [UIFont systemFontOfSize:17];
}

/// 步进按钮默认背景色,默认值:默认主题:SGTheme fill2 圆角主题:SGTheme fill2 边框主题:SGTheme white
+ (nonnull UIColor *)stepperButtonDefaultBackgroundColorWithTheme:(SGStepperTheme)theme {
    UIColor *color = nil;
    switch (theme) {
        case SGStepperThemeDefault:
            color = [UIColor fill2];
            break;
        case SGStepperThemeRound:
            color = [UIColor fill2];
            break;
        case SGStepperThemeSquare:
            color = [UIColor white];
            break;
        default:
            color = [UIColor fill2];
            break;
    }
    return color;
}

/// 默认边框色,默认值:SGTheme line
+ (nonnull UIColor *)stepperBoardColor {
    return [UIColor line];
}

/// 默认边框宽度,默认值:1
+ (CGFloat)stepperBoardWidth {
    return 1.f;
}

/// 步进输入框默认标题颜色,默认值:SGTheme text5
+ (nonnull UIColor *)stepperInputViewTitleColor {
    return [UIColor text5];
}

/// 步进输入框默认标题字体大小,默认值:系统字体15大小
+ (nonnull UIFont *)stepperInputViewTitleFont {
    return [UIFont systemFontOfSize:15];
}

/// 步进按钮默认背景色,默认值:默认主题:SGTheme fill2 圆角主题:SGTheme fill2 边框主题:SGTheme white
+ (nonnull UIColor *)stepperInputViewDefaultBackgroundColorWithTheme:(SGStepperTheme)theme {
    UIColor *color = nil;
    switch (theme) {
        case SGStepperThemeDefault:
            color = [UIColor fill2];
            break;
        case SGStepperThemeRound:
            color = [UIColor white];
            break;
        case SGStepperThemeSquare:
            color = [UIColor white];
            break;
        default:
            color = [UIColor fill2];
            break;
    }
    return color;
}

/// 圆角值,默认值3
+ (CGFloat)stepperCornerRadius {
    return 3;
}

@end
