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

/// 步进按钮默认标题字体大小:15
+ (nonnull UIFont *)stepperButtonTitleFont {
    return [UIFont systemFontOfSize:15];
}

/// 步进按钮默认背景色:默认:(247,247,247) 圆角:(247,247,247) 边框:白色
+ (nonnull UIColor *)stepperButtonDefaultBackgroundColorWithTheme:(SGStepperTheme)theme {
    UIColor *color = nil;
    switch (theme) {
        case SGStepperThemeDefault:
            color = [UIColor colorWithRed:247/255.0 green:247/255.0 blue:247/255.0 alpha:1];
            break;
        case SGStepperThemeRound:
            color = [UIColor colorWithRed:247/255.0 green:247/255.0 blue:247/255.0 alpha:1];
            break;
        case SGStepperThemeSquare:
            color = [UIColor whiteColor];
            break;
        default:
            color = [UIColor colorWithRed:247/255.0 green:247/255.0 blue:247/255.0 alpha:1];
            break;
    }
    return color;
}

/// 默认边框色:(247,247,247)
+ (nonnull UIColor *)stepperBoardColor {
    return [UIColor colorWithRed:247/255.0 green:247/255.0 blue:247/255.0 alpha:1];
}

@end
