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
    //处理小数位数
    //方案1:四舍五入,不考虑四舍五入后值变大后可能超出极限值的问题,这会陷入校验极限值与处理小数位数的死循环,如最大值为2.36,不允许等于最大值,当前值为2.35,保留一位小数,这种极限情况
    //方案2:不四舍五入,double类型在系统无法精确表示,如2.3会变成2.299999,不四舍五入会导致精度与预期不符问题,如1.3(实际为1.299999),保留一位小数,会变成1.2(1.199999),实际测试时,累加多次时就会出现问题:变大或变小
    //目前采用方案1
    resultValue = [SGStepperUtil roundDoubleValue:currentValue afterPoint:digits];
    return resultValue;
}

@end
