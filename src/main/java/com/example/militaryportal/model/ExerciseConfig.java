package com.example.militaryportal.model;

import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Getter
@Setter
public class ExerciseConfig {
    private Long id;
    private String name;
    private Integer duration;
    private String type;
    private Integer maxParticipants;
    private String difficulty;
    private String description;
    private String createdBy;
    private LocalDateTime createdAt;
}
