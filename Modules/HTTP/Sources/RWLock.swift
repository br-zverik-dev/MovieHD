//
//  RWLock.swift
//  HTTP
//
//  Created by Boris Zverik on 08.06.2023.
//

import Foundation

// MARK: - RWLock
internal class RWLock {

    // MARK: - Private Properties

    private let queue = DispatchQueue(label: "com.themoviedb.org.lock", attributes: .concurrent)

    // MARK: - Public Functions

    func concurrentlyRead<T>(_ block: (() throws -> T)) rethrows -> T {
        return try queue.sync {
            try block()
        }
    }

    func exclusivelyWrite(_ block: @escaping (() -> Void)) {
        queue.async(flags: .barrier) {
            block()
        }
    }

}
