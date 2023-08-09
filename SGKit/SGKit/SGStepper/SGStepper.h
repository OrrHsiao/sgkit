//
//  SGStepper.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/9.
//

#import <UIKit/UIKit.h>

/// 步进器主题
typedef NS_ENUM(NSInteger, SGStepperTheme) {
    SGStepperThemeDefault,      // 默认风格
    SGStepperThemeRound,        // 圆角风格
    SGStepperThemeSquare,       // 直角风格
};

NS_ASSUME_NONNULL_BEGIN

@interface SGStepper : UIView

/// 绑定值，传入即受控
@property (nonatomic ,assign) double value;

/// 默认值,默认值:1
@property (nonatomic ,assign) double defaultValue;

/// 是否允许内容为空,默认值:NO
@property (nonatomic ,assign) BOOL allowEmpty;

/// 格式化到小数点后固定位数，设置为 0 表示格式化到整数,默认值:0
@property (nonatomic ,assign) NSInteger digits;

/// 是否禁用步进器,默认值:NO
@property (nonatomic ,assign) BOOL disabled;

/// 输入框只读状态,默认值:NO
@property (nonatomic ,assign) BOOL inputReadonly;

/// 最大值,默认值:Infinity
@property (nonatomic ,assign) double max;

/// 最小值,默认值:1
@property (nonatomic ,assign) double min;

/// 是否允许操作大于/小于极限值时，操作结果等于极限值
@property (nonatomic ,assign) BOOL equalLimitDisabled;

/// 递增/减值, 默认值:1
@property (nonatomic ,assign) double step;

/// 边框风格,默认值:default
@property (nonatomic ,assign) SGStepperTheme theme;

/// 格式化内部值（优先级最高）,(innerValue: number) => number | Promise<number>暂未确认用代理还是block实现
//formatter;

@end

NS_ASSUME_NONNULL_END
