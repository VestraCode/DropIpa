#import "RootViewController.h"
#import <MobileCoreServices/MobileCoreServices.h>

@implementation RootViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"DropIPA";
    self.view.backgroundColor = [UIColor systemBackgroundColor];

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
    installButton.backgroundColor = [UIColor systemBlueColor];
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
    UIDocumentPickerViewController *picker;
    if (@available(iOS 14.0, *)) {
        picker = [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:@[UTTypeItem] asCopy:YES];
    } else {
        // Для iOS 12
        picker = [[UIDocumentPickerViewController alloc] initWithDocumentTypes:@[@"com.apple.ipa", @"public.data"] inMode:UIDocumentPickerModeImport];
    }
    picker.delegate = self;
    [self presentViewController:picker animated:YES completion:nil];
}

- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls {
    NSURL *ipaURL = urls.firstObject;
    if (ipaURL) {
        self.statusLabel.text = [NSString stringWithFormat:@"Выбран файл: %@", ipaURL.lastPathComponent];
        self.statusLabel.textColor = [UIColor systemGreenColor];
        
        // Здесь в будущем мы добавим реальный вызов установки
        // Пока что просто показываем, что файл выбран
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Файл выбран" message:@"Теперь сюда нужно добавить код установки." preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]];
        [self presentViewController:alert animated:YES completion:nil];
    }
}

- (void)documentPickerWasCancelled:(UIDocumentPickerViewController *)controller {
    self.statusLabel.text = @"Выбор файла отменен.";
}

@end
