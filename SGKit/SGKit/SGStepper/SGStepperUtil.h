//
//  SGStepperUtil.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/15.
//

#import <Foundation/Foundation.h>
#import "SGStepperConstDefine.h"

NS_ASSUME_NONNULL_BEGIN

@interface SGStepperUtil : NSObject

/// 判断字符串是否是Integer类型
/// - Parameter string: 字符串
+ (BOOL)isPureInteger:(nullable NSString *)string;

/// 判断字符串是否是double类型
/// - Parameter string: 字符串
+ (BOOL)isPureDouble:(nullable NSString *)string;

/// 裁剪double数值到n位小数点后,不四舍五入
/// - Parameters:
///   - value: double数值
///   - position: 小数点位数
///   - return 格式化后的double
+ (double)roundDownDoubleValue:(double)value afterPoint:(short)position;

/// 格式化double数值到n位小数点后,不四舍五入
/// - Parameters:
///   - value: 值
///   - position: 格式化后的double(字符串类型)
+ (nullable NSString *)formatterDoubleInRoundDownMode:(double)value afterPoint:(short)position;

/// 加法运算
/// - Parameters:
///   - number: 值1
///   - anotherNumber: 值2
///   - return 结果
- (nonnull NSNumber *)addOperationWithNumber:(nonnull NSNumber *)number anNumber:(nonnull NSNumber *)anotherNumber;

/// 减法运算
/// - Parameters:
///   - number: 被减数
///   - anotherNumber: 减数
///   - return 结果
- (nonnull NSNumber *)subtractOperationWithDecimalNumber:(nonnull NSNumber *)number anOtherDecimalNumber:(nonnull NSNumber *)anotherNumber;

@end

NS_ASSUME_NONNULL_END
