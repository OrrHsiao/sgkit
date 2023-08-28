//
//  SGStepperProtocolDefine.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/11.
//  定义步进器需要使用到的一些协议

#ifndef SGStepperProtocolDefine_h
#define SGStepperProtocolDefine_h
@class SGStepper;

/// 定义了SGStepButton遵循的协议
@protocol SGStepperButtonProtocol <NSObject>

/// 初始化方法,根据类型及主题初始化步进器按钮
/// - Parameters:
///   - type: 按钮类型
///   - theme: 步进器主题
- (nullable instancetype)initWithType:(SGStepperOpearateType)type
                                theme:(SGStepperTheme)theme;

@end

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

/// 外部格式化器代理
@protocol SGStepperValueFormatterDelegate <NSObject>

@optional

/// 步进器格式化器,步进器会在将要显示值前调用该代理方法,如果外部实现了该代理方法,步进器会显示该方法返回的值
/// - Parameters:
///   - stepper: 步进器对象
///   - value: 步进器当前值
///   - return 格式化后的值,为了保持外部格式化代理最为最高优先级,返回值为NSString类型,因为返回double,还需要格式化才能显示
///     return的String值应该可以转换为double(digital>0)/NSInteger(digital=0)
///     否则会导致键盘无法收回,因为键盘结束输入时会校验值类型,禁止收回键盘
- (nullable NSString *)stepper:(nonnull SGStepper *)stepper
                   formatValue:(double)value;

@end

#endif /* SGStepperProtocolDefine_h */
