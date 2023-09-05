//
//  SGStepperLogic.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/15.
//

#import "SGStepperLogic.h"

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
///   - showThousandsSeparator 是否显示千分符
+ (double)operateWithValue:(double)value
                handleType:(SGStepperOpearateType)operateType
              defaultValue:(double)defaultValue
                    digits:(short)digits
                       max:(double)max
                       min:(double)min
        equalLimitDisabled:(BOOL)equalLimitDisabled
                      step:(double)step
    showThousandsSeparator:(BOOL)showThousandsSeparator {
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
    resultValue = [SGStepperLogic roundDoubleValue:currentValue afterPoint:digits];
    return resultValue;
}

/// 判断字符串是否是Integer类型,支持国际化
/// - Parameter string: 字符串
/// - Parameter showThousandsSeparator: 是否显示千分符
+ (BOOL)isPureInteger:(nullable NSString *)string
showThousandsSeparator:(BOOL)showThousandsSeparator {
    if (!showThousandsSeparator) {
        //国际化支持,某些国家的小数点是",",如德国/西班牙等,这种方式不支持千分符
        NSScanner* scan = [NSScanner localizedScannerWithString:string];
        [scan setLocale: [NSLocale systemLocale]];
        NSInteger val;
        return [scan scanInteger:&val] && [scan isAtEnd];
    } else {
        //国际化支持,支持千分符
        NSNumber *number = [self formatterStringToNumber:string showThousandsSeparator:showThousandsSeparator];
        if (!number) {
            return NO;
        } else {
            return YES;
        }
    }
}

/// 判断字符串是否是double类型,支持国际化
/// - Parameter string: 字符串
/// - Parameter showThousandsSeparator: 是否显示千分符
+ (BOOL)isPureDouble:(nullable NSString *)string
showThousandsSeparator:(BOOL)showThousandsSeparator {
    if (!showThousandsSeparator) {
        //国际化支持,某些国家的小数点是",",如德国/西班牙等,这种方式不支持千分符
        NSScanner* scan = [NSScanner localizedScannerWithString:string];
        double val;
        return [scan scanDouble:&val] && [scan isAtEnd];
    } else {
        //国际化支持,支持千分符
        NSNumber *number = [self formatterStringToNumber:string showThousandsSeparator:showThousandsSeparator];
        if (!number) {
            return NO;
        } else {
            return YES;
        }
    }
}

/// 裁剪double数值到n位小数点后,四舍五入
/// - Parameters:
///   - value: double数值
///   - position: 小数点位数
///   - return 格式化后的double
+ (double)roundDoubleValue:(double)value
                afterPoint:(short)position {
    /*
     @param roundingMode 舍入方式,NSRoundPlain:四舍五入 NSRoundDown:只舍不入 NSRoundUp:只入不舍 NSRoundBankers:四舍六入, 中间值时, 取最近的,保持保留最后一位为偶数
     @param scale 小数点后舍入值的位数
     @param exact 精度错误处理
     @param overflow 溢出错误处理
     @param underflow 下溢错误处理
     @param divideByZero 除以0的错误处理
     @return NSDecimalNumberHandler对象
     */
    NSDecimalNumberHandler* roundingBehavior = [NSDecimalNumberHandler decimalNumberHandlerWithRoundingMode:NSRoundPlain
                                                                                                      scale:position
                                                                                           raiseOnExactness:NO
                                                                                            raiseOnOverflow:NO
                                                                                           raiseOnUnderflow:NO
                                                                                        raiseOnDivideByZero:NO];
    NSDecimalNumber *ouncesDecimal;
    NSDecimalNumber *roundedOunces;

    ouncesDecimal = [[NSDecimalNumber alloc] initWithDouble:value];
    roundedOunces = [ouncesDecimal decimalNumberByRoundingAccordingToBehavior:roundingBehavior];
    double resultValue = [roundedOunces doubleValue];
    return resultValue;
}

/// 把double数值格式化成String,保留到n位小数点后,四舍五入,支持国际化
/// - Parameters:
///   - value: 值
///   - position: 格式化后的double(字符串类型)
/// - showThousandsSeparator 是否显示千分符
+ (nullable NSString *)formatterDoubleToString:(double)value
                                    afterPoint:(short)position
                        showThousandsSeparator:(BOOL)showThousandsSeparator {
    NSNumberFormatter *formatter = [[NSNumberFormatter alloc] init];
    //小数形式
    formatter.numberStyle = NSNumberFormatterDecimalStyle;
    //四舍五入
    formatter.roundingMode = NSNumberFormatterRoundHalfEven;
    //保留的最大小数位数
    formatter.minimumFractionDigits = position;
    //保留的最小小数位数
    formatter.maximumFractionDigits = position;
    //设置分组大小,按分组大小会以,号隔开
    if (showThousandsSeparator) {
        formatter.groupingSize = 3;
    } else {
        formatter.groupingSize = INT_MAX;
    }
    NSString *strValue = [formatter stringFromNumber:[NSNumber numberWithDouble:value]];
    return strValue;
}

