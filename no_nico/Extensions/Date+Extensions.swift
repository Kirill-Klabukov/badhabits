//
//  Date+Extensions.swift
//  no_nico
//

import Foundation

extension Date {
    func timeAgoShort() -> String {
        let components = Calendar.current.dateComponents(
            [.year, .month, .day, .hour, .minute],
            from: self, to: .now
        )
        if let y = components.year, y > 0 { return "\(y)y" }
        if let m = components.month, m > 0 { return "\(m)mo" }
        if let d = components.day, d > 0 { return "\(d)d" }
        if let h = components.hour, h > 0 { return "\(h)h" }
        if let m = components.minute, m > 0 { return "\(m)m" }
        return "now"
    }

    func formattedDate() -> String {
        let f = DateFormatter()
        f.dateStyle = .medium
        f.timeStyle = .none
        return f.string(from: self)
    }

    func formattedShort() -> String {
        let f = DateFormatter()
        f.dateFormat = "MMM d"
        return f.string(from: self)
    }
}

extension Int {
    var abbreviated: String {
        if self >= 1_000_000 { return String(format: "%.1fM", Double(self) / 1_000_000) }
        if self >= 1_000 { return String(format: "%.1fK", Double(self) / 1_000) }
        return "\(self)"
    }
}

extension Double {
    var currencyFormatted: String {
        String(format: "$%.0f", self)
    }
}

extension TimeInterval {
    var shortFormatted: String {
        let total = Int(self)
        let days = total / 86400
        let hours = (total % 86400) / 3600
        let minutes = (total % 3600) / 60

        if days > 0 { return "\(days)d \(hours)h" }
        if hours > 0 { return "\(hours)h \(minutes)m" }
        return "\(minutes)m"
    }
}
