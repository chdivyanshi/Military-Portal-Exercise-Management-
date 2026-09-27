package com.example.militaryportal.repository;

import com.example.militaryportal.model.ExerciseConfig;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class ExerciseConfigRepository {
    @Autowired
    private JdbcTemplate jdbc;

    public void save(ExerciseConfig ex) {
        jdbc.update(
                "INSERT INTO exercise_configs (name, duration, description, type, max_participants, difficulty, created_by) VALUES (?, ?, ?, ?, ?, ?, ?)",
                ex.getName(), ex.getDuration(), ex.getDescription(), ex.getType(), ex.getMaxParticipants(), ex.getDifficulty(), ex.getCreatedBy()
        );
    }

    public List<ExerciseConfig> findAll() {
        return jdbc.query(
                "SELECT * FROM exercise_configs ORDER BY created_at DESC",
                BeanPropertyRowMapper.newInstance(ExerciseConfig.class)
        );
    }
}
