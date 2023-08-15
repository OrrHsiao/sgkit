//
//  SGStepper.m
//  SGKit
//
//  Created by 萧傲 on 2023/8/9.
//

#import "SGStepper.h"
#import "SGStepperButton.h"
#import "SGStepperInputView.h"
#import "SGStepperDefaultTheme.h"
#import "SGStepperUtil.h"
#import "SGStepperLogic.h"

#import <Masonry/Masonry.h>

@interface SGStepper ()<SGStepperValueEditDelegate>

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
    self = [self initWithTheme:SGStepperThemeDefault];
    return self;
}

/// 初始化方法
/// - Parameter theme: 步进器主题
- (instancetype)initWithTheme:(SGStepperTheme)theme {
    self = [super init];
    if (self) {
        [self initViews];
        _theme = theme;
        [self resetToDefault];
    }
    return self;
}

/// 恢复默认设置
- (void)resetToDefault {
    self.defaultValue = 1;
    self.allowEmpty = NO;
    self.digits = 2;
    self.disabled = NO;
    self.readonly = NO;
    self.max = DBL_MAX;
    self.min = 1;
    self.equalLimitDisabled = NO;
    self.step = 0.05;
    self.theme = _theme;
    self.value = self.defaultValue;
}

- (void)initViews {
//    self.backgroundColor = [UIColor whiteColor];
    [self addSubview:self.decreaseButton];
    [self addSubview:self.increaseButton];
    [self addSubview:self.inputView];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    //按钮边距
    CGFloat buttonMargin = 0;
    if (self.theme == SGStepperThemeSquare) {
        //theme为边框时,边距等于边框宽邸
        buttonMargin = [SGStepperDefaultTheme stepperBoardWidth];
    }else{
        buttonMargin = 0;
    }
    //按钮宽高
    CGFloat buttonSize = self.frame.size.height - (buttonMargin * 2);
    [self.decreaseButton mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(buttonMargin);
        make.top.offset(buttonMargin);
        make.bottom.offset(-buttonMargin);
        make.width.offset(buttonSize);
    }];
    [self.increaseButton mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-buttonMargin);
        make.top.offset(buttonMargin);
        make.bottom.offset(-buttonMargin);
        make.width.offset(buttonSize);
    }];
    //控件间间距
    CGFloat space = 0;
    if (buttonMargin <= 0) {
        //按钮没有边距,控件间距默认为1
        space = 1;
    }else{
        //按钮有边距,控件间距占用按钮边框位置
        space = buttonMargin;
    }
    [self.inputView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.decreaseButton.mas_right).offset(space);
        make.right.equalTo(self.increaseButton.mas_left).offset(-space);
        make.top.bottom.offset(0);
    }];
}

/// 更新主图
- (void)refreshTheme {
    //更新自身样式
    switch (self.theme) {
        case SGStepperThemeDefault:
            self.clipsToBounds = YES;
            self.layer.cornerRadius = [SGStepperDefaultTheme stepperCornerRadius];
            self.layer.borderWidth = 0;
            self.layer.borderColor = [UIColor clearColor].CGColor;
            self.backgroundColor = [UIColor whiteColor];
            break;
        case  SGStepperThemeSquare:
            self.clipsToBounds = YES;
            self.layer.cornerRadius = [SGStepperDefaultTheme stepperCornerRadius];
            self.layer.borderWidth = [SGStepperDefaultTheme stepperBoardWidth];
            self.layer.borderColor = [SGStepperDefaultTheme stepperBoardColor].CGColor;
            self.backgroundColor = [SGStepperDefaultTheme stepperBoardColor];
            break;
        case SGStepperThemeRound:
            self.clipsToBounds = NO;
            self.layer.cornerRadius = 0;
            self.layer.borderWidth = 0;
            self.layer.borderColor = [UIColor clearColor].CGColor;
            self.backgroundColor = [UIColor whiteColor];
            break;
        default:
            break;
    }
    //更新子控件样式
    self.decreaseButton.theme = self.theme;
    self.increaseButton.theme = self.theme;
    self.inputView.theme = self.theme;
}

