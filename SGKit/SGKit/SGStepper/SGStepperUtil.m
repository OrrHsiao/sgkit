//
//  SGStepperUtil.m
//  SGKit
//
//  Created by OrrHsiao on 2023/8/14.
//

#import "SGStepperUtil.h"

@implementation SGStepperUtil

/// 判断字符串是否是Integer类型
/// - Parameter string: 字符串
+ (BOOL)isPureInteger:(nullable NSString *)string {
    NSScanner* scan = [NSScanner scannerWithString:string];
    NSInteger val;
    return [scan scanInteger:&val] && [scan isAtEnd];
}

/// 判断字符串是否是double类型
/// - Parameter string: 字符串
+ (BOOL)isPureDouble:(nullable NSString *)string {
    NSScanner* scan = [NSScanner scannerWithString:string];
    double val;
    return [scan scanDouble:&val] && [scan isAtEnd];
}

/// 裁剪double数值到n位小数点后,不四舍五入
/// - Parameters:
///   - value: double数值
///   - position: 小数点位数
///   - return 格式化后的double
+ (double)roundDownDoubleValue:(double)value afterPoint:(short)position {
    /*
     @param roundingMode 舍入方式,NSRoundPlain:四舍五入 NSRoundDown:只舍不入 NSRoundUp:只入不舍 NSRoundBankers:四舍六入, 中间值时, 取最近的,保持保留最后一位为偶数
     @param scale 小数点后舍入值的位数
     @param exact 精度错误处理
     @param overflow 溢出错误处理
     @param underflow 下溢错误处理
     @param divideByZero 除以0的错误处理
     @return NSDecimalNumberHandler对象
     */
    NSDecimalNumberHandler* roundingBehavior = [NSDecimalNumberHandler decimalNumberHandlerWithRoundingMode:NSRoundDown
                                                                                                      scale:position
                                                                                           raiseOnExactness:NO
                                                                                            raiseOnOverflow:NO
                                                                                           raiseOnUnderflow:NO
                                                                                        raiseOnDivideByZero:NO];
    NSDecimalNumber *ouncesDecimal;
    NSDecimalNumber *roundedOunces;

    ouncesDecimal = [[NSDecimalNumber alloc] initWithDouble:value];
    roundedOunces = [ouncesDecimal decimalNumberByRoundingAccordingToBehavior:roundingBehavior];
    return [roundedOunces doubleValue];
}

/// 格式化double数值到n位小数点后,不四舍五入
/// - Parameters:
///   - value: 值
///   - position: 格式化后的double(字符串类型)
+ (nullable NSString *)formatterDoubleInRoundDownMode:(double)value afterPoint:(short)position {
    NSNumberFormatter *formatter = [[NSNumberFormatter alloc] init];
    //小数形式
    formatter.numberStyle = NSNumberFormatterDecimalStyle;
    //只舍不入
    formatter.roundingMode = NSNumberFormatterRoundDown;
    //保留的最大小数位数
    formatter.minimumFractionDigits = position;
    //保留的最小小数位数
    formatter.maximumFractionDigits = position;
    NSString *strValue = [formatter stringFromNumber:[NSNumber numberWithDouble:value]];
    return strValue;;
}

/// 加法运算
/// - Parameters:
///   - number: 值1
///   - anotherNumber: 值2
///   - return 结果
- (nonnull NSNumber *)addOperationWithNumber:(nonnull NSNumber *)number anNumber:(nonnull NSNumber *)anotherNumber {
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
- (nonnull NSNumber *)subtractOperationWithDecimalNumber:(nonnull NSNumber *)number anOtherDecimalNumber:(nonnull NSNumber *)anotherNumber {
    NSDecimalNumber *num1 = [[NSDecimalNumber alloc] initWithDouble:[number doubleValue]];
    NSDecimalNumber *num2 = [[NSDecimalNumber alloc] initWithDouble:[anotherNumber doubleValue]];
    NSDecimalNumber *num = [num1 decimalNumberBySubtracting:num2];
    return num;
}

@end

