//
//  LxVoipManager.h
//  LxMessageListUI
//
//  Created by zouguangkun on 2020/4/24.
//  Copyright © 2020 Newjourney Inc. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface LxVoipManager : NSObject

+ (instancetype)sharedInstance;

- (void)initWithSever;

@end

NS_ASSUME_NONNULL_END
