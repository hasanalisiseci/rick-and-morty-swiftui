//
//  EpisodeDetailViewModel.swift
//  RickAndMorty
//
//  Created by Hasan Ali Şişeci on 17.01.2022.
//

import Foundation

class EpisodeDetailViewModel: ObservableObject {
    let service = Service.shared
    @Published var chars = [Character]()
    @Published var showPopup = Bool()
    @Published var errorMessage: String?
    @Published var isLoading = false

    func initialize(episode: EpisodeResult) {
        getCharactersInThisEpisode(episode: episode)
    }

    func getCharactersInThisEpisode(episode: EpisodeResult) {
        guard let characters = episode.characters else { return }

        isLoading = true
        errorMessage = nil

        for char in characters {
            service.fetchOnlyCharRequest(url: char) { [weak self] response in
                switch response {
                case .success(let model):
                    self?.chars.append(model)
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
                self?.isLoading = false
            }
        }
    }
}
