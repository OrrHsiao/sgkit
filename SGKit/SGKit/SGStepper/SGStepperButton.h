//
//  SGStepperButton.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/10.
//

#import <UIKit/UIKit.h>
#import "SGStepperConstDefine.h"
#import "SGStepperProtocolDefine.h"

NS_ASSUME_NONNULL_BEGIN

@interface SGStepperButton : UIView <SGStepperButtonProtocol>

/// 主题
@property (nonatomic, assign) SGStepperTheme theme;
/// 是否禁用按钮,默认为NO
@property (nonatomic, assign) BOOL disabled;
/// 是否只读,默认为NO
@property (nonatomic, assign) BOOL readonly;
/// 设置步进器标题字体大小,默认值见SGStepDefaultTheme
@property (nonatomic, strong, nonnull) UIFont *titleFont;
/// 设置步进器标题字体颜色,默认值见SGStepDefaultTheme
@property (nonatomic, strong, nonnull) UIColor *titleColor;
/// 背景颜色,默认值见SGStepDefaultTheme
@property (nonatomic, strong, nonnull) UIColor *backgroundColor;
/// 按钮
@property (nonatomic, strong, nonnull) UIButton *button;

/// 初始化方法,根据类型及主题初始化步进器按钮
/// - Parameters:
///   - type: 按钮类型
///   - theme: 步进器主题
///   return 实例对象
- (instancetype)initWithType:(SGStepperOpearateType)type
                       theme:(SGStepperTheme)theme;

@end

NS_ASSUME_NONNULL_END
