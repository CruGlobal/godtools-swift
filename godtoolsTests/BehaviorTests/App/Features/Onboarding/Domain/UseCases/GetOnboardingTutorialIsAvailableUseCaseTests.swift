//
//  GetOnboardingTutorialIsAvailableUseCaseTests.swift
//  godtoolsTests
//
//  Created by Levi Eggert on 3/14/24.
//  Copyright © 2024 Cru. All rights reserved.
//

import Testing
@testable import godtools

struct GetOnboardingTutorialIsAvailableUseCaseTests {

    struct TestArgument {
        let tutorialViewed: Bool
        let expectedIsAvailable: Bool
    }

    @Test(
        """
        Given: User launches the app.
        When: The onboarding tutorial has or has not been completed.
        Then: The onboarding tutorial should be available only while it has not been completed.
        """,
        arguments: [
            TestArgument(tutorialViewed: false, expectedIsAvailable: true),
            TestArgument(tutorialViewed: true, expectedIsAvailable: false)
        ]
    )
    func onboardingTutorialIsAvailableUntilCompleted(argument: TestArgument) async {

        let getOnboardingIsAvailable = await getOnboardingTutorialIsAvailableUseCase(
            tutorialViewed: argument.tutorialViewed
        )

        let isAvailable: Bool = await getOnboardingIsAvailable.execute()

        #expect(isAvailable == argument.expectedIsAvailable)
    }
}

extension GetOnboardingTutorialIsAvailableUseCaseTests {

    private func getOnboardingTutorialIsAvailableUseCase(tutorialViewed: Bool) async -> GetOnboardingTutorialIsAvailableUseCase {

        let cache = OnboardingTutorialViewedCache(userDefaultsCache: InMemUserDefaultsCache())

        await cache.storeOnboardingTutorialViewed(viewed: tutorialViewed)

        let getOnboardingTutorialIsAvailable = GetOnboardingTutorialIsAvailable(
            onboardingTutorialViewedRepository: OnboardingTutorialViewedRepository(cache: cache)
        )

        return GetOnboardingTutorialIsAvailableUseCase(
            getOnboardingTutorialIsAvailable: getOnboardingTutorialIsAvailable
        )
    }
}
