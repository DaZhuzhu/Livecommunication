//import AVFoundation
//import Foundation
//import _Concurrency
//import _StringProcessing
//import _SwiftConcurrencyShims
//
///**
// A VoIP conversation.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class Conversation : Sendable {
//
//    /// The unique identifier for this conversation.
//    final public var uuid: UUID
//
//    /// The current state of the conversation.
//    final public var state: Conversation.State { get }
//
//    /// The handle used to identify the local member to remote members. Only available to the `ConversationProvider` that provided the conversation.
//    final public var localMember: Handle? { get }
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension Conversation : CustomDebugStringConvertible {
//
//    /// A textual representation of this instance, suitable for debugging.
//    ///
//    /// Calling this property directly is discouraged. Instead, convert an
//    /// instance of any type to a string by using the `String(reflecting:)`
//    /// initializer. This initializer works with any type, and uses the custom
//    /// `debugDescription` property for types that conform to
//    /// `CustomDebugStringConvertible`:
//    ///
//    ///     struct Point: CustomDebugStringConvertible {
//    ///         let x: Int, y: Int
//    ///
//    ///         var debugDescription: String {
//    ///             return "(\(x), \(y))"
//    ///         }
//    ///     }
//    ///
//    ///     let p = Point(x: 21, y: 30)
//    ///     let s = String(reflecting: p)
//    ///     print(s)
//    ///     // Prints "(21, 30)"
//    ///
//    /// The conversion of `p` to a string in the assignment to `s` uses the
//    /// `Point` type's `debugDescription` property.
//    final public var debugDescription: String { get }
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//extension Conversation : Observable {
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension Conversation {
//
//    /**
//     Represents the state of a `Conversation` at a given moment in time.
//     */
//    public enum State : Int, Sendable, Codable, Hashable {
//
//        /// The conversation has been registered with the system, but is not yet active.
//        case idle
//
//        /// The conversation is being prepared, e.g. audio and video streams are being established.
//        case joining
//
//        /// Audio/video streams are active and the user is able to engage with remote participants.
//        case joined
//
//        /// Audio and video streams have been paused, but may be resumed.
//        case paused
//
//        /// The conversation is being torn down.
//        case leaving
//
//        /// The conversation is no longer active and any audio/video sessions have ended.
//        case left
//
//        /// Creates a new instance with the specified raw value.
//        ///
//        /// If there is no value of the type that corresponds with the specified raw
//        /// value, this initializer returns `nil`. For example:
//        ///
//        ///     enum PaperSize: String {
//        ///         case A4, A5, Letter, Legal
//        ///     }
//        ///
//        ///     print(PaperSize(rawValue: "Legal"))
//        ///     // Prints "Optional("PaperSize.Legal")"
//        ///
//        ///     print(PaperSize(rawValue: "Tabloid"))
//        ///     // Prints "nil"
//        ///
//        /// - Parameter rawValue: The raw value to use for the new instance.
//        public init?(rawValue: Int)
//
//        /// The raw type that can be used to represent all values of the conforming
//        /// type.
//        ///
//        /// Every distinct value of the conforming type has a corresponding unique
//        /// value of the `RawValue` type, but there may be values of the `RawValue`
//        /// type that don't have a corresponding value of the conforming type.
//        @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//        @available(tvOS, unavailable)
//        public typealias RawValue = Int
//
//        /// The corresponding value of the raw type.
//        ///
//        /// A new instance initialized with `rawValue` will be equivalent to this
//        /// instance. For example:
//        ///
//        ///     enum PaperSize: String {
//        ///         case A4, A5, Letter, Legal
//        ///     }
//        ///
//        ///     let selectedSize = PaperSize.Letter
//        ///     print(selectedSize.rawValue)
//        ///     // Prints "Letter"
//        ///
//        ///     print(selectedSize == PaperSize(rawValue: selectedSize.rawValue)!)
//        ///     // Prints "true"
//        public var rawValue: Int { get }
//    }
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension Conversation {
//
//    /**
//     Specifies the type of event that has happened.
//     */
//    public enum Event : Sendable, Codable, Hashable {
//
//        /// Updates a `Conversation` with the given `Update`.
//        case conversationUpdated(Conversation.Update)
//
//        /// Informs that system that `Conversation` has started connecting at the given `Date`.
//        case conversationStartedConnecting(Date)
//
//        /// Informs that system that `Conversation` successfully connected at the given `Date`.
//        case conversationConnected(Date)
//
//        /// Informs that system that `Conversation` ended at the given `Date`, with the given `EndedReason`.
//        case conversationEnded(Date, Conversation.EndedReason)
//
//        /// Hashes the essential components of this value by feeding them into the
//        /// given hasher.
//        ///
//        /// Implement this method to conform to the `Hashable` protocol. The
//        /// components used for hashing must be the same as the components compared
//        /// in your type's `==` operator implementation. Call `hasher.combine(_:)`
//        /// with each of these components.
//        ///
//        /// - Important: In your implementation of `hash(into:)`,
//        ///   don't call `finalize()` on the `hasher` instance provided,
//        ///   or replace it with a different instance.
//        ///   Doing so may become a compile-time error in the future.
//        ///
//        /// - Parameter hasher: The hasher to use when combining the components
//        ///   of this instance.
//        public func hash(into hasher: inout Hasher)
//
//        /// Returns a Boolean value indicating whether two values are equal.
//        ///
//        /// Equality is the inverse of inequality. For any values `a` and `b`,
//        /// `a == b` implies that `a != b` is `false`.
//        ///
//        /// - Parameters:
//        ///   - lhs: A value to compare.
//        ///   - rhs: Another value to compare.
//        public static func == (a: Conversation.Event, b: Conversation.Event) -> Bool
//
//        /// Encodes this value into the given encoder.
//        ///
//        /// If the value fails to encode anything, `encoder` will encode an empty
//        /// keyed container in its place.
//        ///
//        /// This function throws an error if any values are invalid for the given
//        /// encoder's format.
//        ///
//        /// - Parameter encoder: The encoder to write data to.
//        public func encode(to encoder: any Encoder) throws
//
//        /// The hash value.
//        ///
//        /// Hash values are not guaranteed to be equal across different executions of
//        /// your program. Do not save hash values to use during a future execution.
//        ///
//        /// - Important: `hashValue` is deprecated as a `Hashable` requirement. To
//        ///   conform to `Hashable`, implement the `hash(into:)` requirement instead.
//        ///   The compiler provides an implementation for `hashValue` for you.
//        public var hashValue: Int { get }
//
//        /// Creates a new instance by decoding from the given decoder.
//        ///
//        /// This initializer throws an error if reading from the decoder fails, or
//        /// if the data read is corrupted or otherwise invalid.
//        ///
//        /// - Parameter decoder: The decoder to read data from.
//        public init(from decoder: any Decoder) throws
//    }
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension Conversation {
//
//    /**
//     An encapsulation of new, changed, or deleted information about a conversation.
//     */
//    @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//    @available(tvOS, unavailable)
//    public struct Update : Sendable, Codable, Hashable {
//
//        /// The local member in the conversation.
//        public var localMember: Handle?
//
//        /// All members of the conversation, including inactive (but invited) remote members.
//        public var members: Set<Handle>?
//
//        /// All active remote members.
//        public var activeRemoteMembers: Set<Handle>?
//
//        /// Functionality that the conversation supports once the `Update` is applied.
//        public var capabilities: Conversation.Capabilities?
//
//        /// Creates a new `Update`. Note that `nil` value means "no change".
//        public init(localMember: Handle? = nil, members: Set<Handle>? = nil, activeRemoteMembers: Set<Handle>? = nil, capabilities: Conversation.Capabilities? = nil)
//
//        /// Hashes the essential components of this value by feeding them into the
//        /// given hasher.
//        ///
//        /// Implement this method to conform to the `Hashable` protocol. The
//        /// components used for hashing must be the same as the components compared
//        /// in your type's `==` operator implementation. Call `hasher.combine(_:)`
//        /// with each of these components.
//        ///
//        /// - Important: In your implementation of `hash(into:)`,
//        ///   don't call `finalize()` on the `hasher` instance provided,
//        ///   or replace it with a different instance.
//        ///   Doing so may become a compile-time error in the future.
//        ///
//        /// - Parameter hasher: The hasher to use when combining the components
//        ///   of this instance.
//        public func hash(into hasher: inout Hasher)
//
//        /// Returns a Boolean value indicating whether two values are equal.
//        ///
//        /// Equality is the inverse of inequality. For any values `a` and `b`,
//        /// `a == b` implies that `a != b` is `false`.
//        ///
//        /// - Parameters:
//        ///   - lhs: A value to compare.
//        ///   - rhs: Another value to compare.
//        public static func == (a: Conversation.Update, b: Conversation.Update) -> Bool
//
//        /// Encodes this value into the given encoder.
//        ///
//        /// If the value fails to encode anything, `encoder` will encode an empty
//        /// keyed container in its place.
//        ///
//        /// This function throws an error if any values are invalid for the given
//        /// encoder's format.
//        ///
//        /// - Parameter encoder: The encoder to write data to.
//        public func encode(to encoder: any Encoder) throws
//
//        /// The hash value.
//        ///
//        /// Hash values are not guaranteed to be equal across different executions of
//        /// your program. Do not save hash values to use during a future execution.
//        ///
//        /// - Important: `hashValue` is deprecated as a `Hashable` requirement. To
//        ///   conform to `Hashable`, implement the `hash(into:)` requirement instead.
//        ///   The compiler provides an implementation for `hashValue` for you.
//        public var hashValue: Int { get }
//
//        /// Creates a new instance by decoding from the given decoder.
//        ///
//        /// This initializer throws an error if reading from the decoder fails, or
//        /// if the data read is corrupted or otherwise invalid.
//        ///
//        /// - Parameter decoder: The decoder to read data from.
//        public init(from decoder: any Decoder) throws
//    }
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension Conversation {
//
//    /**
//     The reason that a `Conversation` ended.
//     */
//    @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//    @available(tvOS, unavailable)
//    public enum EndedReason : Int, Sendable, Codable, Hashable {
//
//        /// An error occurred while attempting to service the `Conversation`.
//        case failed
//
//        /// The remote party explicitly ended the `Conversation`.
//        case remoteEnded
//
//        /// The `Conversation` never started connecting and was never explicitly ended, such as when an outgoing or incoming `Conversation` times out.
//        case unanswered
//
//        /// Another device joined the `Conversation`.
//        case joinedElsewhere
//
//        /// Another device declined the `Conversation`.
//        case declinedElsewhere
//
//        /// Creates a new instance with the specified raw value.
//        ///
//        /// If there is no value of the type that corresponds with the specified raw
//        /// value, this initializer returns `nil`. For example:
//        ///
//        ///     enum PaperSize: String {
//        ///         case A4, A5, Letter, Legal
//        ///     }
//        ///
//        ///     print(PaperSize(rawValue: "Legal"))
//        ///     // Prints "Optional("PaperSize.Legal")"
//        ///
//        ///     print(PaperSize(rawValue: "Tabloid"))
//        ///     // Prints "nil"
//        ///
//        /// - Parameter rawValue: The raw value to use for the new instance.
//        public init?(rawValue: Int)
//
//        /// The raw type that can be used to represent all values of the conforming
//        /// type.
//        ///
//        /// Every distinct value of the conforming type has a corresponding unique
//        /// value of the `RawValue` type, but there may be values of the `RawValue`
//        /// type that don't have a corresponding value of the conforming type.
//        @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//        @available(tvOS, unavailable)
//        public typealias RawValue = Int
//
//        /// The corresponding value of the raw type.
//        ///
//        /// A new instance initialized with `rawValue` will be equivalent to this
//        /// instance. For example:
//        ///
//        ///     enum PaperSize: String {
//        ///         case A4, A5, Letter, Legal
//        ///     }
//        ///
//        ///     let selectedSize = PaperSize.Letter
//        ///     print(selectedSize.rawValue)
//        ///     // Prints "Letter"
//        ///
//        ///     print(selectedSize == PaperSize(rawValue: selectedSize.rawValue)!)
//        ///     // Prints "true"
//        public var rawValue: Int { get }
//    }
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension Conversation {
//
//    /**
//     Used to configure a `Conversation` as part of a `Conversation.Update`.
//     */
//    public struct Capabilities : OptionSet, Sendable, Codable, Hashable {
//
//        /// The conversation can be temporarily paused including stopping all microphone, camera, and speaker interaction.
//        public static let pausing: Conversation.Capabilities
//
//        /// The conversation can be merged with another conversation, creating a single conversation that is displayed to the user.
//        public static let merging: Conversation.Capabilities
//
//        /// Once merged, a conversation can be unmerged and reconfigured to act as a separate conversation.
//        public static let unmerging: Conversation.Capabilities
//
//        /// The conversation includes video streams to be displayed to or sent from the user.
//        public static let video: Conversation.Capabilities
//
//        /// The conversation supports playing tone sequences.
//        public static let playingTones: Conversation.Capabilities
//
//        /// The corresponding value of the raw type.
//        ///
//        /// A new instance initialized with `rawValue` will be equivalent to this
//        /// instance. For example:
//        ///
//        ///     enum PaperSize: String {
//        ///         case A4, A5, Letter, Legal
//        ///     }
//        ///
//        ///     let selectedSize = PaperSize.Letter
//        ///     print(selectedSize.rawValue)
//        ///     // Prints "Letter"
//        ///
//        ///     print(selectedSize == PaperSize(rawValue: selectedSize.rawValue)!)
//        ///     // Prints "true"
//        public var rawValue: Int
//
//        /// Creates a new option set from the given raw value.
//        ///
//        /// This initializer always succeeds, even if the value passed as `rawValue`
//        /// exceeds the static properties declared as part of the option set. This
//        /// example creates an instance of `ShippingOptions` with a raw value beyond
//        /// the highest element, with a bit mask that effectively contains all the
//        /// declared static members.
//        ///
//        ///     let extraOptions = ShippingOptions(rawValue: 255)
//        ///     print(extraOptions.isStrictSuperset(of: .all))
//        ///     // Prints "true"
//        ///
//        /// - Parameter rawValue: The raw value of the option set to create. Each bit
//        ///   of `rawValue` potentially represents an element of the option set,
//        ///   though raw values may include bits that are not defined as distinct
//        ///   values of the `OptionSet` type.
//        public init(rawValue: Int)
//
//        /// The type of the elements of an array literal.
//        @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//        @available(tvOS, unavailable)
//        public typealias ArrayLiteralElement = Conversation.Capabilities
//
//        /// The element type of the option set.
//        ///
//        /// To inherit all the default implementations from the `OptionSet` protocol,
//        /// the `Element` type must be `Self`, the default.
//        @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//        @available(tvOS, unavailable)
//        public typealias Element = Conversation.Capabilities
//
//        /// The raw type that can be used to represent all values of the conforming
//        /// type.
//        ///
//        /// Every distinct value of the conforming type has a corresponding unique
//        /// value of the `RawValue` type, but there may be values of the `RawValue`
//        /// type that don't have a corresponding value of the conforming type.
//        @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//        @available(tvOS, unavailable)
//        public typealias RawValue = Int
//    }
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension Conversation.State : RawRepresentable {
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension Conversation.EndedReason : RawRepresentable {
//}
//
///**
// A programmatic interface for objects that represent a VoIP action associated with a `Conversation`.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//open class ConversationAction {
//
//    /// The unique identifier for the action.
//    final public var uuid: UUID { get }
//
//    /// The unique identifier for the `Conversation` associated with the action.
//    final public var conversationUUID: UUID { get }
//
//    /// The action's current state.
//    final public var state: ConversationAction.State { get }
//
//    /// The `Date` after which the action cannot be completed.
//    final public var timeoutDate: Date { get }
//
//    /// Initializes a new conversation action.
//    /// - parameter conversationID: The unique identifier for the `Conversation` to be associated with this new action.
//    /// - parameter timeoutDate: The `Date` after which the action cannot be completed.
//    public convenience init(conversationUUID: UUID, timeoutDate: Date = Date(timeIntervalSinceNow: 30))
//
//    /// Reports the successful execution of the action.
//    final public func fulfill()
//
//    /// Reports the failed execution of the action.
//    final public func fail()
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension ConversationAction {
//
//    /**
//     Represents the current state of a `ConversationAction`.
//     */
//    public enum State : Sendable, Codable, Hashable {
//
//        /// The action has been created, but has not started executing.
//        case idle
//
//        /// The action is currently being executed.
//        case running
//
//        /// The action completed successfully.
//        case complete
//
//        /// The action failed to complete successfully.
//        case failed(reason: String)
//
//        /// Hashes the essential components of this value by feeding them into the
//        /// given hasher.
//        ///
//        /// Implement this method to conform to the `Hashable` protocol. The
//        /// components used for hashing must be the same as the components compared
//        /// in your type's `==` operator implementation. Call `hasher.combine(_:)`
//        /// with each of these components.
//        ///
//        /// - Important: In your implementation of `hash(into:)`,
//        ///   don't call `finalize()` on the `hasher` instance provided,
//        ///   or replace it with a different instance.
//        ///   Doing so may become a compile-time error in the future.
//        ///
//        /// - Parameter hasher: The hasher to use when combining the components
//        ///   of this instance.
//        public func hash(into hasher: inout Hasher)
//
//        /// Returns a Boolean value indicating whether two values are equal.
//        ///
//        /// Equality is the inverse of inequality. For any values `a` and `b`,
//        /// `a == b` implies that `a != b` is `false`.
//        ///
//        /// - Parameters:
//        ///   - lhs: A value to compare.
//        ///   - rhs: Another value to compare.
//        public static func == (a: ConversationAction.State, b: ConversationAction.State) -> Bool
//
//        /// Encodes this value into the given encoder.
//        ///
//        /// If the value fails to encode anything, `encoder` will encode an empty
//        /// keyed container in its place.
//        ///
//        /// This function throws an error if any values are invalid for the given
//        /// encoder's format.
//        ///
//        /// - Parameter encoder: The encoder to write data to.
//        public func encode(to encoder: any Encoder) throws
//
//        /// The hash value.
//        ///
//        /// Hash values are not guaranteed to be equal across different executions of
//        /// your program. Do not save hash values to use during a future execution.
//        ///
//        /// - Important: `hashValue` is deprecated as a `Hashable` requirement. To
//        ///   conform to `Hashable`, implement the `hash(into:)` requirement instead.
//        ///   The compiler provides an implementation for `hashValue` for you.
//        public var hashValue: Int { get }
//
//        /// Creates a new instance by decoding from the given decoder.
//        ///
//        /// This initializer throws an error if reading from the decoder fails, or
//        /// if the data read is corrupted or otherwise invalid.
//        ///
//        /// - Parameter decoder: The decoder to read data from.
//        public init(from decoder: any Decoder) throws
//    }
//}
//
///**
// A programmatic interface for interacting with and observing conversations.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class ConversationManager {
//
//    final public var conversations: [Conversation] { get }
//
//    weak final public var delegate: (any ConversationManagerDelegate)?
//
//    /// The configuration of the manager.
//    final public let configuration: ConversationManager.Configuration
//
//    /// `ConversationAction`s that have not yet been fulfilled.
//    final public var pendingActions: [ConversationAction] { get }
//
//    /**
//     Creates a new `ConversationManager` with the given `ConversationManager.Configuration`.
//     - parameter configuration: A collection of options used to configure the `ConversationManager`.
//     */
//    public convenience init(configuration: ConversationManager.Configuration)
//
//    /// Instructs the `ConversationManager` to asynchronously perform the given actions.
//    /// - parameter actions: An array of `ConversationAction` to perform.
//    final public func perform(_ actions: [ConversationAction]) async throws
//
//    /**
//     Informs the system that there's a new incoming Conversation, and the device should begin to ring and present
//     the incoming Conversation UI.
//     - parameter uuid: The `UUID` used to identify the created Conversation.
//     - parameter update: Optional fields used to configure the Conversation to an initial state.
//     */
//    final public func reportNewIncomingConversation(uuid: UUID, update: Conversation.Update) async throws
//
//    /**
//     Informs the system that some event has occurred and to update the given `Conversation` as needed.
//     - parameter event: The `Event` to be processed by the system.
//     - parameter conversation: The `Conversation` to which the `Event` applies.
//     */
//    final public func reportConversationEvent(_ event: Conversation.Event, for conversation: Conversation)
//
//    /**
//     Reports a new incoming call after your notification service extension decrypts a VoIP call request.
//     - parameter payload: A dictionary containing additional data about the incoming call. All keys and values in the dictionary must implement the `NSSecureCoding` protocol.
//     - throws: When the system disallows a `Conversation`, an error is thrown that contains information about why it disallowed the `Conversation`.
//     */
//    final public class func reportNewIncomingVoIPPushPayload(_ payload: [AnyHashable : Any]) async throws
//
//    /**
//     Invalidates the manager, ends all `Conversation`s, and fails all pending `ConversationAction`s.
//     */
//    final public func invalidate()
//
//    /**
//     Returns all pending `ConversationAction`s of the specified class for the specified call identifier that are incomplete.
//     - parameter conversationActionClass: The desired `ConversationAction` subclass of actions to return.
//     - parameter conversation: The desired `Conversation` for returned actions.
//     - returns: An array of call actions of the specified class for the specified `Conversation`.
//     */
//    final public func pendingConversationActions(of conversationActionClass: ConversationAction.Type, for conversation: Conversation) -> [ConversationAction]
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension ConversationManager {
//
//    /**
//     An encapsulation of the configuration of a `ConversationManager`.
//     */
//    @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//    @available(tvOS, unavailable)
//    public struct Configuration {
//
//        /// The name of the sound resource in the app bundle to be used for the provider ringtone.
//        public var ringtoneName: String?
//
//        /// PNG data for the icon image to be displayed for the provider.
//        public var iconTemplateImageData: Data?
//
//        /// The maximum number of `Conversation`s groups.
//        public var maximumConversationGroups: Int
//
//        /// The maximum number of `Conversation`s per `Conversation` group.
//        public var maximumConversationsPerConversationGroup: Int
//
//        /// A Boolean value that indicates whether the provider includes a call in the system’s Recents list after the call ends.
//        public var includesConversationInRecents: Bool
//
//        /// A Boolean value that indicates whether the provider supports video in addition to audio.
//        public var supportsVideo: Bool
//
//        /// The supported handle types.
//        public var supportedHandleTypes: Set<Handle.Kind>
//
//        /// Creates a new `Configuration`.
//        /// - parameter ringtoneName: The name of the sound resource in the app bundle to be used for the provider ringtone.
//        /// - parameter iconTemplateImageData: PNG data for the icon image to be displayed for the provider.
//        /// - parameter maximumConversationGroups: The maximum number of `Conversation`s groups.
//        /// - parameter maximumConversationsPerConversationGroup: The maximum number of `Conversation`s per `Conversation` group.
//        /// - parameter includesConversationInRecents: A Boolean value that indicates whether the provider includes a call in the system’s Recents list after the call ends.
//        /// - parameter supportsVideo: A Boolean value that indicates whether the provider supports video in addition to audio.
//        /// - parameter supportedHandleTypes: The supported handle types.
//        public init(ringtoneName: String?, iconTemplateImageData: Data?, maximumConversationGroups: Int, maximumConversationsPerConversationGroup: Int, includesConversationInRecents: Bool, supportsVideo: Bool, supportedHandleTypes: Set<Handle.Kind>)
//    }
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//extension ConversationManager : Observable {
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//public protocol ConversationManagerDelegate : AnyObject {
//
//    /**
//     Invoked when a `Conversation` is changed.
//     - parameter manager: The `ConversationManager` that issued the change.
//     - parameter conversation: The `Conversation` that changed.
//     */
//    func conversationManager(_ manager: ConversationManager, conversationChanged conversation: Conversation)
//
//    /**
//     Called when the provider begins.
//     - parameter manager: The `ConversationManager` that has begun.
//     */
//    func conversationManagerDidBegin(_ manager: ConversationManager)
//
//    /**
//     Called when the provider resets.
//     - parameter manager: The `ConversationManager` that has reset.
//     */
//    func conversationManagerDidReset(_ manager: ConversationManager)
//
//    /**
//     Called when the system requires that some `ConversationAction` is performed.
//     - parameter manager: The `ConversationManager` that has requested the `ConversationAction` to be performed.
//     - parameter action: The `ConversationAction` to be performed and fulfilled.
//     */
//    func conversationManager(_ manager: ConversationManager, perform action: ConversationAction)
//
//    /**
//     Called when a `ConversationAction` is not performed before it expires.
//     - parameter manager: The `ConversationManager` that has requested the `ConversationAction` to be performed.
//     - parameter action: The `ConversationAction` that timed out.
//     */
//    func conversationManager(_ manager: ConversationManager, timedOutPerforming action: ConversationAction)
//
//    /**
//     Called when the provider’s audio session is activated.
//     - parameter manager: The `ConversationManager` that has requested the `ConversationAction` to be performed.
//     - parameter audioSession: The audio session that was activated.
//     */
//    func conversationManager(_ manager: ConversationManager, didActivate audioSession: AVAudioSession)
//
//    /**
//     Called when the provider’s audio session is deactivated.
//     - parameter manager: The `ConversationManager` that has requested the `ConversationAction` to be performed.
//     - parameter audioSession: The audio session that was deactivated.
//     */
//    func conversationManager(_ manager: ConversationManager, didDeactivate audioSession: AVAudioSession)
//}
//
///**
// Removes the local member from the specified `Conversation` and stops all audio/video streams, but doesn't necessarily end the `Conversation` for remote members.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class EndConversationAction : ConversationAction {
//
//    /**
//     Creates a new `EndConversationAction`.
//     - parameter conversationUUID: The unique identfiier of the `Conversation` to which this action will be applied.
//     */
//    public init(conversationUUID: UUID)
//
//    /**
//     Indicates that the action has been successfully executed.
//     - parameter dateConnected: The   `Date` at which the `Conversation` was ended.
//     */
//    final public func fulfill(dateEnded: Date)
//}
//
///**
// Uniquely identifies a member in a `Conversation`.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//public struct Handle : Sendable, Codable, Hashable {
//
//    /**
//     The type of the handle.
//     */
//    public enum Kind : Int, Sendable, Codable, Hashable {
//
//        /// An unspecified type of handle.
//        case generic
//
//        /// A phone number.
//        case phoneNumber
//
//        /// An email address.
//        case emailAddress
//
//        /// Creates a new instance with the specified raw value.
//        ///
//        /// If there is no value of the type that corresponds with the specified raw
//        /// value, this initializer returns `nil`. For example:
//        ///
//        ///     enum PaperSize: String {
//        ///         case A4, A5, Letter, Legal
//        ///     }
//        ///
//        ///     print(PaperSize(rawValue: "Legal"))
//        ///     // Prints "Optional("PaperSize.Legal")"
//        ///
//        ///     print(PaperSize(rawValue: "Tabloid"))
//        ///     // Prints "nil"
//        ///
//        /// - Parameter rawValue: The raw value to use for the new instance.
//        public init?(rawValue: Int)
//
//        /// The raw type that can be used to represent all values of the conforming
//        /// type.
//        ///
//        /// Every distinct value of the conforming type has a corresponding unique
//        /// value of the `RawValue` type, but there may be values of the `RawValue`
//        /// type that don't have a corresponding value of the conforming type.
//        @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//        @available(tvOS, unavailable)
//        public typealias RawValue = Int
//
//        /// The corresponding value of the raw type.
//        ///
//        /// A new instance initialized with `rawValue` will be equivalent to this
//        /// instance. For example:
//        ///
//        ///     enum PaperSize: String {
//        ///         case A4, A5, Letter, Legal
//        ///     }
//        ///
//        ///     let selectedSize = PaperSize.Letter
//        ///     print(selectedSize.rawValue)
//        ///     // Prints "Letter"
//        ///
//        ///     print(selectedSize == PaperSize(rawValue: selectedSize.rawValue)!)
//        ///     // Prints "true"
//        public var rawValue: Int { get }
//    }
//
//    /// The type of handle (e.g. a phone number or email address)
//    public var type: Handle.Kind
//
//    /// The raw value of the handle.
//    public var value: String
//
//    /// The value that should be displayed to the user at the UI layer.
//    public var displayName: String
//
//    /// Creates a new `Handle`.
//    /// - parameter type: The type of handle (e.g. a phone number or email address)
//    /// - parameter value: The raw value of the handle.
//    /// - parameter displayName: The value that should be displayed to the user at the UI layer. If the given `displayName` is `nil` then the `value` is used instead.
//    public init(type: Handle.Kind, value: String, displayName: String? = nil)
//
//    /// Hashes the essential components of this value by feeding them into the
//    /// given hasher.
//    ///
//    /// Implement this method to conform to the `Hashable` protocol. The
//    /// components used for hashing must be the same as the components compared
//    /// in your type's `==` operator implementation. Call `hasher.combine(_:)`
//    /// with each of these components.
//    ///
//    /// - Important: In your implementation of `hash(into:)`,
//    ///   don't call `finalize()` on the `hasher` instance provided,
//    ///   or replace it with a different instance.
//    ///   Doing so may become a compile-time error in the future.
//    ///
//    /// - Parameter hasher: The hasher to use when combining the components
//    ///   of this instance.
//    public func hash(into hasher: inout Hasher)
//
//    /// Returns a Boolean value indicating whether two values are equal.
//    ///
//    /// Equality is the inverse of inequality. For any values `a` and `b`,
//    /// `a == b` implies that `a != b` is `false`.
//    ///
//    /// - Parameters:
//    ///   - lhs: A value to compare.
//    ///   - rhs: Another value to compare.
//    public static func == (a: Handle, b: Handle) -> Bool
//
//    /// Encodes this value into the given encoder.
//    ///
//    /// If the value fails to encode anything, `encoder` will encode an empty
//    /// keyed container in its place.
//    ///
//    /// This function throws an error if any values are invalid for the given
//    /// encoder's format.
//    ///
//    /// - Parameter encoder: The encoder to write data to.
//    public func encode(to encoder: any Encoder) throws
//
//    /// The hash value.
//    ///
//    /// Hash values are not guaranteed to be equal across different executions of
//    /// your program. Do not save hash values to use during a future execution.
//    ///
//    /// - Important: `hashValue` is deprecated as a `Hashable` requirement. To
//    ///   conform to `Hashable`, implement the `hash(into:)` requirement instead.
//    ///   The compiler provides an implementation for `hashValue` for you.
//    public var hashValue: Int { get }
//
//    /// Creates a new instance by decoding from the given decoder.
//    ///
//    /// This initializer throws an error if reading from the decoder fails, or
//    /// if the data read is corrupted or otherwise invalid.
//    ///
//    /// - Parameter decoder: The decoder to read data from.
//    public init(from decoder: any Decoder) throws
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension Handle.Kind : RawRepresentable {
//}
//
///**
// Joins an incoming `Conversation` that may be currently ringing on the user's device.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class JoinConversationAction : ConversationAction {
//
//    /**
//     Creates a new `JoinConversationAction`.
//     - parameter conversationUUID: The unique identfiier of the `Conversation` to which this action will be applied.
//     */
//    public init(conversationUUID: UUID)
//
//    /**
//     Indicates that the action has been successfully executed.
//     - parameter dateConnected: The   `Date` at which the `Conversation` was joined.
//     */
//    final public func fulfill(dateConnected: Date)
//}
//
///**
// This action is used to merge 2 separate `Conversation`s into 1.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class MergeConversationAction : ConversationAction {
//
//    /**
//     The unique identifier of the second `Conversation` that will be merged.
//     */
//    final public let conversationUUIDToMergeWith: UUID
//
//    /**
//     Created a new `MergeConversationAction`.
//     - parameter conversationUUID: The unique identifier of the `Conversation` to which this action will apply.
//     - parameter conversationUUIDToMergeWith: The unique identifier of the second `Conversation` that will be merged.
//     */
//    public init(conversationUUID: UUID, conversationUUIDToMergeWith: UUID)
//}
//
///**
// Mutes or unmutes `Conversation`. Muting a `Conversation` means that the local member will not be heard by any remote members.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class MuteConversationAction : ConversationAction {
//
//    /**
//     Specifies if the `Conversation` should be muted or unmuted upon execution of this action.
//     */
//    final public let isMuted: Bool
//
//    /**
//     Creates a new `MuteConversationAction`.
//     - parameter conversationUUID: The unique identfiier of the `Conversation` to which this action will be applied.
//     - parameter isMuted: Specifies if the `Conversation` should be muted or unmuted upon execution of this action.
//     */
//    public init(conversationUUID: UUID, isMuted: Bool)
//}
//
///**
// Pauses or unpauses a `Conversation`. Pausing a `Conversation` will stop all audio/video streams that apply to that `Conversation`.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class PauseConversationAction : ConversationAction {
//
//    /**
//     Specifies if the `Conversation` should be paused upon execution of this action.
//     */
//    final public let isPaused: Bool
//
//    /**
//     Creates a new `PauseConversationAction`.
//     - parameter conversationUUID: The unique identfiier of the `Conversation` to which this action will be applied.
//     - parameter isPaused: Specifies if the `Conversation` should be paused upon execution of this action.
//     */
//    public init(conversationUUID: UUID, isPaused: Bool)
//}
//
///**
// Plays a sequence of tones to indicate local or remote member keypad entry.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class PlayToneAction : ConversationAction {
//
//    /**
//     The types of tones that may be played.
//     */
//    public enum Tone : Int, @unchecked Sendable {
//
//        /// Indicates that the user tapped a digit on the in-call keypad.
//        case single
//
//        /// Indicates that the user included digits after a soft pause in their dial string. A soft pause is indicated by a comma (,) and waits a few seconds before dialing the additional digits.
//        case softPause
//
//        /// Indicates that the user included digits after a hard pause in their dial string. A hard pause is indicated by a semicolon (;) and waits for further user interaction before dialing the additional digits.
//        case hardPause
//
//        /// Creates a new instance with the specified raw value.
//        ///
//        /// If there is no value of the type that corresponds with the specified raw
//        /// value, this initializer returns `nil`. For example:
//        ///
//        ///     enum PaperSize: String {
//        ///         case A4, A5, Letter, Legal
//        ///     }
//        ///
//        ///     print(PaperSize(rawValue: "Legal"))
//        ///     // Prints "Optional("PaperSize.Legal")"
//        ///
//        ///     print(PaperSize(rawValue: "Tabloid"))
//        ///     // Prints "nil"
//        ///
//        /// - Parameter rawValue: The raw value to use for the new instance.
//        public init?(rawValue: Int)
//
//        /// The raw type that can be used to represent all values of the conforming
//        /// type.
//        ///
//        /// Every distinct value of the conforming type has a corresponding unique
//        /// value of the `RawValue` type, but there may be values of the `RawValue`
//        /// type that don't have a corresponding value of the conforming type.
//        @available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//        @available(tvOS, unavailable)
//        public typealias RawValue = Int
//
//        /// The corresponding value of the raw type.
//        ///
//        /// A new instance initialized with `rawValue` will be equivalent to this
//        /// instance. For example:
//        ///
//        ///     enum PaperSize: String {
//        ///         case A4, A5, Letter, Legal
//        ///     }
//        ///
//        ///     let selectedSize = PaperSize.Letter
//        ///     print(selectedSize.rawValue)
//        ///     // Prints "Letter"
//        ///
//        ///     print(selectedSize == PaperSize(rawValue: selectedSize.rawValue)!)
//        ///     // Prints "true"
//        public var rawValue: Int { get }
//    }
//
//    /// The digits tapped by the user into the in-call keypad or included in the dial string.
//    final public let digits: String
//
//    /// The tone to play.
//    final public let tone: PlayToneAction.Tone
//
//    /**
//     Creates a new `PlayToneAction`.
//     - parameter conversationUUID: The unique identfiier of the `Conversation` to which this action will be applied.
//     - parameter digits: The digits tapped by the user into the in-call keypad or included in the dial string.
//     - parameter tone: The tone to play.
//     */
//    public init(conversationUUID: UUID, digits: String, tone: PlayToneAction.Tone)
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension PlayToneAction.Tone : Equatable {
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension PlayToneAction.Tone : Hashable {
//}
//
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//extension PlayToneAction.Tone : RawRepresentable {
//}
//
///**
// Starts an outgoing `Conversation` that will ring on remote member's devices.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class StartConversationAction : ConversationAction {
//
//    /// The `Handle`s of all remote members who will be invited to join the `Conversation`.
//    final public let handles: [Handle]
//
//    /// Specifies if the `Conversation` contains a video stream.
//    final public let isVideo: Bool
//
//    /**
//     Creates a new `StartConversationAction`.
//     - parameter conversationUUID: The unique identfiier of the `Conversation` to which this action will be applied.
//     - parameter handles: The `Handle`s of all remote members who will be invited to join the `Conversation`.
//     - parameter isVideo: Specifies if the `Conversation` contains a video stream.
//     */
//    public init(conversationUUID: UUID, handles: [Handle], isVideo: Bool)
//
//    /**
//     Indicates that the action has been successfully executed.
//     - parameter dateStarted: The   `Date` at which the `Conversation` was started.
//     */
//    final public func fulfill(dateStarted: Date)
//}
//
///**
// This action is used to unmerge 2 previosuly-merged `Conversation`s into separate `Conversation`s again.
// */
//@available(iOS 17.4, watchOS 10.4, visionOS 1.1, *)
//@available(tvOS, unavailable)
//final public class UnmergeConversationAction : ConversationAction {
//
//    /**
//     Creates a new `UnmergeConversationAction`.
//     - parameter conversationUUID: The unique identifier of the `Conversation` that represents 2 merged `Conversation`s.
//     */
//    public init(conversationUUID: UUID)
//}
//
//prefix operator >>
//
