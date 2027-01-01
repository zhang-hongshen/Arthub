//
//  Comparable+.swift
//  Laurel
//
//  Created by 张鸿燊 on 6/2/2024.
//

import Foundation

nonisolated extension Comparable {
    func clamp(to limits: ClosedRange<Self>) -> Self {
        return min(max(self, limits.lowerBound), limits.upperBound)
    }
}

extension Sequence {
    func sorted<Value: Comparable>(by value: (Element) -> Value, order: SortOrder = .forward) -> [Element] {
        sorted {
            let lhs = value($0), rhs = value($1)
            return order == .forward ? lhs < rhs : lhs > rhs
        }
    }

    func sorted<Value: Comparable>(by value: (Element) -> Value?, order: SortOrder = .forward) -> [Element] {
        sorted {
            switch (value($0), value($1)) {
            case let (lhs?, rhs?): order == .forward ? lhs < rhs : lhs > rhs
            case (nil, _?): order == .forward
            case (_?, nil): order == .reverse
            case (nil, nil): false
            }
        }
    }

    func sorted(by value: (Element) -> String, order: SortOrder = .forward) -> [Element] {
        sorted {
            let result = value($0).localizedStandardCompare(value($1))
            return order == .forward ? result == .orderedAscending : result == .orderedDescending
        }
    }
}
