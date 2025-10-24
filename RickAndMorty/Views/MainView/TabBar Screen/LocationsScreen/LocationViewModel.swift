//
//  LocationViewModel.swift
//  RickAndMorty
//
//  Created by Hasan Ali Şişeci on 17.01.2022.
//

import Foundation

class LocationViewModel: ObservableObject {
    let service = Service.shared

    @Published var locationResponse = [LocationResult]()
    @Published var errorMessage: String?
    @Published var isLoading = false

    func initialize() {
        fetchContent()
    }

    func fetchContent() {
        isLoading = true
        errorMessage = nil

        service.fetchRequest(endpointType: endpointType.location) { [weak self] (response: Result<LocationModel<InfoModel>, RickandMortyError>) in
            self?.isLoading = false

            switch response {
            case .success(let model):
                guard let results = model.results else { return }
                self?.locationResponse = results
            case .failure(let error):
                self?.errorMessage = error.localizedDescription
            }
        }
    }
}
