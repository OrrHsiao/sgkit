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
- (instancetype)initWithType:(SGStepperButtonType)type theme:(SGStepperTheme)theme;

@end

#endif /* SGStepperProtocolDefine_h */
