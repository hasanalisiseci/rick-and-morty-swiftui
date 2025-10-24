//
//  LocationDetailViewModel.swift
//  RickAndMorty
//
//  Created by Hasan Ali Şişeci on 18.01.2022.
//

import Foundation

class LocationDetailViewModel: ObservableObject {
    let service = Service.shared
    @Published var chars = [Character]()
    @Published var errorMessage: String?
    @Published var isLoading = false

    func initialize(location: LocationResult) {
        getCharactersInThisEpisode(location: location)
    }

    func getCharactersInThisEpisode(location: LocationResult) {
        guard let residents = location.residents else { return }

        isLoading = true
        errorMessage = nil

        for char in residents {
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
