//
//  Array.swift
//  Movie HD
//
//  Created by Зверик Борис Станиславович on 28.02.2025.
//

extension Array {
    subscript(safe range: Range<Index>) -> ArraySlice<Element>? {
        if range.endIndex > endIndex {
            if range.startIndex >= endIndex {return nil}
            else {return self[range.startIndex..<endIndex]}
        }
        else {
            return self[range]
        }
    }
}
