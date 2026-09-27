package com.example.militaryportal.model;

import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Getter
@Setter
public class GameConfig {
    private Long id;
    private String gameName;
    private String gameType;
    private String scenario;
    private Integer maxPlayers;
    private Integer difficultyLevel;
    private Double duration;  // in hours (e.g., 1.5)
    private String createdBy;
    private LocalDateTime createdAt;
}
