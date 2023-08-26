//
//  UIColor+SGKit.h
//  SGKit
//
//  Created by Chao on 2023/6/30.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIColor (SGKit)

/// 通过 hex 字符串创建颜色
/// @param hexStr hex 字符串，exp: @"0xF0F", @"66ccff", @"#66CCFF88"
+ (UIColor *)colorWithHexString:(NSString *)hexStr;

/// 判断颜色是否相等
/// @param otherColor 需要对比的颜色
- (BOOL)isEqualToColor:(UIColor *)otherColor;

/**
 Indicates whether two colors are equal.

 @param otherColor color to be compared
 @param tolerance tolerance
 @return if YES, indicates that the specified colors are equal.
         If the colors are not equal, the value is NO.
 */

- (BOOL)isEqualToColor:(UIColor *)otherColor
         withTolerance:(CGFloat)tolerance;

/// 通过一个比例获取两个颜色之间的颜色
/// @param color1 第一个颜色
/// @param color2 第二个颜色
/// @param ratio 比例
+ (UIColor *)ratioColorBetweenColor:(UIColor *)color1
                           andColor:(UIColor *)color2
                              ratio:(CGFloat)ratio;

@end

NS_ASSUME_NONNULL_END
