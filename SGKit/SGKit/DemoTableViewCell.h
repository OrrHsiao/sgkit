//
//  DemoTableViewCell.h
//  SGKit
//
//  Created by 萧傲 on 2023/8/9.
//

#import <UIKit/UIKit.h>
#import "SGStepper.h"

NS_ASSUME_NONNULL_BEGIN

@interface DemoTableViewCell : UITableViewCell

/// 步进器
@property (nonatomic, strong, nonnull) SGStepper *stepper;

@end

NS_ASSUME_NONNULL_END
