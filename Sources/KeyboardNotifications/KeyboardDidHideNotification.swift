//
//  KeyboardDidHideNotification.swift
//  KeyboardNotifications
//
//  Created by Adam Wienconek on 24/11/2025.
//

import UIKit

public struct KeyboardDidHideNotification {
    
    public let startFrame: CGRect
    public let endFrame: CGRect
    public let animationDuration: TimeInterval
    public let animationCurve: UIView.AnimationCurve
    
    public init?(notification: Notification) {
        guard notification.name == UIResponder.keyboardDidHideNotification else {
            assertionFailure(
                "Notification has to be keyboardDidHideNotification."
            )
            return nil
        }
        guard let userInfo = notification.userInfo else {
            assertionFailure(
                "Notification userInfo was empty."
            )
            return nil
        }
        startFrame = (userInfo[UIResponder.keyboardFrameBeginUserInfoKey] as? CGRect) ?? .zero
        endFrame = (userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect) ?? .zero
        animationDuration = (userInfo[UIResponder.keyboardAnimationDurationUserInfoKey] as? TimeInterval) ?? .zero
        animationCurve = (userInfo[UIResponder.keyboardAnimationCurveUserInfoKey] as? UIView.AnimationCurve) ?? .linear
    }
    
}


