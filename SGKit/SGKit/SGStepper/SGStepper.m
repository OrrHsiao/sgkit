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

/// 初始化方法
- (instancetype)init {
    self = [self initWithTheme:SGStepperThemeDefault];
    return self;
}

/// 初始化方法
/// - Parameter theme: 步进器主题
/// - return 实例对象
- (instancetype)initWithTheme:(SGStepperTheme)theme {
    self = [super init];
    if (self) {
        [self initViews];
        [self layoutViews];
        _theme = theme;
        [self resetToDefault];
    }
    return self;
}

/// 恢复默认设置
- (void)resetToDefault {
    self.defaultValue = 1;
    self.allowEmpty = NO;
    self.digits = 0;
    self.readonly = NO;
    self.disabled = NO;
    self.max = DBL_MAX;
    self.min = 1;
    self.equalLimitDisabled = NO;
    self.step = 1;
    self.theme = _theme;
    self.value = self.defaultValue;
    self.cursorColor = [UIColor systemBlueColor];
    self.showThousandsSeparator = NO;
}

/// 初始化并添加视图
- (void)initViews {
    [self addSubview:self.decreaseButton];
    [self addSubview:self.increaseButton];
    [self addSubview:self.inputView];
}

/// 视图布局
- (void)layoutSubviews {
    [super layoutSubviews];
    //按钮边距
    CGFloat buttonMargin = 0;
    if (self.theme == SGStepperThemeSquare) {
        //theme为边框时,边距等于边框宽邸
        buttonMargin = [SGStepperDefaultTheme stepperBoardWidth];
    } else {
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
    } else {
        //按钮有边距,控件间距占用按钮边框位置
        space = buttonMargin;
    }
    [self.inputView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.decreaseButton.mas_right).offset(space);
        make.right.equalTo(self.increaseButton.mas_left).offset(-space);
        make.top.bottom.offset(0);
    }];
}

- (void)layoutViews {
//    //按钮边距
//    CGFloat buttonMargin = 0;
//    if (self.theme == SGStepperThemeSquare) {
//        //theme为边框时,边距等于边框宽邸
//        buttonMargin = [SGStepperDefaultTheme stepperBoardWidth];
//    } else {
//        buttonMargin = 0;
//    }
//    [self.decreaseButton mas_remakeConstraints:^(MASConstraintMaker *make) {
//        make.left.offset(buttonMargin);
//        make.top.offset(buttonMargin);
//        make.bottom.offset(-buttonMargin);
//        make.width.equalTo(self.decreaseButton.mas_height);
//    }];
//    [self.increaseButton mas_remakeConstraints:^(MASConstraintMaker *make) {
//        make.right.offset(-buttonMargin);
//        make.top.offset(buttonMargin);
//        make.bottom.offset(-buttonMargin);
//        make.width.equalTo(self.decreaseButton.mas_height);
//    }];
//    //控件间间距
//    CGFloat space = 0;
//    if (buttonMargin <= 0) {
//        //按钮没有边距,控件间距默认为1
//        space = 1;
//    } else {
//        //按钮有边距,控件间距占用按钮边框位置
//        space = buttonMargin;
//    }
//    [self.inputView mas_remakeConstraints:^(MASConstraintMaker *make) {
//        make.left.equalTo(self.decreaseButton.mas_right).offset(space);
//        make.right.equalTo(self.increaseButton.mas_left).offset(-space);
//        make.top.bottom.offset(0);
//    }];
}

/// 更新主题样式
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
//    [self layoutViews];
}

/// 点击+号按钮
- (void)clickIncreaseButton {
    //收回键盘
    [self.inputView.textFiled resignFirstResponder];
    //执行运算逻辑
    self.value = [SGStepperLogic operateWithValue:self.value handleType:SGStepperOpearateTypeIncrease defaultValue:self.defaultValue digits:self.digits max:self.max min:self.min equalLimitDisabled:self.equalLimitDisabled step:self.step showThousandsSeparator:self.showThousandsSeparator];
}

/// 点击-号按钮
- (void)clickDecreaseButton {
    //收回键盘
    [self.inputView.textFiled resignFirstResponder];
    //执行运算逻辑
    self.value = [SGStepperLogic operateWithValue:self.value handleType:SGStepperOpearateTypeDecrease defaultValue:self.defaultValue digits:self.digits max:self.max min:self.min equalLimitDisabled:self.equalLimitDisabled step:self.step showThousandsSeparator:self.showThousandsSeparator];
}

