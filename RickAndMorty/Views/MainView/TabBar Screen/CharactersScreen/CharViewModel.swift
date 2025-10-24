//
//  CharViewModel.swift
//  RickAndMorty
//
//  Created by Hasan Ali Şişeci on 17.01.2022.
//

import Foundation

class CharViewModel: ObservableObject {
    let service = Service.shared

    @Published var rickAndMortyResponse = [Character]()
    @Published var errorMessage: String?
    @Published var isLoading = false

    func initialize(filter: String) {
        fetchContent(filter: filter)
    }

    func fetchContent(filter: String) {
        isLoading = true
        errorMessage = nil

        service.fetchCharactersRequest(filter: filter, endpointType: endpointType.character) { [weak self] response in
            self?.isLoading = false

            switch response {
            case .success(let model):
                guard let results = model.results else { return }
                self?.rickAndMortyResponse = results
            case .failure(let error):
                self?.errorMessage = error.localizedDescription
            }
        }
    }
}
