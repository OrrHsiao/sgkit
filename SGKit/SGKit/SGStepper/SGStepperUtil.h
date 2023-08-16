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

+ (double)getRoundDownDoubleWithValue:(double)value afterPoint:(short)position;

+ (nullable NSString *)getRoundDownStringWithValue:(double)value afterPoint:(short)position;

@end

NS_ASSUME_NONNULL_END
