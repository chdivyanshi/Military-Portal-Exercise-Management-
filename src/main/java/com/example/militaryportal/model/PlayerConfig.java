package com.example.militaryportal.model;

import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Getter
@Setter
public class PlayerConfig {
    private Long id;
    private String playerName;
    private String rank;
    private String unit;
    private String specialization;
    private Integer yearsOfService;
    private String healthStatus;
    private String fitnessLevel;
    private String specialSkills;
    private String createdBy;
    private LocalDateTime createdAt;
}
