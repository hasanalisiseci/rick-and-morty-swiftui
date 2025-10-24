//
//  EpisodeViewModel.swift
//  RickAndMorty
//
//  Created by Hasan Ali Şişeci on 17.01.2022.
//

import Foundation

class EpisodeViewModel: ObservableObject {
    let service = Service.shared

    @Published var episodeResponse = [EpisodeResult]()
    @Published var errorMessage: String?
    @Published var isLoading = false

    func initialize() {
        fetchContent()
    }

    func fetchContent() {
        isLoading = true
        errorMessage = nil

        service.fetchRequest(endpointType: endpointType.episode) { [weak self] (response: Result<EpisodesModel<InfoModel>, RickandMortyError>) in
            self?.isLoading = false

            switch response {
            case .success(let model):
                guard let results = model.results else { return }
                self?.episodeResponse = results
            case .failure(let error):
                self?.errorMessage = error.localizedDescription
            }
        }
    }
}