/// 更新输入框显示的值
- (void)updateDisplayValue {
    NSString *stringValue = [SGStepperLogic formatterDoubleToString:self.value afterPoint:self.digits showThousandsSeparator:self.showThousandsSeparator];
    self.inputView.value = stringValue;
    //更新+/-按钮的禁用状态
    BOOL canOperateValueIncrease = [SGStepperLogic checkValueIsCanOperate:self.value handleType:SGStepperOpearateTypeIncrease max:self.max min:self.min equalLimitDisabled:self.equalLimitDisabled step:self.step];
    if (canOperateValueIncrease) {
        self.increaseDisabled = NO;
    } else {
        self.increaseDisabled = YES;
    }
    BOOL canOperateValueDecrease = [SGStepperLogic checkValueIsCanOperate:self.value handleType:SGStepperOpearateTypeDecrease max:self.max min:self.min equalLimitDisabled:self.equalLimitDisabled step:self.step];
    if (canOperateValueDecrease) {
        self.decreaseDisabled = NO;
    } else {
        self.decreaseDisabled = YES;
    }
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
        //不调用set方法,因为样式已经更新过了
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
    //更新一下readonly的值,不调用set方法,因为样式已经更新过了
    _inputReadonly = self.inputDisabled;
    //更新关联属性disabled
    [self refreshAssociatedPropertyDisabled];
}

/// 根据-号的是否禁用属性,刷新输入框样式
- (void)refreshDecreaseButtonDisabledStyle {
    self.decreaseButton.disabled = self.decreaseDisabled;
    //更新一下readonly的值,不调用set方法,因为样式已经更新过了
    _decreaseReadonly = self.decreaseReadonly;
    //更新关联属性readonly
    [self refreshAssociatedPropertyDisabled];
}