/// 点击+号按钮
- (void)clickIncreaseButton {
    NSLog(@"点击+号按钮");
    _value = [SGStepperLogic operateWithValue:self.value handleType:SGStepperOpearateTypeIncrease defaultValue:self.defaultValue digits:self.digits max:self.max min:self.min equalLimitDisabled:self.equalLimitDisabled step:self.step];
    [self updateDisplayValue];
}

/// 点击-号按钮
- (void)clickDecreaseButton {
    NSLog(@"点击-号按钮");
    _value = [SGStepperLogic operateWithValue:self.value handleType:SGStepperOpearateTypeeDecrease defaultValue:self.defaultValue digits:self.digits max:self.max min:self.min equalLimitDisabled:self.equalLimitDisabled step:self.step];
    [self updateDisplayValue];
}

/// 更新输入框显示的值
- (void)updateDisplayValue {
    NSDecimalNumber *dnValue = [SGStepperUtil notRounding:self.value afterPoint:self.digits];
    NSLog(@"更新页面显示的值:%@", dnValue);
    self.inputView.value = [NSString stringWithFormat:@"%@", dnValue];
}

#pragma mark - readonly
/// 根据输入框的是否只读属性,刷新输入框样式
- (void)refreshInputReadonlyStyle {
    self.inputView.readonly = self.inputReadonly;
    //更新关联属性readonly
    [self refreshAssociatedPropertyReadonly];
}

/// 根据-号的是否只读属性,刷新输入框样式
- (void)refreshDecreaseButtonReadonlyStyle {
    self.decreaseButton.readonly = self.decreaseReadonly;
    //更新关联属性readonly
    [self refreshAssociatedPropertyReadonly];
}

/// 根据+号的是否只读属性,刷新输入框样式
- (void)refreshIncreaseButtonReadonlyStyle {
    self.increaseButton.readonly = self.increaseReadonly;
    //更新关联属性readonly
    [self refreshAssociatedPropertyReadonly];
}

/// 更新关联属性readonly
- (void)refreshAssociatedPropertyReadonly {
    //如果三个子属性都是相同的,更新一下readonly
    if ((self.inputReadonly == self.decreaseReadonly) &&
        (self.decreaseReadonly == self.increaseReadonly) &&
        (self.inputReadonly != self.readonly)) {
        _readonly = self.inputReadonly;
    }
}

/// 根据只读属性,刷新整个步进器的显示样式
- (void)refreshReadonlyStyle {
    self.inputReadonly = self.readonly;
    self.decreaseReadonly = self.readonly;
    self.increaseReadonly = self.readonly;
}

#pragma mark - disabled
/// 根据输入框的是否禁用属性,刷新输入框样式
- (void)refreshInputDisabledStyle {
    self.inputView.disabled = self.inputDisabled;
    //更新一下readonly的值
    _inputReadonly = self.inputDisabled;
    //更新关联属性disabled
    [self refreshAssociatedPropertyDisabled];
}

/// 根据-号的是否禁用属性,刷新输入框样式
- (void)refreshDecreaseButtonDisabledStyle {
    self.decreaseButton.disabled = self.decreaseDisabled;
    //更新一下readonly的值
    _decreaseReadonly = self.decreaseReadonly;
    //更新关联属性readonly
    [self refreshAssociatedPropertyDisabled];
}

/// 根据+号的是否禁用属性,刷新输入框样式
- (void)refreshIncreaseButtonDisabledStyle {
    self.increaseButton.disabled = self.increaseDisabled;
    //更新一下readonly的值
    _increaseReadonly = self.increaseDisabled;
    //更新关联属性readonly
    [self refreshAssociatedPropertyDisabled];
}

