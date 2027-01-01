//
//  TimeInterval.swift
//  shelf
//
//  Created by 张鸿燊 on 1/2/2024.
//

import Foundation

nonisolated extension TimeInterval {

    /// `03:05`, or `01:02:03` from an hour on.
    func formatted() -> String {
        guard isFinite else { return "" }
        let duration = Duration.seconds(self)
        return self < 3600
            ? duration.formatted(.time(pattern: .minuteSecond(padMinuteToLength: 2)))
            : duration.formatted(.time(pattern: .hourMinuteSecond(padHourToLength: 2)))
    }
}
