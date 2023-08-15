//
//  SGStepperBaseView.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/12.
//

#import "SGStepperBaseView.h"

@implementation SGStepperBaseView

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/
/// 初始化方法,根据类型及主题初始化步进器按钮
/// - Parameters:
///   - type: 按钮类型
///   - theme: 步进器主题
- (instancetype)initWithType:(SGStepperOpearateType)type theme:(SGStepperTheme)theme {
    self = [super init];
    return self;
}

@end
