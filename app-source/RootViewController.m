#import "RootViewController.h"
#import <MobileCoreServices/MobileCoreServices.h>

@implementation RootViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"DropIPA";
    
    // Заменяем systemBackgroundColor на белый цвет (работает везде)
    self.view.backgroundColor = [UIColor whiteColor];

    // Заголовок на экране
    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 100, self.view.bounds.size.width - 40, 40)];
    titleLabel.text = @"DropIPA Installer";
    titleLabel.font = [UIFont boldSystemFontOfSize:24];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:titleLabel];

    // Кнопка выбора файла
    UIButton *installButton = [UIButton buttonWithType:UIButtonTypeSystem];
    installButton.frame = CGRectMake(50, 180, self.view.bounds.size.width - 100, 50);
    [installButton setTitle:@"Выбрать IPA файл" forState:UIControlStateNormal];
    installButton.titleLabel.font = [UIFont systemFontOfSize:20];
    
    // Заменяем systemBlueColor на стандартный синий
    installButton.backgroundColor = [UIColor colorWithRed:0.0 green:0.47 blue:1.0 alpha:1.0];
    
    [installButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    installButton.layer.cornerRadius = 10;
    [installButton addTarget:self action:@selector(selectIPA) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:installButton];

    // Статус-бар (текст внизу)
    self.statusLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 260, self.view.bounds.size.width - 40, 60)];
    self.statusLabel.text = @"Ожидание файла...";
    self.statusLabel.textAlignment = NSTextAlignmentCenter;
    self.statusLabel.numberOfLines = 0;
    [self.view addSubview:self.statusLabel];
}

- (void)selectIPA {
    // Используем старый метод выбора документов, который работает на iOS 12
    UIDocumentPickerViewController *picker = [[UIDocumentPickerViewController alloc] initWithDocumentTypes:@[@"com.apple.ipa", @"public.data"] inMode:UIDocumentPickerModeImport];
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls {
    NSURL *ipaURL = urls.firstObject;
    if (ipaURL) {
        self.statusLabel.text = [NSString stringWithFormat:@"Выбран файл: %@", ipaURL.lastPathComponent];
        // Заменяем systemGreenColor
        self.statusLabel.textColor = [UIColor colorWithRed:0.0 green:0.6 blue:0.0 alpha:1.0];
        
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Файл выбран" message:@"Теперь сюда нужно добавить код установки." preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
    }
}

- (void)documentPickerWasCancelled:(UIDocumentPickerViewController *)controller {
    self.statusLabel.text = @"Выбор файла отменен.";
}

@end
