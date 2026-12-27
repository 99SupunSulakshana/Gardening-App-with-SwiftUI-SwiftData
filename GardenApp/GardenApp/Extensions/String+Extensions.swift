//
//  String+Extensions.swift
//  GardenApp
//
//  Created by S Sulakshana on 2026-12-25.
//

import Foundation

extension String {
    var isEmptyOrWhiteSpace: Bool {
        self.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
