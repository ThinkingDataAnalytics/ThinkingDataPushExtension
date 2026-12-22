# ThinkingDataPushExtension

## Example

To run the example project, clone the repo, and run `pod install` from the Example directory first.

## Installation

### Swift Package Manager

Requires Swift tools 5.10 or later and iOS 12 or later.

In Xcode, choose **File → Add Package Dependencies** and enter
`https://github.com/ThinkingDataAnalytics/ThinkingDataPushExtension.git`.
Select version 1.1.5 or later. Add only
`ThinkingDataPushExtension` to your **Notification Service Extension** target.
SwiftPM links the bundled XCFramework, `ThinkingDataAnalyticsExtension` and
`ThinkingDataCore` together.

For local development before the first SwiftPM release, add the local
`TDAnalyticsExtension` and `ThinkingDataPushExtension` repositories to the
same Xcode workspace using **Add Local**. Keep their repository names so
Xcode can match the local analytics package to the dependency.

```swift
import ThinkingDataPushExtension
import UserNotifications

final class NotificationService: UNNotificationServiceExtension {
    override func didReceive(
        _ request: UNNotificationRequest,
        withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void
    ) {
        let handled = TDPushExtension.handle(
            request,
            withContentHandler: contentHandler,
            appId: "YOUR_APP_ID",
            serverUrl: "https://your-server.example"
        )
        if !handled {
            contentHandler(request.content)
        }
    }
}
```

A `false` result means the extension still needs to deliver the notification
content. The SDK may already have reported delivery, so do not retry the event.

### CocoaPods

ThinkingDataPushExtension is available through [CocoaPods](https://cocoapods.org). To install
it, simply add the following line to your Podfile:

```ruby
pod 'ThinkingDataPushExtension'
```

## Author

ThinkingData Inc, sdk@thinkingdata.cn

## License

ThinkingDataPushExtension is available under the Apache license. See the LICENSE file for more info.
