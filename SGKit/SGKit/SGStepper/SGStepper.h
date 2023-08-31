//
//  SGStepper.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/9.
//

#import <UIKit/UIKit.h>
#import "SGStepperConstDefine.h"
#import "SGStepperProtocolDefine.h"

NS_ASSUME_NONNULL_BEGIN

@interface SGStepper : UIView

/// 绑定值，传入即受控
@property (nonatomic, assign) double value;
/// 默认值,默认值:1
@property (nonatomic, assign) double defaultValue;
/// 是否允许内容为空,默认值:NO,允许为空时,可以收回键盘,不允许为空时,不允许收回键盘
@property (nonatomic, assign) BOOL allowEmpty;
/// 格式化到小数点后固定位数，设置为 0 表示格式化到整数,默认值:0
@property (nonatomic, assign) short digits;
/// 步进器只读状态,默认值:NO,会同时控制inputReadonly/increaseReadonly/decreaseReadonly属性
@property (nonatomic, assign) BOOL readonly;
/// 输入框只读状态,默认值:NO
@property (nonatomic, assign) BOOL inputReadonly;
/// +号按钮只读状态,默认值:NO
@property (nonatomic, assign) BOOL increaseReadonly;
/// -号按钮只读状态,默认值:NO
@property (nonatomic, assign) BOOL decreaseReadonly;
/// 是否禁用步进器,默认值:NO,会同时控制decreaseDisabled/increaseDisabled/inputDisabled/readonly属性
@property (nonatomic, assign) BOOL disabled;
/// 是否禁用输入框,默认值:NO
@property (nonatomic, assign) BOOL inputDisabled;
/// 是否禁用步进器+号按钮,默认值:NO
@property (nonatomic, assign) BOOL increaseDisabled;
/// 是否禁用步进器-号按钮,默认值:NO
@property (nonatomic, assign) BOOL decreaseDisabled;
/// 最大值,默认值:DBL_MAX
@property (nonatomic, assign) double max;
/// 最小值,默认值:1
@property (nonatomic, assign) double min;
/// 是否允许操作大于/小于极限值时，操作结果等于极限值,默认值:NO
@property (nonatomic, assign) BOOL equalLimitDisabled;
/// 步长, 默认值:1
@property (nonatomic, assign) double step;
/// 主题风格,默认值:default
@property (nonatomic, assign) SGStepperTheme theme;
/// 光标颜色,默认值:[UIColor systemBlueColor]
@property (nonatomic, strong) UIColor *cursorColor;
/// 格式化器代理
@property (nonatomic, weak, nullable) id <SGStepperValueFormatterDelegate> formatterDelegate;

/// 初始化方法
/// - Parameter theme: 步进器主题
/// - return 实例对象
- (instancetype)initWithTheme:(SGStepperTheme)theme;

/// 将所有值恢复到默认恢复默认设置
- (void)resetToDefault;

@end

NS_ASSUME_NONNULL_END
