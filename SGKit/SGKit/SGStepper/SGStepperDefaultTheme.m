//
//  SGStepperDefaultTheme.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/10.
//

#import "SGStepperDefaultTheme.h"

@implementation SGStepperDefaultTheme

/// 步进按钮默认标题颜色:黑色
+ (nonnull UIColor *)stepperButtonTitleColor {
    return [UIColor blackColor];
}

/// 步进按钮标题禁用时颜色:(191,191,191)
+ (nonnull UIColor *)stepperButtonTitleDisabledColor {
    return [UIColor colorWithRed:191/255.f green:191/255.f blue:191/255.f alpha:1];
}

/// 步进按钮默认标题字体大小:17
+ (nonnull UIFont *)stepperButtonTitleFont {
    return [UIFont systemFontOfSize:17];
}

/// 步进按钮默认背景色:默认:(247,247,247) 圆角:(247,247,247) 边框:白色
+ (nonnull UIColor *)stepperButtonDefaultBackgroundColorWithTheme:(SGStepperTheme)theme {
    UIColor *color = nil;
    switch (theme) {
        case SGStepperThemeDefault:
            color = [UIColor colorWithRed:247/255.f green:247/255.f blue:247/255.f alpha:1];
            break;
        case SGStepperThemeRound:
            color = [UIColor colorWithRed:247/255.f green:247/255.f blue:247/255.f alpha:1];
            break;
        case SGStepperThemeSquare:
            color = [UIColor whiteColor];
            break;
        default:
            color = [UIColor colorWithRed:247/255.f green:247/255.f blue:247/255.f alpha:1];
            break;
    }
    return color;
}

/// 默认边框色:(247,247,247)
+ (nonnull UIColor *)stepperBoardColor {
    return [UIColor colorWithRed:247/255.f green:247/255.f blue:247/255.f alpha:1];
}

/// 默认边框宽度,默认为1
+ (CGFloat)stepperBoardWidth {
    return 1.f;
}

/// 步进器默认背景色,默认为白色
+ (nonnull UIColor *)stepperBackgroundColor {
    return [UIColor whiteColor];
}

/// 步进按钮默认标题颜色,默认为黑色
+ (nonnull UIColor *)stepperInputViewTitleColor {
    return [UIColor blackColor];
}

/// 步进按钮默认标题字体大小,默认为15
+ (nonnull UIFont *)stepperInputViewTitleFont {
    return [UIFont systemFontOfSize:15];
}

/// 步进按钮默认背景色,默认:(247,247,247) 圆角:白色 边框:白色
+ (nonnull UIColor *)stepperInputViewDefaultBackgroundColorWithTheme:(SGStepperTheme)theme {
    UIColor *color = nil;
    switch (theme) {
        case SGStepperThemeDefault:
            color = [UIColor colorWithRed:247/255.f green:247/255.f blue:247/255.f alpha:1];
            break;
        case SGStepperThemeRound:
            color = [UIColor whiteColor];
            break;
        case SGStepperThemeSquare:
            color = [UIColor whiteColor];
            break;
        default:
            color = [UIColor colorWithRed:247/255.f green:247/255.f blue:247/255.f alpha:1];
            break;
    }
    return color;
}

/// 圆角值:默认为3
+ (CGFloat)stepperCornerRadius {
    return 3;
}

@end
