#import "TurboLibrary.h"
#import "TurboLibrary-Swift.h"

@implementation TurboLibrary {
    TurboLibraryImpl *moduleImpl;
}

- (instancetype) init {
    self = [super init];
    if(self) {
        moduleImpl = [TurboLibraryImpl new];
    }
    return self;
}

- (NSNumber *)multiply:(double)a b:(double)b {
    NSNumber *result = @(a * b);

    return result;
}

- (nonnull NSString *)getPermissionStatus {
    return [moduleImpl getPermissionStatus];
}


- (void)pickImage:(nonnull RCTResponseSenderBlock)onSuccess onError:(nonnull RCTResponseSenderBlock)onError {
    [moduleImpl pickImageOnSuccess:^(NSString * _Nonnull result) {
        onSuccess(@[result]);
    } onError:^(NSString * _Nonnull error) {
        onError(@[error]);
    }];
    onSuccess(@[@""]);
}


- (void)requestPermission:(nonnull RCTPromiseResolveBlock)resolve reject:(nonnull RCTPromiseRejectBlock)reject {
    [moduleImpl requestPermissionOnStatusChange:^(NSString * _Nonnull status) {
        resolve(status);
    }];
    resolve(@"");
}


- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
    return std::make_shared<facebook::react::NativeTurboLibrarySpecJSI>(params);
}

+ (NSString *)moduleName
{
  return @"TurboLibrary";
}

@end
