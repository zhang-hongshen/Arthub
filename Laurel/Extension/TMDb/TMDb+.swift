//
//  TMDb+.swift
//  Laurel
//
//  Created by 张鸿燊 on 17/2/2024.
//

import Foundation
@preconcurrency import TMDb

// MARK: Services

nonisolated extension ConfigurationService {
    static var shared: ConfigurationService { ConfigurationService() }

    func getImageConfiguration() async throws -> ImagesConfiguration {
        try await apiConfiguration().images
    }
}

nonisolated extension MovieService { static var shared: MovieService { MovieService() } }
nonisolated extension PersonService { static var shared: PersonService { PersonService() } }
nonisolated extension SearchService { static var shared: SearchService { SearchService() } }
nonisolated extension TVSeriesService { static var shared: TVSeriesService { TVSeriesService() } }
nonisolated extension TVSeasonService { static var shared: TVSeasonService { TVSeasonService() } }
nonisolated extension TVEpisodeService { static var shared: TVEpisodeService { TVEpisodeService() } }

// MARK: Image URLs
// TMDb models can't be changed, so these make a copy with full image URLs in place of TMDb's paths.

nonisolated extension TMDb.Movie {
    func copy(posterPath: URL?, backdropPath: URL?) -> Self {
        Self(id: id, title: title, tagline: tagline, originalTitle: originalTitle,
             originalLanguage: originalLanguage, overview: overview, runtime: runtime, genres: genres,
             releaseDate: releaseDate, posterPath: posterPath ?? self.posterPath,
             backdropPath: backdropPath ?? self.backdropPath, budget: budget, revenue: revenue,
             homepageURL: homepageURL, imdbID: imdbID, status: status, productionCompanies: productionCompanies,
             productionCountries: productionCountries, spokenLanguages: spokenLanguages, popularity: popularity,
             voteAverage: voteAverage, voteCount: voteCount, hasVideo: hasVideo, isAdultOnly: isAdultOnly)
    }
}

nonisolated extension TVSeries {
    func copy(posterPath: URL?, backdropPath: URL?) -> Self {
        Self(id: id, name: name, tagline: tagline, originalName: originalName, originalLanguage: originalLanguage,
             overview: overview, episodeRunTime: episodeRunTime, numberOfSeasons: numberOfSeasons,
             numberOfEpisodes: numberOfEpisodes, seasons: seasons, genres: genres, firstAirDate: firstAirDate,
             originCountry: originCountry, posterPath: posterPath ?? self.posterPath,
             backdropPath: backdropPath ?? self.backdropPath, homepageURL: homepageURL,
             isInProduction: isInProduction, languages: languages, lastAirDate: lastAirDate, networks: networks,
             productionCompanies: productionCompanies, status: status, type: type, popularity: popularity,
             voteAverage: voteAverage, voteCount: voteCount, isAdultOnly: isAdultOnly)
    }
}

nonisolated extension TVSeason {
    func copy(posterPath: URL?) -> Self {
        Self(id: id, name: name, seasonNumber: seasonNumber, overview: overview, airDate: airDate,
             posterPath: posterPath ?? self.posterPath, episodes: episodes)
    }
}

nonisolated extension TVEpisode {
    func copy(stillPath: URL?) -> Self {
        Self(id: id, name: name, episodeNumber: episodeNumber, seasonNumber: seasonNumber, overview: overview,
             airDate: airDate, productionCode: productionCode, stillPath: stillPath ?? self.stillPath,
             crew: crew, guestStars: guestStars, voteAverage: voteAverage, voteCount: voteCount)
    }
}

nonisolated extension TMDb.Person {
    func copy(profilePath: URL?) -> Self {
        Self(id: id, name: name, alsoKnownAs: alsoKnownAs, knownForDepartment: knownForDepartment,
             biography: biography, birthday: birthday, deathday: deathday, gender: gender,
             placeOfBirth: placeOfBirth, profilePath: profilePath ?? self.profilePath,
             popularity: popularity, imdbID: imdbID, homepageURL: homepageURL)
    }
}

nonisolated extension CastMember {
    func copy(profilePath: URL?) -> Self {
        Self(id: id, castID: castID, creditID: creditID, name: name, character: character, gender: gender,
             profilePath: profilePath ?? self.profilePath, order: order)
    }
}

nonisolated extension CrewMember {
    func copy(profilePath: URL?) -> Self {
        Self(id: id, creditID: creditID, name: name, job: job, department: department, gender: gender,
             profilePath: profilePath ?? self.profilePath)
    }
}

nonisolated extension ImageMetadata {
    func copy(filePath: URL?) -> Self {
        Self(filePath: filePath ?? self.filePath, width: width, height: height, aspectRatio: aspectRatio,
             voteAverage: voteAverage, voteCount: voteCount, languageCode: languageCode)
    }
}
