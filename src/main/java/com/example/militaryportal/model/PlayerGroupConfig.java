package com.example.militaryportal.model;

import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Getter
@Setter
public class PlayerGroupConfig {
    private Long id;
    private String groupName;
    private Integer groupSize;
    private String leader;
    private String missionType;
    private String operationalArea;
    private String equipment;
    private String createdBy;
    private LocalDateTime createdAt;
}