/// 把String数值格式化为double,支持国际化
/// - Parameter value: 值
/// - showThousandsSeparator 是否显示千分符
+ (double)formatterStringToDouble:(nonnull NSString *)value
           showThousandsSeparator:(BOOL)showThousandsSeparator {
    double doubleValue = [[self formatterStringToNumber:value showThousandsSeparator:showThousandsSeparator] doubleValue];
    return doubleValue;
}

+ (nullable NSNumber *)formatterStringToNumber:(nonnull NSString *)value
                        showThousandsSeparator:(BOOL)showThousandsSeparator {
    NSNumberFormatter *formatter = [[NSNumberFormatter alloc] init];
    //小数形式
    formatter.numberStyle = NSNumberFormatterDecimalStyle;
    //四舍五入
    formatter.roundingMode = NSNumberFormatterRoundHalfEven;
    //设置分组大小,按分组大小会以,号隔开
    if (showThousandsSeparator) {
        formatter.groupingSize = 3;
    } else {
        formatter.groupingSize = INT_MAX;
    }
    NSNumber *numberValue = [formatter numberFromString:value];
    return numberValue;
}

/// 加法运算
/// - Parameters:
///   - number: 值1
///   - anotherNumber: 值2
///   - return 结果
+ (nonnull NSNumber *)addOperationWithNumber:(nonnull NSNumber *)number
                                    anNumber:(nonnull NSNumber *)anotherNumber {
    NSDecimalNumber *num1 = [[NSDecimalNumber alloc] initWithDouble:[number doubleValue]];
    NSDecimalNumber *num2 = [[NSDecimalNumber alloc] initWithDouble:[anotherNumber doubleValue]];
    NSDecimalNumber *num = [num1 decimalNumberByAdding:num2];
    return num;
}

/// 减法运算
/// - Parameters:
///   - number: 被减数
///   - anotherNumber: 减数
///   - return 结果
+ (nonnull NSNumber *)subtractOperationWithDecimalNumber:(nonnull NSNumber *)number
                                    anOtherDecimalNumber:(nonnull NSNumber *)anotherNumber {
    NSDecimalNumber *num1 = [[NSDecimalNumber alloc] initWithDouble:[number doubleValue]];
    NSDecimalNumber *num2 = [[NSDecimalNumber alloc] initWithDouble:[anotherNumber doubleValue]];
    NSDecimalNumber *num = [num1 decimalNumberBySubtracting:num2];
    return num;
}

/// 校验给定的value,是否可以继续执行+/-操作
/// - Parameters:
///   - value: 值
///   - operateType: 操作类型
///   - max: 最大值
///   - min: 最小值
///   - equalLimitDisabled: 是否允许等于极限值
///   - step: 步长
///   - return YES:可以执行+/-操作,NO,不可以执行+/-操作
+ (BOOL)checkValueIsCanOperate:(double)value
                    handleType:(SGStepperOpearateType)operateType
                          max:(double)max
                          min:(double)min
           equalLimitDisabled:(BOOL)equalLimitDisabled
                         step:(double)step {
    //先校验原始值,处于区间外,对应的按钮不可点击
    if (equalLimitDisabled == YES) {
        if (operateType == SGStepperOpearateTypeIncrease) {
            if (value > max) {
                return NO;
            }
        } else {
            if (value < min) {
               return NO;
           }
        }
    } else {
        if (operateType == SGStepperOpearateTypeIncrease) {
            if (value >= max) {
                return NO;
            }
        } else {
            if (value <= min) {
               return NO;
           }
        }
    }
    //再校验如果增加/减少步长后的值,处于区间外,对应的按钮不可点击
    double resultValue;
    if (operateType == SGStepperOpearateTypeIncrease) {
        resultValue = value + step;
    }else {
        resultValue = value - step;
    }
    if (equalLimitDisabled == YES) {
        if (operateType == SGStepperOpearateTypeIncrease) {
            if (resultValue > max) {
                return NO;
            }
        } else {
            if (resultValue < min) {
                return NO;
            }
        }
    } else {
        if (operateType == SGStepperOpearateTypeIncrease) {
            if (resultValue >= max) {
                return NO;
            }
        } else {
            if (resultValue <= min) {
                return NO;
            }
        }
    }
    return YES;
}

@end
