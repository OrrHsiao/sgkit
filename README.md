## SGStepper
步进器组件

|  参数  |  描述  |  类型  |  默认值  |
| --- | --- | --- | --- |
|  value  |  绑定值，传入即受控  |  double  |  -  |
|  defaultValue  |  默认值  |  double  |  1  | 
|  allowEmpty  |  是否允许内容为空  |  BOOL  |  NO  |  
|  digits  |  格式化到小数点后固定位数，设置为 0 表示格式化到整数  |  short  |  0  |
|  readonly  |  步进器只读状态,会同时控制inputReadonly/increaseReadonly/decreaseReadonly属性  |  BOOL  |  NO  |
|  inputReadonly  |  输入框只读状态  |  BOOL  |  NO  |
|  increaseReadonly  |  +号按钮只读状态  |  BOOL  |  NO  |
|  decreaseReadonly  |  -号按钮只读状态  |  BOOL  |  NO  |
|  disabled  |  是否禁用步进器,会同时控制decreaseDisabled/increaseDisabled/inputDisabled/readonly属性  |  BOOL  |  NO  |
|  inputDisabled  |  是否禁用输入框  |  BOOL  |  NO  |
|  increaseDisabled  |  是否禁用步进器+号按钮  |  BOOL  |  NO  |
|  decreaseDisabled  |  是否禁用步进器-号按钮  |  BOOL  |  NO  |
|  max  |  最大值  |  double  |  DBL_MAX  |
|  min  |  最小值  |  double  |  1  |
|  equalLimitDisabled  |  是否允许操作大于/小于极限值时，操作结果等于极限值  |  BOOL  |  NO  |
|  step  |  步长  |  double  |  1  |
|  theme  |  主题风格:默认风格/圆角风格/边框风格  |  enum  |  默认风格  |
|  cursorColor  |  光标颜色  |  UIColor  | [UIColor systemBlueColor]  |
|  formatterDelegate  |  格式化器代理  |  id <SGStepperValueFormatterDelegate>  |  -  |
