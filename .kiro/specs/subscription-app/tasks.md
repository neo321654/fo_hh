# Implementation Plan

- [-] 1. Set up project structure and dependencies
  - Configure dependency injection with GetIt
  - Set up routing with GoRouter
  - Create folder structure following clean architecture
  - Configure SharedPreferences for local storage
  - _Requirements: 6.1, 6.2, 6.5_

- [ ] 2. Create core domain models and entities
  - [ ] 2.1 Implement Subscription entity with SubscriptionType enum
    - Define Subscription class with required properties
    - Create SubscriptionType enum (monthly, annual)
    - Add Equatable implementation for value comparison
    - _Requirements: 2.1, 3.2_

  - [ ] 2.2 Create app state models
    - Implement AppState model for global app state
    - Create PaywallState model for subscription selection
    - Add OnboardingState model for onboarding flow
    - _Requirements: 1.1, 2.3, 4.1_

  - [ ]* 2.3 Write property test for subscription model
    - **Property 5: Subscription persistence round trip**
    - **Validates: Requirements 3.2, 3.4, 4.4**

- [ ] 3. Implement data layer
  - [ ] 3.1 Create SubscriptionRepository interface
    - Define abstract repository with CRUD operations
    - Add methods for subscription state management
    - _Requirements: 3.2, 4.4, 4.5_

  - [ ] 3.2 Implement local storage data source
    - Create SharedPreferences-based storage implementation
    - Add JSON serialization for subscription data
    - Implement error handling for storage operations
    - _Requirements: 3.4, 4.4, 4.5_

  - [ ] 3.3 Implement concrete SubscriptionRepository
    - Create repository implementation using local storage
    - Add data validation and error handling
    - _Requirements: 3.2, 4.4_

  - [ ]* 3.4 Write property test for storage operations
    - **Property 5: Subscription persistence round trip**
    - **Validates: Requirements 3.2, 3.4, 4.4**

- [ ] 4. Create use cases for business logic
  - [ ] 4.1 Implement CheckSubscriptionStatusUseCase
    - Create use case to check current subscription status
    - Add logic for determining app initial route
    - _Requirements: 4.1, 4.2, 4.3_

  - [ ] 4.2 Implement PurchaseSubscriptionUseCase
    - Create use case for subscription purchase simulation
    - Add subscription data persistence logic
    - _Requirements: 3.1, 3.2, 3.4_

  - [ ] 4.3 Implement LoadSubscriptionUseCase
    - Create use case for loading subscription from storage
    - Add error handling for corrupted data
    - _Requirements: 4.5_

  - [ ]* 4.4 Write property test for app initialization navigation
    - **Property 6: App initialization navigation**
    - **Validates: Requirements 4.1, 4.2, 4.3**

- [ ] 5. Implement BLoC state management
  - [ ] 5.1 Create AppBloc for global state management
    - Implement AppBloc with subscription state handling
    - Add events for app initialization and subscription changes
    - Handle navigation logic based on subscription status
    - _Requirements: 4.1, 4.2, 4.3_

  - [ ] 5.2 Create PaywallBloc for subscription selection
    - Implement PaywallBloc with subscription option selection
    - Add purchase simulation logic
    - Handle loading states during purchase
    - _Requirements: 2.3, 3.1, 3.3_

  - [ ] 5.3 Create OnboardingBloc for onboarding flow
    - Implement OnboardingBloc with screen navigation
    - Add completion tracking
    - _Requirements: 1.2, 1.3_

  - [ ]* 5.4 Write property test for subscription selection
    - **Property 3: Subscription option selection highlighting**
    - **Validates: Requirements 2.3**

- [ ] 6. Create UI theme and color system
  - [ ] 6.1 Implement app theme with color palette
    - Create ThemeData with specified color palette
    - Define primary color (#6366F1) for main elements
    - Set secondary color (#3B82F6) for secondary actions
    - Configure success (#10B981) and error (#EF4444) colors
    - _Requirements: 7.1, 7.2, 7.3, 7.4, 7.5_

  - [ ] 6.2 Create custom button widget
    - Implement reusable button with theme colors
    - Add support for different button states
    - Ensure accessibility compliance
    - _Requirements: 1.5, 2.5, 7.1_

  - [ ]* 6.3 Write property test for color consistency
    - **Property 8: Color palette consistency**
    - **Validates: Requirements 5.3, 7.1, 7.2, 7.3, 7.4, 7.5**

- [ ] 7. Implement onboarding screens
  - [ ] 7.1 Create onboarding screen widgets
    - Build first onboarding screen with text and illustrations
    - Create second onboarding screen
    - Add continue button to each screen
    - Implement responsive design
    - _Requirements: 1.1, 1.4, 1.5, 5.5_

  - [ ] 7.2 Implement onboarding navigation logic
    - Add navigation between onboarding screens
    - Handle completion and transition to paywall
    - _Requirements: 1.2, 1.3_

  - [ ]* 7.3 Write property test for onboarding UI elements
    - **Property 2: UI element presence on onboarding screens**
    - **Validates: Requirements 1.4, 1.5**

  - [ ]* 7.4 Write property test for navigation flow
    - **Property 1: Navigation flow consistency**
    - **Validates: Requirements 1.2**

- [ ] 8. Implement paywall screen
  - [ ] 8.1 Create subscription option cards
    - Build monthly subscription card
    - Create annual subscription card with discount indicator
    - Implement selection highlighting
    - _Requirements: 2.1, 2.2, 2.3, 2.4_

  - [ ] 8.2 Implement purchase flow
    - Add continue button functionality
    - Implement purchase simulation
    - Handle success navigation to main screen
    - _Requirements: 2.5, 3.1, 3.3_

  - [ ]* 8.3 Write property test for purchase simulation
    - **Property 4: Purchase simulation and navigation**
    - **Validates: Requirements 3.1, 3.3**

- [ ] 9. Implement main screen
  - [ ] 9.1 Create main screen layout
    - Build main screen with subscription content
    - Add navigation elements
    - Implement responsive design
    - _Requirements: 5.1, 5.4, 5.5_

  - [ ]* 9.2 Write property test for responsive design
    - **Property 9: Responsive design maintenance**
    - **Validates: Requirements 5.5**

- [ ] 10. Set up routing and navigation
  - [ ] 10.1 Configure GoRouter with route definitions
    - Define routes for onboarding, paywall, and main screens
    - Implement route guards based on subscription status
    - Add error handling for invalid routes
    - _Requirements: 1.1, 4.1, 4.2_

  - [ ] 10.2 Implement app initialization logic
    - Add subscription status check on app start
    - Determine initial route based on subscription state
    - Handle loading states during initialization
    - _Requirements: 4.3, 4.5_

  - [ ]* 10.3 Write property test for subscription state loading
    - **Property 7: Subscription state loading**
    - **Validates: Requirements 4.5**

- [ ] 11. Integrate all components and test end-to-end flow
  - [ ] 11.1 Wire up dependency injection
    - Register all repositories, use cases, and BLoCs
    - Configure service locator
    - _Requirements: 6.2_

  - [ ] 11.2 Test complete user flows
    - Verify new user onboarding to purchase flow
    - Test returning user direct access to main screen
    - Validate subscription persistence across app restarts
    - _Requirements: 1.1, 3.3, 4.1, 4.4_

- [ ] 12. Final checkpoint - Ensure all tests pass
  - Ensure all tests pass, ask the user if questions arise.