//
//  KeyboardWillShowNotification.swift
//  KeyboardNotifications
//
//  Created by Adam Wienconek on 27/10/2025.
//

import UIKit

public struct KeyboardWillShowNotification {
    
    public let startFrame: CGRect
    public let endFrame: CGRect
    public let animationDuration: TimeInterval
    public let animationCurve: UIView.AnimationCurve
    
    public init?(notification: Notification) {
        guard notification.name == UIResponder.keyboardWillShowNotification else {
            assertionFailure(
                "Notification has to be keyboardWillShowNotification."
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
