//
//  SGStepperLogic.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/15.
//

#import "SGStepperLogic.h"
#import "SGStepperUtil.h"

@implementation SGStepperLogic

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
                      step:(double)step {
    double resultValue = defaultValue;
    double currentValue = 0;
    //处理步长
    if (operateType == SGStepperOpearateTypeIncrease) {
        //加
        currentValue = value + step;
    }else{
        //减
        currentValue = value - step;
    }
    //处理最大最小值
    if (equalLimitDisabled) {
        //允许等于极限值,当值处于极限值区间外时,取极限值
        if (currentValue > max) {
            currentValue = max;
        }else if (currentValue < min) {
            currentValue = min;
        }
    }else{
        //不允许等于极限值,当值处于极限值区间外时,取原始值,如果原始值也处于极限值区间外,取默认值
        if (currentValue > max) {
            if (value > max || value < min)  {
                currentValue = defaultValue;
            }else{
                currentValue = value;
            }
        }else if (currentValue < min) {
            if (value > max || value < min)  {
                currentValue = defaultValue;
            }else{
                currentValue = value;
            }
        }
    }
    //处理小数位数,不四舍五入,以避免四舍五入后值可能变大,导致超过极限值的问题
    resultValue = [SGStepperUtil roundDownDoubleValue:currentValue afterPoint:digits];
    return resultValue;
}

@end
