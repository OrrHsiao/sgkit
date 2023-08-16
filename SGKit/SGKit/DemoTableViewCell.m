//
//  DemoTableViewCell.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/9.
//

#import "DemoTableViewCell.h"
#import <Masonry/Masonry.h>

@implementation DemoTableViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self initViews];
    }
    return self;
}

- (void)initViews {
    self.selectionStyle = UITableViewCellSelectionStyleNone;
    self.contentView.backgroundColor = [UIColor whiteColor];
    [self.contentView addSubview:self.stepper];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.stepper mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-14);
        make.width.offset(110);
        make.height.offset(30);
        make.centerY.equalTo(self.contentView.mas_centerY);
    }];
}

#pragma mark - Setter And Getter
- (SGStepper *)stepper {
    if (!_stepper) {
        _stepper = [[SGStepper alloc] init];
    }
    return _stepper;
}

@end
