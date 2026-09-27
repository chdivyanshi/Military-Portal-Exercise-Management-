package com.example.militaryportal.repository;

import com.example.militaryportal.model.StatusReview;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class StatusReviewRepository {

    @Autowired
    private JdbcTemplate jdbc;

    public void save(StatusReview statusReview) {
        String sql = """
            INSERT INTO status_review (
                reporting_officer,
                report_date,
                status_category,
                overall_status,
                priority,
                detailed_report,
                recommendations,
                created_by
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            """;

        jdbc.update(
            sql,
            statusReview.getReportingOfficer(),
            statusReview.getReportDate(),
            statusReview.getStatusCategory(),
            statusReview.getOverallStatus(),
            statusReview.getPriority(),
            statusReview.getDetailedReport(),
            statusReview.getRecommendations(),
            statusReview.getCreatedBy()
        );
    }
}
