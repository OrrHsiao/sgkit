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

/// 步进按钮默认标题颜色,默认为黑色
+ (nonnull UIColor *)stepperButtonTitleColor;

/// 步进按钮标题禁用时颜色:(191,191,191)
+ (nonnull UIColor *)stepperButtonTitleDisabledColor;

/// 步进按钮默认标题字体大小,默认为17
+ (nonnull UIFont *)stepperButtonTitleFont;

/// 步进按钮默认背景色,默认:(247,247,247) 圆角:(247,247,247) 边框:白色
+ (nonnull UIColor *)stepperButtonDefaultBackgroundColorWithTheme:(SGStepperTheme)theme;

/// 默认边框色,默认为(247,247,247)
+ (nonnull UIColor *)stepperBoardColor;

/// 默认边框宽度,默认为1
+ (CGFloat)stepperBoardWidth;

/// 步进器默认背景色,默认为白色
//+ (nonnull UIColor *)stepperBackgroundColor;

/// 步进按钮默认标题颜色,默认为黑色
+ (nonnull UIColor *)stepperInputViewTitleColor;

/// 步进按钮默认标题字体大小,默认为15
+ (nonnull UIFont *)stepperInputViewTitleFont;

/// 步进按钮默认背景色,默认:(247,247,247) 圆角:白色 边框:白色
+ (nonnull UIColor *)stepperInputViewDefaultBackgroundColorWithTheme:(SGStepperTheme)theme;

/// 圆角值:默认为3
+ (CGFloat)stepperCornerRadius;

@end

NS_ASSUME_NONNULL_END
