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
#import "SGStepperInputView.h"

static NSString *cellId = @"demoCellId";

@interface ViewController ()<UITableViewDataSource, UITableViewDelegate>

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

/// 初始化视图
- (void)initViews {
    [self.view addSubview:self.tableView];
}

/// 视图布局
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
                //单边禁用,通过设置最大/最小值触发
                cell.stepper.min = 0;
                cell.stepper.value = 1;
            }else if (indexPath.row == 1) {
                //可用状态
                cell.stepper.equalLimitDisabled = YES;
                cell.stepper.min = 0;
            }else if (indexPath.row == 2) {
                //禁用状态
                cell.stepper.disabled = YES;
            }
            break;
        case 1:
            cell.stepper.theme = SGStepperThemeDefault;
            if (indexPath.row == 0) {
                //设置最大最小值
                cell.stepper.max = 4;
                cell.stepper.min = 0;
                cell.stepper.value = 2;
                cell.stepper.equalLimitDisabled = YES;
            }
            break;
        case 2:
            cell.stepper.theme = SGStepperThemeDefault;
            if (indexPath.row == 0) {
                //设置小数点
                cell.stepper.digits = 1;
                cell.stepper.min = -10;
            }
            break;
        case 3:
            cell.stepper.theme = SGStepperThemeDefault;
            if (indexPath.row == 0) {
                //自定义步长
                cell.stepper.step = 2;
                cell.stepper.min = -10;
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
                //右边禁用,通过设置最大/最小值触发
                cell.stepper.max = 2;
                //左边可用,通过设置最大/最小值触发
                cell.stepper.min = -10;
            }
            break;
        case 6:
            //圆角风格
            cell.stepper.theme = SGStepperThemeRound;
            if (indexPath.row == 0) {
                //右边禁用,通过设置最大/最小值触发
                cell.stepper.max = 2;
                cell.stepper.min = -10;
            }
            break;
        case 7:
            //自定义光标颜色
            cell.stepper.cursorColor = [UIColor redColor];
            cell.stepper.min = -10;
            break;
        case 8:
            //展示千分符
            cell.stepper.showThousandsSeparator = YES;
            cell.stepper.value = 1111;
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

#pragma mark - Setter And Getter
/// tableview get方法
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

/// cell section标题get方法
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
            @"自定义光标颜色",
            @"千分符",
        ];
    }
    return _sectionTitleArray;
}

/// cell标题数组get方法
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
                @"自定义光标颜色"
            ],
            @[
                @"千分符",
            ],
        ];
    }
    return _cellTitleArray;
}

@end
