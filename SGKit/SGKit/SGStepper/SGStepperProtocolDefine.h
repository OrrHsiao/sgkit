//
//  SGStepperProtocolDefine.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/11.
//

#ifndef SGStepperProtocolDefine_h
#define SGStepperProtocolDefine_h

/// 定义了SGStepButton遵循的协议
@protocol SGStepperButtonProtocol <NSObject>

/// 初始化方法,根据类型及主题初始化步进器按钮
/// - Parameters:
///   - type: 按钮类型
///   - theme: 步进器主题
- (nullable instancetype)initWithType:(SGStepperOpearateType)type theme:(SGStepperTheme)theme;

@end

/// 定义步进器编辑即将完成时调用的协议
@protocol SGStepperValueEditDelegate <NSObject>

@optional

/// 即将结束编辑内容
/// - Parameter value: 内容
- (BOOL)valueShouldEndEditing:(nullable NSString *)value;

@end

#endif /* SGStepperProtocolDefine_h */
