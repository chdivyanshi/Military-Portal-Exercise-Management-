package com.example.militaryportal.model;

import lombok.Getter;
import lombok.Setter;

import java.time.LocalDateTime;

@Getter
@Setter
public class StatusReview {
    private Long id;
    private String reportingOfficer;
    private LocalDateTime reportDate;
    private String statusCategory;
    private String overallStatus;
    private String priority;
    private String detailedReport;
    private String recommendations;
    private String createdBy;
    private LocalDateTime createdAt;
}
