import Foundation
import LiveCommunicationKit
import AVFAudio

@available(iOS 17.4, *)
@objc public class WJLConversationManager: NSObject, ConversationManagerDelegate {
   
    // 将 shared 实例暴露给 OC
    @MainActor @objc public static let sharedInstance = WJLConversationManager()
     
    
    // 保持对 ConversationManager 的引用
    private var conversationManager: ConversationManager
    
    private override init() {
        // 在初始化时创建 ConversationManager
        let configuration = ConversationManager.Configuration(
            ringtoneName: nil,
            iconTemplateImageData: nil,
            maximumConversationGroups: 1,
            maximumConversationsPerConversationGroup: 1,
            includesConversationInRecents: false,
            supportsVideo: false,
            supportedHandleTypes: [.emailAddress, .generic, .phoneNumber]
        )
        
        self.conversationManager = ConversationManager(configuration: configuration)
        super.init()
        self.conversationManager.delegate = self
    }

    @objc func reportNewIncomingCon() async {
//        print("开始调用report")
        
        // Initialize and configure the update
        let localMember = Handle(type: .emailAddress, value: "user@example.com", displayName: "User")
        let members: Set<Handle> = [localMember]
        let activeRemoteMembers: Set<Handle> = [Handle(type: .phoneNumber, value: "1234567890", displayName: "Remote User")]
        let capabilities: Conversation.Capabilities = [.pausing, .merging]
        
        let update = Conversation.Update(
            localMember: localMember,
            members: members,
            activeRemoteMembers: activeRemoteMembers,
            capabilities: capabilities
        )
        
        do {
            try await conversationManager.reportNewIncomingConversation(uuid: UUID(), update: update)
//            print("New incoming conversation reported successfully.")
        } catch {
//            print("Failed to report new incoming conversation: \(error)")
        }
    }
    
    // MARK: - ConversationManagerDelegate
    
    public func conversationManager(_ manager: ConversationManager, conversationChanged conversation: Conversation) {
        print("conversation:\(conversation)")
    }
    
    public func conversationManagerDidBegin(_ manager: ConversationManager) {
        print("conversationManagerDidBegin:\(manager)")
    }
    
    public func conversationManagerDidReset(_ manager: ConversationManager) {
        print("conversationManagerDidReset:\(manager)")
    }
    
    public func conversationManager(_ manager: ConversationManager, perform action: ConversationAction) {
        print("conversationManager action:\(action)")
        
        // 判断用户操作类型
        switch action {
        case let joinAction as JoinConversationAction:
            // 用户点击了接听
            print("用户接听了电话")
            joinAction.fulfill(dateConnected: Date())
            
        case let endAction as EndConversationAction:
            // 用户点击了挂断
            print("用户挂断了电话")
            endAction.fulfill(dateEnded: Date())
            
        case let startAction as StartConversationAction:
            // 发起通话
            print("发起通话")
            startAction.fulfill(dateStarted: Date())
            
        default:
            print("未知的操作类型")
        }
    }
   
    public func conversationManager(_ manager: ConversationManager, timedOutPerforming action: ConversationAction) {
        print("timedOutPerforming action:\(action)")
    }
    
    public func conversationManager(_ manager: ConversationManager, didActivate audioSession: AVAudioSession) {
        print("didActivate audioSession:\(audioSession)")
    }
    
    public func conversationManager(_ manager: ConversationManager, didDeactivate audioSession: AVAudioSession) {
        print("didDeactivate audioSession:\(audioSession)")
    }
}
