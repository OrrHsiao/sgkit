//
//  SGStepperDefaultTheme.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/10.
//  按钮默认使用的颜色/字体/边框等属性

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "SGStepperConstDefine.h"

NS_ASSUME_NONNULL_BEGIN

@interface SGStepperDefaultTheme : NSObject

/// 步进按钮默认标题颜色,默认值:SGTheme text5
+ (nonnull UIColor *)stepperButtonTitleColor;

/// 步进按钮标题禁用时颜色,默认值:SGTheme text2
+ (nonnull UIColor *)stepperButtonTitleDisabledColor;

/// 步进按钮默认标题字体,默认值:系统字体17大小
+ (nonnull UIFont *)stepperButtonTitleFont;

/// 步进按钮默认背景色,默认值:默认主题:SGTheme fill2 圆角主题:SGTheme fill2 边框主题:SGTheme white
+ (nonnull UIColor *)stepperButtonDefaultBackgroundColorWithTheme:(SGStepperTheme)theme;

/// 默认边框色,默认值:SGTheme line
+ (nonnull UIColor *)stepperBoardColor;

/// 默认边框宽度,默认值:1
+ (CGFloat)stepperBoardWidth;

/// 步进输入框默认标题颜色,默认值:SGTheme text5
+ (nonnull UIColor *)stepperInputViewTitleColor;

/// 步进输入框默认标题字体大小,默认值:系统字体15大小
+ (nonnull UIFont *)stepperInputViewTitleFont;

/// 步进按钮默认背景色,默认值:默认主题:SGTheme fill2 圆角主题:SGTheme fill2 边框主题:SGTheme white
+ (nonnull UIColor *)stepperInputViewDefaultBackgroundColorWithTheme:(SGStepperTheme)theme;

/// 圆角值,默认值3
+ (CGFloat)stepperCornerRadius;

@end

NS_ASSUME_NONNULL_END
