//
//  SGStepperDefaultTheme.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/10.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "SGStepperConstDefine.h"

NS_ASSUME_NONNULL_BEGIN

@interface SGStepperDefaultTheme : NSObject

/// 步进按钮默认标题颜色:黑色
+ (nonnull UIColor *)stepperButtonTitleColor;

/// 步进按钮默认标题字体大小:15
+ (nonnull UIFont *)stepperButtonTitleFont;

/// 步进按钮默认背景色:默认:(247,247,247) 圆角:(247,247,247) 边框:白色
+ (nonnull UIColor *)stepperButtonDefaultBackgroundColorWithTheme:(SGStepperTheme)theme;

/// 默认边框色:(247,247,247)
+ (nonnull UIColor *)stepperBoardColor;

@end

NS_ASSUME_NONNULL_END
