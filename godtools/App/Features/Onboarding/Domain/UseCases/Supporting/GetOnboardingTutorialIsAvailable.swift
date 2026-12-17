//
//  GetOnboardingTutorialIsAvailable.swift
//  godtools
//
//  Created by Levi Eggert on 3/27/26.
//  Copyright © 2026 Cru. All rights reserved.
//

import Foundation

final class GetOnboardingTutorialIsAvailable: Sendable {
    
    private let onboardingTutorialViewedRepository: OnboardingTutorialViewedRepository
    
    init(onboardingTutorialViewedRepository: OnboardingTutorialViewedRepository) {
        
        self.onboardingTutorialViewedRepository = onboardingTutorialViewedRepository
    }
    
    func getIsAvailable() async -> Bool {
        
        let tutorialViewed: Bool = await onboardingTutorialViewedRepository.getOnboardingTutorialViewed()
        
        return !tutorialViewed
    }
}
