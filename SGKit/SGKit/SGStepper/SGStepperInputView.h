//
//  SGStepperInputView.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/11.
//

#import <UIKit/UIKit.h>
#import "SGStepperConstDefine.h"
#import "SGStepperProtocolDefine.h"

NS_ASSUME_NONNULL_BEGIN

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
