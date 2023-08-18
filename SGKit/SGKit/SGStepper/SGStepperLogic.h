//
//  SGStepperLogic.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/15.
//

#import <Foundation/Foundation.h>
#import "SGStepperConstDefine.h"

NS_ASSUME_NONNULL_BEGIN

@interface SGStepperLogic : NSObject

/// 对给定的value进行+/-操作
/// - Parameters:
///   - value: 值
///   - operateType: 操作类型
///   - defaultValue: 默认值
///   - digits: 保留的小数位数
///   - max: 最大值
///   - min: 最小值
///   - equalLimitDisabled: 是否允许等于极限值
///   - step: 步长
+ (double)operateWithValue:(double)value
                handleType:(SGStepperOpearateType)operateType
              defaultValue:(double)defaultValue
                    digits:(short)digits
                       max:(double)max
                       min:(double)min
        equalLimitDisabled:(BOOL)equalLimitDisabled
                      step:(double)step;

@end

NS_ASSUME_NONNULL_END
