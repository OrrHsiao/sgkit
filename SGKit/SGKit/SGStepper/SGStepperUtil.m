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

+ (NSDecimalNumber *)notRounding:(double)value afterPoint:(short)position {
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
//    [NSString stringWithFormat:@"%@",roundedOunces];
//    [roundedOunces doubleValue]
    return roundedOunces;
}

+ (nonnull NSString *)rounding:(nullable NSString *)value afterPoint:(short)position {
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

    ouncesDecimal = [[NSDecimalNumber alloc] initWithString:value];
    roundedOunces = [ouncesDecimal decimalNumberByRoundingAccordingToBehavior:roundingBehavior];
    return [NSString stringWithFormat:@"%@",roundedOunces];
}

@end

