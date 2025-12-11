# Design Document

## Overview

Subscription App - это Flutter приложение, построенное на принципах чистой архитектуры с использованием BLoC паттерна для управления состоянием. Приложение включает три основных экрана: онбординг, paywall и главный экран, с системой сохранения состояния подписки в локальном хранилище.

## Architecture

Приложение следует принципам Clean Architecture с разделением на слои:

### Presentation Layer
- **Screens**: Onboarding, Paywall, Main screens
- **Widgets**: Переиспользуемые UI компоненты
- **BLoCs**: Управление состоянием экранов

### Domain Layer
- **Entities**: Subscription, User models
- **Use Cases**: Business logic operations
- **Repositories**: Абстракции для доступа к данным

### Data Layer
- **Repositories**: Конкретные реализации
- **Data Sources**: Local storage implementation
- **Models**: Data transfer objects

### Infrastructure
- **Dependency Injection**: GetIt для управления зависимостями
- **Routing**: GoRouter для навигации
- **Storage**: SharedPreferences для локального хранения

## Components and Interfaces

### Core Components

#### 1. Subscription Entity
```dart
class Subscription {
  final SubscriptionType type;
  final DateTime purchaseDate;
  final bool isActive;
}
```

#### 2. Navigation Flow Manager
- Определяет начальный маршрут на основе состояния подписки
- Управляет переходами между экранами

#### 3. Subscription Repository
```dart
abstract class SubscriptionRepository {
  Future<Subscription?> getSubscription();
  Future<void> saveSubscription(Subscription subscription);
  Future<void> clearSubscription();
}
```

#### 4. BLoC Components
- **OnboardingBloc**: Управление состоянием онбординга
- **PaywallBloc**: Управление выбором и покупкой подписки
- **AppBloc**: Глобальное состояние приложения

### UI Components

#### 1. Custom Button Widget
- Реализует дизайн кнопок согласно цветовой палитре
- Поддерживает состояния: active, disabled, pressed

#### 2. Subscription Card Widget
- Отображает информацию о подписке
- Поддерживает выделение выбранной опции

#### 3. Screen Wrapper Widget
- Общий layout для всех экранов
- Применяет цветовую схему

## Data Models

### Subscription Model
```dart
class Subscription extends Equatable {
  final String id;
  final SubscriptionType type;
  final DateTime purchaseDate;
  final bool isActive;
  final double price;
  
  const Subscription({
    required this.id,
    required this.type,
    required this.purchaseDate,
    required this.isActive,
    required this.price,
  });
}

enum SubscriptionType { monthly, annual }
```

### App State Model
```dart
class AppState extends Equatable {
  final bool hasCompletedOnboarding;
  final Subscription? subscription;
  final bool isLoading;
  
  const AppState({
    required this.hasCompletedOnboarding,
    this.subscription,
    required this.isLoading,
  });
}
```

### Paywall State Model
```dart
class PaywallState extends Equatable {
  final SubscriptionType selectedType;
  final bool isPurchasing;
  final String? error;
  
  const PaywallState({
    required this.selectedType,
    required this.isPurchasing,
    this.error,
  });
}
```

## Correctness Properties

*A property is a characteristic or behavior that should hold true across all valid executions of a system-essentially, a formal statement about what the system should do. Properties serve as the bridge between human-readable specifications and machine-verifiable correctness guarantees.*

### Property 1: Navigation flow consistency
*For any* onboarding screen, tapping the continue button should navigate to the next screen in the sequence
**Validates: Requirements 1.2**

### Property 2: UI element presence on onboarding screens
*For any* onboarding screen, the screen should contain both text content and a continue button
**Validates: Requirements 1.4, 1.5**

### Property 3: Subscription option selection highlighting
*For any* subscription option (monthly or annual), selecting it should visually highlight that option and deselect others
**Validates: Requirements 2.3**

### Property 4: Purchase simulation and navigation
*For any* selected subscription option, completing the purchase flow should simulate success and navigate to main screen
**Validates: Requirements 3.1, 3.3**

### Property 5: Subscription persistence round trip
*For any* subscription data, saving it to local storage and then loading it should return equivalent subscription information
**Validates: Requirements 3.2, 3.4, 4.4**

### Property 6: App initialization navigation
*For any* app startup, the initial screen should be main screen if subscription exists, or onboarding if no subscription exists
**Validates: Requirements 4.1, 4.2, 4.3**

### Property 7: Subscription state loading
*For any* app initialization, subscription state should be loaded from local storage before determining navigation
**Validates: Requirements 4.5**

### Property 8: Color palette consistency
*For any* screen in the app, interactive elements should use colors from the specified palette consistently
**Validates: Requirements 5.3, 7.1, 7.2, 7.3, 7.4, 7.5**

### Property 9: Responsive design maintenance
*For any* screen size configuration, the app should maintain proper layout and usability
**Validates: Requirements 5.5**

## Error Handling

### Navigation Errors
- Неудачная навигация должна логироваться и предоставлять fallback маршрут
- Некорректные состояния навигации должны сбрасываться к безопасному состоянию

### Storage Errors
- Ошибки чтения/записи в локальное хранилище должны обрабатываться gracefully
- Поврежденные данные подписки должны очищаться и пользователь направляется на онбординг

### State Management Errors
- BLoC ошибки должны быть перехвачены и обработаны на уровне UI
- Некорректные состояния должны сбрасываться к начальным значениям

### UI Errors
- Ошибки рендеринга должны показывать fallback UI
- Недоступные цвета палитры должны использовать значения по умолчанию

## Testing Strategy

### Dual Testing Approach

Приложение будет тестироваться с использованием двух дополняющих подходов:

#### Unit Testing
- Тестирование конкретных примеров и граничных случаев
- Проверка интеграционных точек между компонентами
- Тестирование специфических сценариев пользователя

#### Property-Based Testing
- Использование **flutter_test** с дополнительной библиотекой **test** для property-based тестирования
- Каждый property-based тест должен выполнять минимум 100 итераций
- Каждый тест должен быть помечен комментарием в формате: '**Feature: subscription-app, Property {number}: {property_text}**'
- Каждое свойство корректности должно быть реализовано ОДНИМ property-based тестом

**Property-Based Testing Requirements:**
- Тесты должны генерировать случайные входные данные для проверки универсальных свойств
- Генераторы должны создавать валидные данные в соответствии с бизнес-правилами
- Тесты должны проверять инварианты системы при различных входных данных
- Каждый property-based тест должен явно ссылаться на свойство корректности из дизайн-документа

### Testing Framework Configuration
- **flutter_test**: Основной фреймворк для unit и widget тестов
- **test**: Дополнительная библиотека для property-based тестирования
- **mockito**: Для создания моков при необходимости
- Минимум 100 итераций для каждого property-based теста

### Test Organization
- Unit тесты: проверка конкретных примеров и граничных случаев
- Property тесты: проверка универсальных свойств на множестве входных данных
- Widget тесты: проверка UI компонентов и их поведения
- Integration тесты: проверка взаимодействия между слоями архитектуры