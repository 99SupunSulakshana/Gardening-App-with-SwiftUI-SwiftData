//
//  Date+Extensions.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-12-13.
//

import Foundation

extension Date {
    
    func daysAgo(_ days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: -days, to: self) ?? self
    }
}
 
