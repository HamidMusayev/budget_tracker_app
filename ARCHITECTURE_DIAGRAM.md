# Architecture Visualization

## Clean Architecture Layers

```
┌─────────────────────────────────────────────────────────────┐
│                     PRESENTATION LAYER                       │
│  ┌────────────┐  ┌────────────┐  ┌─────────────────────┐  │
│  │   Pages    │  │  Widgets   │  │  Providers (State)  │  │
│  └────────────┘  └────────────┘  └─────────────────────┘  │
└────────────────────────┬────────────────────────────────────┘
                         │ depends on
┌────────────────────────┴────────────────────────────────────┐
│                      DOMAIN LAYER (Core)                     │
│  ┌────────────┐  ┌──────────────────┐  ┌──────────────┐   │
│  │  Entities  │  │  Repository      │  │  Use Cases   │   │
│  │            │  │  Interfaces      │  │              │   │
│  └────────────┘  └──────────────────┘  └──────────────┘   │
└────────────────────────┬────────────────────────────────────┘
                         │ implements
┌────────────────────────┴────────────────────────────────────┐
│                       DATA LAYER                             │
│  ┌────────────┐  ┌──────────────────┐  ┌──────────────┐   │
│  │   Models   │  │  Repositories    │  │ Data Sources │   │
│  │  (DTO)     │  │  (Concrete)      │  │  (Storage)   │   │
│  └────────────┘  └──────────────────┘  └──────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

## Dependency Flow

```
┌─────────────────────────────────────────────────────────────┐
│                         main.dart                            │
│              (Dependency Injection Container)                │
└────────────┬─────────────────┬──────────────┬───────────────┘
             │                 │              │
             ▼                 ▼              ▼
      ┌────────────┐   ┌──────────────┐  ┌──────────┐
      │ DataSource │   │ Repositories │  │ UseCases │
      └────────────┘   └──────────────┘  └────┬─────┘
                                               │
                                               ▼
                                        ┌────────────┐
                                        │  Provider  │
                                        └──────┬─────┘
                                               │
                                               ▼
                                          ┌────────┐
                                          │   UI   │
                                          └────────┘
```

## SOLID Principles Map

### 1. Single Responsibility Principle (SRP)
```
TransactionRepository
    └── Responsibility: Handle transaction data persistence ONLY

CategoryHelper
    └── Responsibility: Provide category utilities ONLY

GetTransactionsUseCase
    └── Responsibility: Retrieve transactions ONLY
```

### 2. Open/Closed Principle (OCP)
```
ILocalDataSource (Interface)
    ├── SharedPreferencesDataSource (Current)
    ├── HiveDataSource (Can add without modification)
    ├── SQLiteDataSource (Can add without modification)
    └── FirebaseDataSource (Can add without modification)
```

### 3. Liskov Substitution Principle (LSP)
```
ITransactionRepository
    └── TransactionRepository ✓ (Can be substituted)

ILocalDataSource
    └── SharedPreferencesDataSource ✓ (Can be substituted)
```

### 4. Interface Segregation Principle (ISP)
```
ILocalDataSource           ITransactionRepository       IBudgetRepository
├── getString()           ├── getTransactions()        ├── getBudgets()
├── setString()           ├── saveTransaction()        ├── saveBudget()
├── remove()              ├── deleteTransaction()      └── saveBudgets()
└── clear()               └── saveTransactions()

(Small, focused interfaces - no method pollution)
```

### 5. Dependency Inversion Principle (DIP)
```
High-Level Module (Use Case)
    ↓ depends on ↓
Abstraction (IRepository)
    ↑ implements ↑
Low-Level Module (Repository)
    ↓ depends on ↓
Abstraction (IDataSource)
    ↑ implements ↑
Low-Level Module (DataSource)
```

## Component Interaction Example

### User adds a transaction:

```
1. User clicks "Add" button
   │
   ▼
2. UI calls provider.addTransaction()
   │
   ▼
3. Provider calls AddTransactionUseCase.execute()
   │
   ▼
4. UseCase calls repository.saveTransaction()
   │
   ▼
5. Repository converts entity to model
   │
   ▼
6. Repository calls dataSource.setString()
   │
   ▼
7. DataSource persists to SharedPreferences
   │
   ▼
8. Provider notifies listeners
   │
   ▼
9. UI rebuilds with new data
```

## File Organization by Principle

```
lib/
├── domain/                    # Business Logic (Framework Independent)
│   ├── entities/             # Pure business objects
│   ├── repositories/         # Repository contracts (DIP)
│   └── usecases/             # Business operations (SRP)
│
├── data/                      # Data Layer (Implements domain contracts)
│   ├── datasources/          # Storage abstraction (DIP, ISP)
│   ├── models/               # DTOs with serialization
│   └── repositories/         # Concrete implementations (LSP)
│
├── presentation/              # UI Layer
│   ├── pages/                # Screens (SRP)
│   ├── widgets/              # Reusable components (SRP)
│   └── providers/            # State management (Observer Pattern)
│
└── core/                      # Shared utilities
    ├── theme/                # Styling configuration
    └── utils/                # Helper classes (SRP)
```

## Testing Strategy

```
Unit Tests
├── Use Cases (Pure business logic)
├── Repositories (with mocked data sources)
└── Utils (Helper functions)

Widget Tests
├── Individual widgets
├── Pages
└── Navigation flows

Integration Tests
└── Complete user flows
```

## Benefits Visualization

```
                    CLEAN ARCHITECTURE BENEFITS

                  ┌────────────────────────────┐
                  │      TESTABILITY          │
                  │  - Isolated components    │
                  │  - Easy mocking          │
                  │  - Unit testable         │
                  └────────────────────────────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        │                     │                     │
┌───────┴──────────┐  ┌──────┴────────┐  ┌────────┴─────────┐
│ MAINTAINABILITY  │  │  SCALABILITY  │  │   REUSABILITY   │
│ - Clear structure│  │ - Easy to     │  │ - Shared code   │
│ - Easy debugging │  │   extend      │  │ - Cross-project │
│ - Readable code  │  │ - Flexible    │  │ - Modular       │
└──────────────────┘  └───────────────┘  └──────────────────┘
```
