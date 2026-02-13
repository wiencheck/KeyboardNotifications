//
//  NotificationCenter+.swift
//  KeyboardNotifications
//
//  Created by Adam Wienconek on 27/10/2025.
//

import Foundation
import UIKit
import Combine

public extension NotificationCenter {
    
    func keyboardWillShowPublisher(object: AnyObject? = nil) -> AnyPublisher<KeyboardWillShowNotification, Never> {
        publisher(for: UIResponder.keyboardWillShowNotification, object: object)
            .compactMap { KeyboardWillShowNotification(notification: $0) }
            .eraseToAnyPublisher()
    }
    
    func keyboardWillHidePublisher(object: AnyObject? = nil) -> AnyPublisher<KeyboardWillHideNotification, Never> {
        publisher(for: UIResponder.keyboardWillHideNotification, object: object)
            .compactMap { KeyboardWillHideNotification(notification: $0) }
            .eraseToAnyPublisher()
    }
    
    func keyboardDidHidePublisher(object: AnyObject? = nil) -> AnyPublisher<KeyboardDidHideNotification, Never> {
        publisher(for: UIResponder.keyboardDidHideNotification, object: object)
            .compactMap { KeyboardDidHideNotification(notification: $0) }
            .eraseToAnyPublisher()
    }
    
}
