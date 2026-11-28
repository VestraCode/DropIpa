#import "RootViewController.h"
#import <MobileCoreServices/MobileCoreServices.h>
#import <objc/runtime.h>

// Объявляем приватные функции установки (которые патчит AppSync)
@interface MobileInstallationHelper : NSObject
+ (BOOL)installApplication:(NSURL *)ipaURL withOptions:(NSDictionary *)options;
@end

@implementation RootViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"DropIPA";
    self.view.backgroundColor = [UIColor whiteColor];

    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 100, self.view.bounds.size.width - 40, 40)];
    titleLabel.text = @"DropIPA Installer";
    titleLabel.font = [UIFont boldSystemFontOfSize:24];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:titleLabel];

    UIButton *installButton = [UIButton buttonWithType:UIButtonTypeSystem];
    installButton.frame = CGRectMake(50, 180, self.view.bounds.size.width - 100, 50);
    [installButton setTitle:@"Выбрать IPA файл" forState:UIControlStateNormal];
    installButton.titleLabel.font = [UIFont systemFontOfSize:20];
    installButton.backgroundColor = [UIColor colorWithRed:0.0 green:0.47 blue:1.0 alpha:1.0];
    [installButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    installButton.layer.cornerRadius = 10;
    [installButton addTarget:self action:@selector(selectIPA) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:installButton];

    self.statusLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 260, self.view.bounds.size.width - 40, 100)];
    self.statusLabel.text = @"Ожидание файла...";
    self.statusLabel.textAlignment = NSTextAlignmentCenter;
    self.statusLabel.numberOfLines = 0;
    [self.view addSubview:self.statusLabel];
}

- (void)selectIPA {
    UIDocumentPickerViewController *picker = [[UIDocumentPickerViewController alloc] initWithDocumentTypes:@[@"com.apple.ipa", @"public.data"] inMode:UIDocumentPickerModeImport];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls {
    NSURL *ipaURL = urls.firstObject;
    if (ipaURL) {
        self.statusLabel.text = [NSString stringWithFormat:@"Установка: %@...", ipaURL.lastPathComponent];
        self.statusLabel.textColor = [UIColor orangeColor];
        
        // Вызываем установку в фоновом потоке, чтобы не вешать интерфейс
        dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
            [self installIPA:ipaURL];
        });
    }
}

- (void)installIPA:(NSURL *)url {
    // Копируем файл во временную директорию, чтобы система могла к нему обратиться
    NSString *tempPath = [NSTemporaryDirectory() stringByAppendingPathComponent:url.lastPathComponent];
    NSFileManager *fm = [NSFileManager defaultManager];
    [fm removeItemAtPath:tempPath error:nil];
    [fm copyItemAtPath:url.path toPath:tempPath error:nil];
    
    // Вызываем функцию установки (её патчит AppSync)
    Class mobileInstallation = objc_getClass("MobileInstallation");
    if (mobileInstallation) {
        SEL installSel = NSSelectorFromString(@"installApplication:withOptions:");
        if ([mobileInstallation respondsToSelector:installSel]) {
            #pragma clang diagnostic push
            #pragma clang diagnostic ignored "-Warc-performSelector-leaks"
            NSDictionary *options = @{@"ApplicationType": @"User"};
            [mobileInstallation performSelector:installSel withObject:[NSURL fileURLWithPath:tempPath] withObject:options];
            #pragma clang diagnostic pop
            
            dispatch_async(dispatch_get_main_queue(), ^{
                self.statusLabel.text = @"Команда установки отправлена!";
                self.statusLabel.textColor = [UIColor greenColor];
            });
        } else {
            dispatch_async(dispatch_get_main_queue(), ^{
                self.statusLabel.text = @"Ошибка: AppSync не установлен.";
                self.statusLabel.textColor = [UIColor redColor];
            });
        }
    }
}

@end
