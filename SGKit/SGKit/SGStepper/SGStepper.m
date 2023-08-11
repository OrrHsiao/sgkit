//
//  SGStepper.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/9.
//

#import "SGStepper.h"
#import "SGStepperButton.h"
#import "SGStepperInputView.h"
#import <Masonry/Masonry.h>

@interface SGStepper ()

/// +号按钮
@property (nonatomic, strong, nonnull)SGStepperButton *increaseButton;

/// -号按钮
@property (nonatomic, strong, nonnull)SGStepperButton *decreaseButton;

/// 输入视图
@property (nonatomic, strong, nonnull)SGStepperInputView *inputView;

@end

@implementation SGStepper

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

- (instancetype)init {
    self = [super init];
    if (self) {
        [self initViews];
    }
    return self;
}

- (void)initViews {
    self.backgroundColor = [UIColor whiteColor];
    [self addSubview:self.decreaseButton];
    [self addSubview:self.increaseButton];
    [self addSubview:self.inputView];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.decreaseButton mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.top.bottom.offset(0);
        make.width.equalTo(self.mas_height);
    }];
    [self.increaseButton mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.top.bottom.offset(0);
        make.width.equalTo(self.mas_height);
    }];
    [self.inputView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.decreaseButton.mas_right).offset(0);
        make.right.equalTo(self.increaseButton.mas_left).offset(0);
        make.top.bottom.offset(0);
    }];
}

#pragma mark - Setter And Getter
- (SGStepperButton *)increaseButton {
    if (!_increaseButton) {
        _increaseButton = [[SGStepperButton alloc] initWithType:SGStepperButtonTypeIncrease theme:SGStepperThemeDefault];
    }
    return _increaseButton;
}

- (SGStepperButton *)decreaseButton {
    if (!_decreaseButton) {
        _decreaseButton = [[SGStepperButton alloc] initWithType:SGStepperButtonTypeDecrease theme:SGStepperThemeDefault];
    }
    return _decreaseButton;
}

- (SGStepperInputView *)inputView {
    if (!_inputView) {
        _inputView = [[SGStepperInputView alloc] initWithTheme:SGStepperThemeDefault];
    }
    return _inputView;
}

@end
