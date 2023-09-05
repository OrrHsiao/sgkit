//
//  SGStepperInputView.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/11.
//

#import <UIKit/UIKit.h>
#import "SGStepperConstDefine.h"

NS_ASSUME_NONNULL_BEGIN

/// 定义步进器编辑即将完成时调用的协议
@protocol SGStepperValueEditDelegate <NSObject>

@optional

/// 内容即将改变
/// - Parameter value: 改变后的内容
/// - return 是否允许改变 YES:允许 NO:不允许
- (BOOL)valueWillChange:(nonnull NSString *)value;

/// 即将结束编辑内容
/// - Parameter value: 内容
/// - return 是否允许收回键盘 YES:允许 NO:不允许
- (BOOL)valueShouldEndEditing:(nullable NSString *)value;

/// 结束编辑内容
/// - Parameter value: 内容
- (void)valueDidEndEditing:(nullable NSString *)value;

@end

@interface SGStepperInputView : UIView

/// 代理
@property (nonatomic, weak, nullable) id <SGStepperValueEditDelegate> delegate;
/// 输入框
@property (nonatomic, strong, nonnull) UITextField *textFiled;
/// 主题
@property (nonatomic, assign) SGStepperTheme theme;
/// 是否禁用键盘输入,默认为NO,会同步修改按钮颜色
@property (nonatomic, assign) BOOL disabled;
/// 是否只读,默认为否
@property (nonatomic, assign) BOOL readonly;
/// 值
@property (nonatomic, copy) NSString *value;
/// 设置步进器值标题字体大小,默认值见SGStepDefaultTheme
@property (nonatomic, strong, nonnull) UIFont *titleFont;
/// 设置步进器值标题字体颜色,默认值见SGStepDefaultTheme
@property (nonatomic, strong, nonnull) UIColor *titleColor;

/// 初始化方法,根据类型及主题初始化步进器输入视图
/// - Parameters:
///   - theme: 步进器主题
///   - return 实例对象
- (instancetype)initWithTheme:(SGStepperTheme)theme;

@end

NS_ASSUME_NONNULL_END
