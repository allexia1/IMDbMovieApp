//
//  FavoriteMovie+CoreDataProperties.swift
//  TMDbMoviesApp
//
//  Created by iOS Developer
//  Copyright © 2024 TMDbMoviesApp. All rights reserved.
//

import Foundation
import CoreData

extension FavoriteMovie {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<FavoriteMovie> {
        return NSFetchRequest<FavoriteMovie>(entityName: "FavoriteMovie")
    }

    @NSManaged public var backdropPath: String?
    @NSManaged public var budget: Int64
    @NSManaged public var id: Int32
    @NSManaged public var originalTitle: String?
    @NSManaged public var overview: String?
    @NSManaged public var posterPath: String?
    @NSManaged public var releaseDate: String?
    @NSManaged public var revenue: Int64
    @NSManaged public var title: String?
    @NSManaged public var voteAverage: Double

}

extension FavoriteMovie : Identifiable {

}

