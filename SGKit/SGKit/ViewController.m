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

- (void)initViews {
    [self.view addSubview:self.tableView];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    [self.tableView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(self.view.safeAreaInsets.top);
        make.left.right.bottom.offset(0);
    }];
}

#pragma mark - UITableViewDataSource And Delegate
- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellId];
    if (!cell) {
        cell = [[DemoTableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:cellId];
    }
    cell.textLabel.text = self.cellTitleArray[indexPath.section][indexPath.row];
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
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
        ];
    }
    return _cellTitleArray;
}

@end