/// 更新关联属性disabled
- (void)refreshAssociatedPropertyDisabled {
    //如果三个子属性都是相同的,更新一下readonly
    if ((self.inputDisabled == self.decreaseDisabled) &&
        (self.decreaseDisabled == self.increaseDisabled) &&
        (self.inputDisabled != self.disabled)) {
        _disabled = self.inputDisabled;
    }
}

/// 根据禁用属性,刷新整个步进器的显示样式
- (void)refreshDisabledStyle {
    self.inputDisabled = self.disabled;
    self.decreaseDisabled = self.disabled;
    self.increaseDisabled = self.disabled;
    self.readonly = self.disabled;
}

#pragma mark - SGStepperValueEditDelegate
- (BOOL)valueShouldEndEditing:(NSString *)value {
    //判断输入的内容是否有效
    if (value == nil || [value isEqualToString:@""]) {
        NSLog(@"输入框内容为空,赋默认值");
        self.value = self.defaultValue;
        return YES;
    }
    if ([SGStepperUtil isPureInteger:value]) {
        NSLog(@"输入框内容为Integer");
        return YES;
    }else if ([SGStepperUtil isPureDouble:value]) {
        NSLog(@"输入框内容为double");
        return YES;
    }else{
        NSLog(@"输入框内容不是Integer也不是double");
        return NO;
    }
}

#pragma mark - Setter And Getter
- (SGStepperButton *)increaseButton {
    if (!_increaseButton) {
        _increaseButton = [[SGStepperButton alloc] initWithType:SGStepperOpearateTypeIncrease theme:self.theme];
        [_increaseButton.button addTarget:self action:@selector(clickIncreaseButton) forControlEvents:UIControlEventTouchUpInside];
    }
    return _increaseButton;
}

- (SGStepperButton *)decreaseButton {
    if (!_decreaseButton) {
        _decreaseButton = [[SGStepperButton alloc] initWithType:SGStepperOpearateTypeeDecrease theme:self.theme];
        [_decreaseButton.button addTarget:self action:@selector(clickDecreaseButton) forControlEvents:UIControlEventTouchUpInside];
    }
    return _decreaseButton;
}

- (SGStepperInputView *)inputView {
    if (!_inputView) {
        _inputView = [[SGStepperInputView alloc] initWithTheme:self.theme];
        _inputView.delegate = self;
    }
    return _inputView;
}

- (void)setTheme:(SGStepperTheme)theme {
    _theme = theme;
    [self refreshTheme];
}

- (void)setInputReadonly:(BOOL)inputReadonly {
    _inputReadonly = inputReadonly;
    [self refreshInputReadonlyStyle];
}

- (void)setDecreaseReadonly:(BOOL)decreaseReadonly {
    _decreaseReadonly = decreaseReadonly;
    [self refreshDecreaseButtonReadonlyStyle];
}

- (void)setIncreaseReadonly:(BOOL)increaseReadonly {
    _increaseReadonly = increaseReadonly;
    [self refreshIncreaseButtonReadonlyStyle];
}

- (void)setReadonly:(BOOL)readonly {
    _readonly = readonly;
    [self refreshReadonlyStyle];
}

- (void)setInputDisabled:(BOOL)inputDisabled {
    _inputDisabled = inputDisabled;
    [self refreshInputDisabledStyle];
}

- (void)setDecreaseDisabled:(BOOL)decreaseDisabled {
    _decreaseDisabled = decreaseDisabled;
    [self refreshDecreaseButtonDisabledStyle];
}

- (void)setIncreaseDisabled:(BOOL)increaseDisabled {
    _increaseDisabled = increaseDisabled;
    [self refreshIncreaseButtonDisabledStyle];
}

- (void)setDisabled:(BOOL)disabled {
    _disabled = disabled;
    [self refreshDisabledStyle];
}

- (void)setValue:(double)value {
    _value = [SGStepperLogic operateWithValue:value handleType:SGStepperOpearateTypeIncrease defaultValue:self.defaultValue digits:self.digits max:self.max min:self.min equalLimitDisabled:self.equalLimitDisabled step:0];
    [self updateDisplayValue];
}

@end
