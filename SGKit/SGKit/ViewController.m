//
//  ViewController.m
//  SGKit
//
//  Created by OrrHsiao on 2023/8/9.
//

#import "ViewController.h"
#import <Masonry/Masonry.h>
#import "DemoTableViewCell.h"
#import "SGStepperButton.h"
#import "SGStepperUtil.h"

static NSString *cellId = @"demoCellId";

@interface ViewController ()<UITableViewDataSource, UITableViewDelegate, SGStepperValueFormatterDelegate>

/// 列表视图
@property (nonatomic, strong, nonnull) UITableView *tableView;

/// Section标题数组
@property (nonatomic, copy, nonnull) NSArray <NSString *>*sectionTitleArray;

/// cell标题二维数组
@property (nonatomic, copy, nonnull) NSArray <NSArray *>*cellTitleArray;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self initViews];
}

- (void)initViews {
    [self.view addSubview:self.tableView];
    
//    SGStepperButton *btn = [[SGStepperButton alloc] initWithType:SGStepperButtonTypeIncrease theme:SGStepperThemeDefault];
//    [self.view addSubview:btn];
//    [btn.button addTarget:self action:@selector(click) forControlEvents:UIControlEventTouchUpInside];
//    [btn mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.left.top.offset(50);
//            make.width.height.offset(50);
//    }];
//    btn.readonly = YES;
}

- (void)click {
    NSLog(@"111");
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    [self.tableView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(self.view.safeAreaInsets.top);
        make.left.right.bottom.offset(0);
    }];
}

/// 配置每个步进器的样式
/// - Parameters:
///   - cell: <#cell description#>
///   - indexPath: <#indexPath description#>
- (void)configStepperWithCell:(DemoTableViewCell *)cell indexPath:(nonnull NSIndexPath *)indexPath {
    cell.textLabel.text = self.cellTitleArray[indexPath.section][indexPath.row];
    //恢复stepper到默认
    [cell.stepper resetToDefault];
    switch (indexPath.section) {
        case 0:
            cell.stepper.theme = SGStepperThemeDefault;
            if (indexPath.row == 0) {
                //单边禁用
                cell.stepper.decreaseDisabled = YES;
            }else if (indexPath.row == 1) {
                //可用状态
            }else if (indexPath.row == 2) {
                //禁用状态
                cell.stepper.disabled = YES;
            }
            break;
        case 1:
            cell.stepper.theme = SGStepperThemeDefault;
            if (indexPath.row == 0) {
                //设置最大最小值
                cell.stepper.max = 8;
                cell.stepper.min = 1;
                cell.stepper.step = 2;
                cell.stepper.equalLimitDisabled = NO;
            }
            break;
        case 2:
            cell.stepper.theme = SGStepperThemeDefault;
            if (indexPath.row == 0) {
                //设置小数点
                cell.stepper.digits = 2;
            }
            break;
        case 3:
            cell.stepper.theme = SGStepperThemeDefault;
            if (indexPath.row == 0) {
                //自定义步长
                cell.stepper.step = 2;
            }
            break;
        case 4:
            cell.stepper.theme = SGStepperThemeDefault;
            if (indexPath.row == 0) {
                //只读
                cell.stepper.readonly = YES;
            }
            break;
        case 5:
            //边框风格
            cell.stepper.theme = SGStepperThemeSquare;
            if (indexPath.row == 0) {
                //右边禁用
                cell.stepper.increaseDisabled = YES;
            }
            break;
        case 6:
            //圆角风格
            cell.stepper.theme = SGStepperThemeRound;
            if (indexPath.row == 0) {
                //右边禁用
                cell.stepper.decreaseDisabled = YES;
            }
            break;
        case 7:
            //自定义格式化器
            cell.stepper.formatterDelegate = self;
            break;
            
        default:
            break;
    }
}

#pragma mark - UITableViewDataSource And Delegate
- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    DemoTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellId];
    if (!cell) {
        cell = [[DemoTableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:cellId];
    }
    cell.textLabel.text = self.cellTitleArray[indexPath.section][indexPath.row];
    [self configStepperWithCell:cell indexPath:indexPath];
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NSArray *childTitleArr = self.cellTitleArray[section];
    return childTitleArr.count;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.sectionTitleArray.count;
}

- (nullable NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section {
    return self.sectionTitleArray[section];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 60;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 30;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return 0;
}

#pragma mark - SGStepperValueFormatterDelegate
- (nullable NSString *)stepper:(nonnull SGStepper *)stepper formatValue:(double)value {
    return [NSString stringWithFormat:@"$%.1f", value];
}

#pragma mark - Setter And Getter
- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.backgroundColor = [UIColor colorWithRed:242/255.0 green:242/255.0 blue:242/255.0 alpha:1];
        [_tableView registerClass:[DemoTableViewCell class] forCellReuseIdentifier:cellId];
        _tableView.dataSource = self;
        _tableView.delegate = self;
    }
    return _tableView;
}

- (NSArray<NSString *> *)sectionTitleArray {
    if (!_sectionTitleArray) {
        _sectionTitleArray = @[
            @"默认",
            @"设置最大/最小值",
            @"设置固定小数点",
            @"自定义步长",
            @"只读（只读状态没有光标显示）",
            @"显示边框",
            @"圆角风格",
            @"自定义格式化器"
        ];
    }
    return _sectionTitleArray;
}

- (NSArray<NSArray *> *)cellTitleArray {
    if (!_cellTitleArray) {
        _cellTitleArray = @[
            @[
                @"单边禁用",
                @"可用状态",
                @"禁用状态",
            ],
            @[
                @"设置最大/最小值",
            ],
            @[
                @"设置小数点",
            ],
            @[
                @"自定义步长",
            ],
            @[
                @"只读",
            ],
            @[
                @"显示边框",
            ],
            @[
                @"圆角风格",
            ],
            @[
                @"自定义格式化器"
            ],
        ];
    }
    return _cellTitleArray;
}

@end
