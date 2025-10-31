//
//  AppDelegate.m
//  TestDemo
//
//  Created by lx on 2025/2/19.
//

#import "AppDelegate.h"

#import "TestDemo-Swift.h"

#import <PushKit/PushKit.h>
#import <UserNotifications/UserNotifications.h>
@interface AppDelegate ()<PKPushRegistryDelegate>

@property (nonatomic, strong) PKPushRegistry *pushRegistry;
@property (nonatomic, strong) WJLConversationManager *manager ;

@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.manager = [WJLConversationManager sharedInstance];
    [self initWithSever];
    
    return YES;
}

- (void)applicationWillEnterForeground:(UIApplication *)application {
   
}
- (void)applicationDidEnterBackground:(UIApplication *)application {
    
}
#pragma mark - UISceneSession lifecycle


- (UISceneConfiguration *)application:(UIApplication *)application configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession options:(UISceneConnectionOptions *)options {
    // Called when a new scene session is being created.
    // Use this method to select a configuration to create the new scene with.
    return [[UISceneConfiguration alloc] initWithName:@"Default Configuration" sessionRole:connectingSceneSession.role];
}


- (void)application:(UIApplication *)application didDiscardSceneSessions:(NSSet<UISceneSession *> *)sceneSessions {
    // Called when the user discards a scene session.
    // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
    // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
}

- (void)initWithSever {
    NSLog(@"开始初始化 VoIP 服务");  // 添加日志
    
    // 确保在主线程初始化
    dispatch_async(dispatch_get_main_queue(), ^{
        self.pushRegistry = [[PKPushRegistry alloc] initWithQueue:dispatch_get_main_queue()];
        if (!self.pushRegistry) {
            NSLog(@"PKPushRegistry 初始化失败");
            return;
        }
        
        self.pushRegistry.delegate = self;
        self.pushRegistry.desiredPushTypes = [NSSet setWithObject:PKPushTypeVoIP];
        
        UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
        [center requestAuthorizationWithOptions:(UNAuthorizationOptionBadge |
                                               UNAuthorizationOptionSound |
                                               UNAuthorizationOptionAlert)
                            completionHandler:^(BOOL granted, NSError * _Nullable error) {
            if (!error) {
                NSLog(@"通知权限请求成功");
            } else {
                NSLog(@"通知权限请求失败：%@", error);
            }
        }];
        
        [center getNotificationSettingsWithCompletionHandler:^(UNNotificationSettings * _Nonnull settings) {
            NSLog(@"通知设置：%@", settings);
        }];
    });
}
// 辅助方法：将 token data 转换为字符串
- (NSString *)tokenStringFromData:(NSData *)tokenData {
    if (!tokenData) {
        return @"";
    }
    
    const unsigned char *bytes = tokenData.bytes;
    NSMutableString *token = [NSMutableString string];
    for (NSUInteger i = 0; i < tokenData.length; i++) {
        [token appendFormat:@"%02x", bytes[i]];
    }
    return [token copy];
}

#pragma mark - PKPushRegistryDelegate

- (void)pushRegistry:(PKPushRegistry *)registry didUpdatePushCredentials:(PKPushCredentials *)credentials forType:(PKPushType)type {
    if (![type isEqualToString:PKPushTypeVoIP]) {
        return;
    }
    
    NSString *token = [self tokenStringFromData:credentials.token];
    NSLog(@"收到 VoIP token：%@", token);
    
}

- (void)pushRegistry:(PKPushRegistry *)registry didReceiveIncomingPushWithPayload:(PKPushPayload *)payload forType:(PKPushType)type withCompletionHandler:(void (^)(void))completion {
    NSLog(@"收到 VoIP 推送：%@", payload.dictionaryPayload);
    
    if (@available(iOS 17.4, *)) {
        [self.manager reportNewIncomingConWithCompletionHandler:^{
            NSLog(@"收到 reportNewIncomingConWithCompletionHandler 回调");
            completion();
        }];
    } else {
        NSLog(@"iOS version not supported");
        completion();
    }
}

@end
