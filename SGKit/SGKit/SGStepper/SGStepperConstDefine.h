//
//  SGStepperConstDefine.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/10.
//  定义SGStepper需要使用的常量

#ifndef SGStepperConstDefine_h
#define SGStepperConstDefine_h

/// 步进器主题
typedef NS_ENUM(NSInteger, SGStepperTheme) {
    SGStepperThemeDefault = 0, // 默认风格
    SGStepperThemeRound, // 圆角风格
    SGStepperThemeSquare, // 边框风格
};

/// 数据操作类型
typedef NS_ENUM (NSInteger, SGStepperOpearateType) {
    SGStepperOpearateTypeIncrease, // 增加
    SGStepperOpearateTypeeDecrease, // 减少
};

#endif /* SGStepperConstDefine_h */
