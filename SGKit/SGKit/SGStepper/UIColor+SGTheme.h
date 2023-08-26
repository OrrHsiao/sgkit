//
//  UIColor+SGTheme.h
//  SGKit
//
//  Created by Chao on 2023/7/20.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIColor (SGTheme)

/* 品牌色 */

/* 主色 */
/// #D26200 点击(高亮)
+ (UIColor *)primary5;
/// #FF8100 常规
+ (UIColor *)primary4;
/// #FFD18B 一般禁用
+ (UIColor *)primary3;
/// #FFE6BA 文字禁用
+ (UIColor *)primary2;
/// #FFF7E8 浅色/白底悬浮
+ (UIColor *)primary1;

/* 中性色 */

/* 线条 */
/// #E8E8E8 深/灰底-分割线
+ (UIColor *)line;

/* 填充 */
/// #BFBFBF 重/特殊场景
+ (UIColor *)fill4;
/// #E8E8E8 深/灰底
+ (UIColor *)fill3;
/// #F7F7F7 常规/白底悬浮
+ (UIColor *)fill2;
/// #FAFAFA 浅/禁用
+ (UIColor *)fill1;
/// #FFFFFF 纯白填充
+ (UIColor *)white;

/* 文字 */
/// #222222 强调/正文标题
+ (UIColor *)text5;
/// #666666 描述性文字/段落/辅助说明文字
+ (UIColor *)text4;
/// #999999 TabBar未选中文字/可视化图表辅助说明
+ (UIColor *)text3;
/// #CCCCCC 置灰/禁用信息
+ (UIColor *)text2;
/// #FFFFFF 纯白文字
+ (UIColor *)text1;

/* 功能色 */

/* 成功 */
/// #1A9280 点击(高亮)
+ (UIColor *)success7;
/// #28A991 常规
+ (UIColor *)success6;
/// #8DDDC6 禁用
+ (UIColor *)success3;
/// #B8EEDD 特殊场景
+ (UIColor *)success2;
/// #E8FFF7 浅色背景
+ (UIColor *)success1;

/* 警告/提醒 */
/// #C97B15 点击(高亮)
+ (UIColor *)warning7;
/// #F3A022 常规
+ (UIColor *)warning6;
/// #FADC97 禁用
+ (UIColor *)warning3;
/// #FDECBF 特殊场景
+ (UIColor *)warning2;
/// #FFFAE8 浅色背景
+ (UIColor *)warning1;

/* 警告/提醒 */
/// #CC3032 点击(高亮)
+ (UIColor *)danger7;
/// #F6504D 常规
+ (UIColor *)danger6;
/// #FBB2A9 禁用
+ (UIColor *)danger3;
/// #FDD0C8 特殊场景
+ (UIColor *)danger2;
/// #FFECE8 浅色背景
+ (UIColor *)danger1;

/* 开关 */
/// #34C759 开关打开背景
+ (UIColor *)switch1;
/// #11111126 开关关闭背景
+ (UIColor *)switch2;
/// #4DD8654D 开关打开置灰背景
+ (UIColor *)switch3;
/// #78787829 开关关闭置灰背景
+ (UIColor *)switch4;

@end

NS_ASSUME_NONNULL_END
