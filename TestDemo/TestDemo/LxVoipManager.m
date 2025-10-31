//
//  LxVoipManager.m
//  LxMessageListUI
//
//  Created by zouguangkun on 2020/4/24.
//  Copyright © 2020 Newjourney Inc. All rights reserved.
//

#import "LxVoipManager.h"
#import <PushKit/PushKit.h>
#import <UserNotifications/UserNotifications.h>
#import "TestDemo-Swift.h"


API_AVAILABLE(ios(17.4))
@interface LxVoipManager () <PKPushRegistryDelegate>
@property (nonatomic, strong) PKPushRegistry *pushRegistry;
@property (nonatomic, strong) WJLConversationManager *manager ;
@end

@implementation LxVoipManager

static LxVoipManager *instance = nil;

+ (instancetype)sharedInstance {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[super allocWithZone:NULL] init];
        if (@available(iOS 17.4, *)) {
            instance.manager = [WJLConversationManager sharedInstance];
        } else {
            // Fallback on earlier versions
        }
    });
    return instance;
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

@end
