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

@end

NS_ASSUME_NONNULL_END
