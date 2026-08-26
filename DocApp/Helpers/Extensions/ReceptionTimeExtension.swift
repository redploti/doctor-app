//
//  ReceptionTimeExtension.swift
//  DocApp
//
//  Created by Nikolay Borodin on 16/08/2026.
//

import Foundation

extension ReceptionTime {
    var date: Date {
        Date(timeIntervalSince1970: TimeInterval(time))
    }
}
