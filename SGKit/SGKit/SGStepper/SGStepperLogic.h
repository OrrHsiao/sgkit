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
///   - showThousandsSeparator 是否显示千分符
+ (double)operateWithValue:(double)value
                handleType:(SGStepperOpearateType)operateType
              defaultValue:(double)defaultValue
                    digits:(short)digits
                       max:(double)max
                       min:(double)min
        equalLimitDisabled:(BOOL)equalLimitDisabled
                      step:(double)step
    showThousandsSeparator:(BOOL)showThousandsSeparator;

/// 判断字符串是否是Integer类型,支持国际化
/// - Parameter string: 字符串
/// - Parameter showThousandsSeparator: 是否显示千分符
+ (BOOL)isPureInteger:(nullable NSString *)string
showThousandsSeparator:(BOOL)showThousandsSeparator;

/// 判断字符串是否是double类型,支持国际化
/// - Parameter string: 字符串
/// - Parameter showThousandsSeparator: 是否显示千分符
+ (BOOL)isPureDouble:(nullable NSString *)string
showThousandsSeparator:(BOOL)showThousandsSeparator;

/// 裁剪double数值到n位小数点后,四舍五入
/// - Parameters:
///   - value: double数值
///   - position: 小数点位数
///   - return 格式化后的double
+ (double)roundDoubleValue:(double)value
                afterPoint:(short)position;

/// 把double数值格式化成String,保留到n位小数点后,四舍五入,支持国际化
/// - Parameters:
///   - value: 值
///   - position: 格式化后的double(字符串类型)
/// - showThousandsSeparator 是否显示千分符
+ (nullable NSString *)formatterDoubleToString:(double)value
                                    afterPoint:(short)position
                        showThousandsSeparator:(BOOL)showThousandsSeparator;

/// 把String数值格式化为double,支持国际化
/// - Parameter value: 值
/// - showThousandsSeparator 是否显示千分符
+ (double)formatterStringToDouble:(nonnull NSString *)value
           showThousandsSeparator:(BOOL)showThousandsSeparator;

/// 加法运算
/// - Parameters:
///   - number: 值1
///   - anotherNumber: 值2
///   - return 结果
+ (nonnull NSNumber *)addOperationWithNumber:(nonnull NSNumber *)number
                                    anNumber:(nonnull NSNumber *)anotherNumber;

/// 减法运算
/// - Parameters:
///   - number: 被减数
///   - anotherNumber: 减数
///   - return 结果
+ (nonnull NSNumber *)subtractOperationWithDecimalNumber:(nonnull NSNumber *)number
                                    anOtherDecimalNumber:(nonnull NSNumber *)anotherNumber;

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
                          step:(double)step;

@end

NS_ASSUME_NONNULL_END