/// 根据+号的是否禁用属性,刷新输入框样式
- (void)refreshIncreaseButtonDisabledStyle {
    self.increaseButton.disabled = self.increaseDisabled;
    //更新一下readonly的值,不调用set方法,因为样式已经更新过了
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
        //不调用set方法,因为样式已经更新过了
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

/// 检验内容是否是有效的步进器值
/// - Parameter value: 字符串
- (BOOL)checkValueIsValid:(NSString *)value {
    //允许输入空值,在即将结束编辑时处理
    if ([value isEqualToString:@""]) {
        return YES;
    }
    BOOL allowDigits = YES;
    if (self.digits > 0) {
        allowDigits = YES;
    } else {
        allowDigits = NO;
    }
    if (allowDigits) {
        //允许输入小数
        if ([SGStepperLogic isPureInteger:value]) {
            return YES;
        } else if ([SGStepperLogic isPureDouble:value]) {
            return YES;
        } else {
            return NO;
        }
    } else {
        if ([SGStepperLogic isPureInteger:value]) {
            return YES;
        } else {
            return NO;
        }
    }
    return NO;
}

#pragma mark - SGStepperValueEditDelegate
/// 输入内容即将改变
/// - Parameters:
///   - textField: 输入框
///   - range: 改变的内容的range
///   - string: 改变的内容
- (BOOL)valueWillChange:(NSString *)value {
    return [self checkValueIsValid:value];
}

/// 即将结束编辑内容
/// - Parameter value: 输入框内容
/// return 是否允许收回键盘 YES 是 NO 否
- (BOOL)valueShouldEndEditing:(NSString *)value {
    //判断输入的内容是否有效
    if (value == nil || [value isEqualToString:@""]) {
        //输入框内容为空,允许为空时,可以收回键盘,不允许为空时,不允许收回键盘
        if (self.allowEmpty) {
            return YES;
        } else {
            return NO;
        }
    }
    return [self checkValueIsValid:value];
}

/// 已结束编辑内容
/// - Parameter value: 输入框内容
- (void)valueDidEndEditing:(NSString *)value {
    //如果是空值,则将value设置为默认值
    if (!value || [value isEqualToString:@""]) {
        value = [NSString stringWithFormat:@"%f", self.defaultValue];
    }
    //设置到value,同时对值进行进行格式化
    self.value = [SGStepperLogic formatterStringToDouble:value showThousandsSeparator:self.showThousandsSeparator];
}

#pragma mark - Setter And Getter
/// +号按钮get方法
- (SGStepperButton *)increaseButton {
    if (!_increaseButton) {
        _increaseButton = [[SGStepperButton alloc] initWithType:SGStepperOpearateTypeIncrease theme:self.theme];
        [_increaseButton.button addTarget:self action:@selector(clickIncreaseButton) forControlEvents:UIControlEventTouchUpInside];
    }
    return _increaseButton;
}

/// -号按钮get方法
- (SGStepperButton *)decreaseButton {
    if (!_decreaseButton) {
        _decreaseButton = [[SGStepperButton alloc] initWithType:SGStepperOpearateTypeDecrease theme:self.theme];
        [_decreaseButton.button addTarget:self action:@selector(clickDecreaseButton) forControlEvents:UIControlEventTouchUpInside];
    }
    return _decreaseButton;
}

/// 输入视图get方法
- (SGStepperInputView *)inputView {
    if (!_inputView) {
        _inputView = [[SGStepperInputView alloc] initWithTheme:self.theme];
        _inputView.delegate = self;
    }
    return _inputView;
}

/// 设置主题
/// - Parameter theme: 主题样式
- (void)setTheme:(SGStepperTheme)theme {
    _theme = theme;
    [self refreshTheme];
}

/// 设置输入框是否只读属性
/// - Parameter inputReadonly: YES:只读 NO:可编辑
- (void)setInputReadonly:(BOOL)inputReadonly {
    _inputReadonly = inputReadonly;
    [self refreshInputReadonlyStyle];
}

/// 设置-号按钮是否只读属性
/// - Parameter decreaseReadonly: YES:只读 NO:可点击
- (void)setDecreaseReadonly:(BOOL)decreaseReadonly {
    _decreaseReadonly = decreaseReadonly;
    [self refreshDecreaseButtonReadonlyStyle];
}

/// 设置+号按钮是否只读属性
/// - Parameter increaseReadonly: YES:只读 NO:可点击
- (void)setIncreaseReadonly:(BOOL)increaseReadonly {
    _increaseReadonly = increaseReadonly;
    [self refreshIncreaseButtonReadonlyStyle];
}

/// 设置步进器是否只读属性,同步改变输入框/+/-视图
/// - Parameter readonly: YES:只读 NO:可交互
- (void)setReadonly:(BOOL)readonly {
    _readonly = readonly;
    [self refreshReadonlyStyle];
}

/// 设置输入框是否禁用属性,同步更新该输入框的readonly属性
/// - Parameter inputDisabled: YES:禁用 NO:不禁用
- (void)setInputDisabled:(BOOL)inputDisabled {
    _inputDisabled = inputDisabled;
    [self refreshInputDisabledStyle];
}

/// 设置-号按钮是否禁用,同步更新该按钮的readonly属性
/// - Parameter decreaseDisabled: YES:禁用 NO:不禁用
- (void)setDecreaseDisabled:(BOOL)decreaseDisabled {
    _decreaseDisabled = decreaseDisabled;
    [self refreshDecreaseButtonDisabledStyle];
}

/// 设置+号按钮是否禁用,同步更新该按钮的readonly属性
/// - Parameter increaseDisabled: YES:禁用 NO:不禁用
- (void)setIncreaseDisabled:(BOOL)increaseDisabled {
    _increaseDisabled = increaseDisabled;
    [self refreshIncreaseButtonDisabledStyle];
}

/// 设置步进器是否禁用,同步更新步进器的readonly属性
/// - Parameter disabled: YES:禁用 NO:不禁用
- (void)setDisabled:(BOOL)disabled {
    _disabled = disabled;
    [self refreshDisabledStyle];
}

/// 设置值,内部会进行格式化,调用外部formatter代理并同步更新输入框的值
/// - Parameter value: 值
- (void)setValue:(double)value {
    //直接设置值时,也调用一下运算逻辑去处理最大最小值相关的逻辑
    _value = [SGStepperLogic operateWithValue:value handleType:SGStepperOpearateTypeIncrease defaultValue:self.defaultValue digits:self.digits max:self.max min:self.min equalLimitDisabled:self.equalLimitDisabled step:0 showThousandsSeparator:self.showThousandsSeparator];
    [self updateDisplayValue];
}

/// 设置格式化到小数点后的固定位数
/// - Parameter digits: 位数
- (void)setDigits:(short)digits {
    _digits = digits;
    //刷新一下显示的样式
    [self updateDisplayValue];
}

/// 设置光标颜色
/// - Parameter cursorColor: 颜色
- (void)setCursorColor:(UIColor *)cursorColor {
    _cursorColor = cursorColor;
    self.inputView.textFiled.tintColor = cursorColor;
}

/// 设置是否展示千分符
/// - Parameter showThousandsSeparator: YES:展示 NO:不展示
- (void)setShowThousandsSeparator:(BOOL)showThousandsSeparator {
    _showThousandsSeparator = showThousandsSeparator;
    [self updateDisplayValue];
}

/// 设置是否允许操作大于/小于极限值时,是否允许等于极限值
/// - Parameter equalLimitDisabled: YES:允许 NO:不允许
- (void)setEqualLimitDisabled:(BOOL)equalLimitDisabled {
    _equalLimitDisabled = equalLimitDisabled;
    [self updateDisplayValue];
}

- (void)setMax:(double)max {
    _max = max;
    [self updateDisplayValue];
}

- (void)setMin:(double)min {
    _min = min;
    [self updateDisplayValue];
}

@end
