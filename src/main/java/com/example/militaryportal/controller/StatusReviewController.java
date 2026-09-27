package com.example.militaryportal.controller;

import com.example.militaryportal.model.StatusReview;
import com.example.militaryportal.repository.StatusReviewRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.time.format.DateTimeParseException;
import java.util.Map;

@Controller
public class StatusReviewController {

    @Autowired
    private StatusReviewRepository statusReviewRepository;

    @GetMapping("/status")
    public String statusPage() {
        return "status";
    }

    @PostMapping("/api/status")
    @ResponseBody
    public Map<String, String> saveStatusReport(
            @RequestBody Map<String, String> data,
            Authentication authentication) {

        try {
            StatusReview report = new StatusReview();

            report.setReportingOfficer(data.get("reportingOfficer"));

            // Parse datetime-local string to LocalDateTime
            String reportDateStr = data.get("reportDate");
            if (reportDateStr != null && !reportDateStr.isEmpty()) {
                try {
                    report.setReportDate(LocalDateTime.parse(reportDateStr));
                } catch (DateTimeParseException e) {
                    return Map.of("status", "error", "message", "Invalid report date format.");
                }
            } else {
                return Map.of("status", "error", "message", "Report date is required.");
            }

            report.setStatusCategory(data.get("statusCategory"));
            report.setOverallStatus(data.get("overallStatus"));
            report.setPriority(data.get("priority"));
            report.setDetailedReport(data.get("detailedReport"));
            report.setRecommendations(data.getOrDefault("recommendations", ""));

            if (authentication != null) {
                report.setCreatedBy(authentication.getName());
            } else {
                report.setCreatedBy("anonymous");
            }

            statusReviewRepository.save(report);

            return Map.of(
                    "status", "success",
                    "message", "Status report submitted successfully!"
            );

        } catch (Exception e) {
            e.printStackTrace();
            return Map.of(
                    "status", "error",
                    "message", "Failed to submit status report."
            );
        }
    }
}
