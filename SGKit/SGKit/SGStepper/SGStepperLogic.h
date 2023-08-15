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

+ (double)operateWithValue:(double)value
                handleType:(SGStepperOpearateType)operateType
              defaultValue:(double)defaultValue
                    digits:(short)digits
                       max:(double)max
                       min:(double)min
        equalLimitDisabled:(BOOL)equalLimitDisabled
                      step:(double)step;

@end

NS_ASSUME_NONNULL_END
