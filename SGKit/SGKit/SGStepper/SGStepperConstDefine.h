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
    /// 默认风格
    SGStepperThemeDefault = 0,
    /// 圆角风格
    SGStepperThemeRound,
    /// 边框风格
    SGStepperThemeSquare,
};

/// 数据操作类型
typedef NS_ENUM (NSInteger, SGStepperOpearateType) {
    /// 增加
    SGStepperOpearateTypeIncrease,
    /// 减少
    SGStepperOpearateTypeeDecrease,
};

#endif /* SGStepperConstDefine_h */
