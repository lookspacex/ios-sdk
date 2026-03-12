

#import "ViewController.h"
#import <MainSDK/MainSDK.h>

@interface ViewController ()

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    NSLog(@"太痛苦了呢");
    [self addButtons];
}

-(void)addButtons{
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:@"点击我" forState: UIControlStateNormal];
    [button addTarget:self action:@selector(click) forControlEvents:UIControlEventTouchUpInside];
    button.frame = CGRectMake(100, 100, 100, 100);
    [self.view addSubview:button];
}

-(void)click{
    NSLog(@"我被点击了呢");
    [[MainSDKTool sharedInstance] initSDK:@{@"name":@"我在测试呢"}];
}

@end
