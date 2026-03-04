# Architecture Diagram

```mermaid
graph TD
    subgraph Presentation
        UI[GamePage (UI)]
        VM[GameViewModel (Riverpod)]
        Engine[ShootingGame (Flame)]
    end

    subgraph Domain
        UC1[GetHighScore UseCase]
        UC2[SaveHighScore UseCase]
        Entity[Score Entity]
        RepoInterface[ScoreRepository Interface]
    end

    subgraph Data
        RepoImpl[ScoreRepositoryImpl]
        DS[ScoreLocalDataSource]
        DB[(SharedPreferences)]
    end

    %% Interactions
    UI -->|Watch State| VM
    UI -->|Embeds| Engine
    Engine -->|Notify Events| VM
    
    VM -->|Call| UC1
    VM -->|Call| UC2
    
    UC1 -->|Use| RepoInterface
    UC2 -->|Use| RepoInterface
    
    RepoImpl ..|>|Implement| RepoInterface
    RepoImpl -->|Call| DS
    DS -->|Read/Write| DB
```
