package com.example.militaryportal.repository;

import com.example.militaryportal.model.PlayerConfig;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PlayerConfigRepository {

    @Autowired
    private JdbcTemplate jdbc;

    public void save(PlayerConfig pc) {
        String sql = """
            INSERT INTO player_configs (
                player_name, rank, unit, specialization, years_of_service,
                health_status, fitness_level, special_skills, created_by
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            """;

        jdbc.update(
                sql,
                pc.getPlayerName(),
                pc.getRank(),
                pc.getUnit(),
                pc.getSpecialization(),
                pc.getYearsOfService(),
                pc.getHealthStatus(),
                pc.getFitnessLevel(),
                pc.getSpecialSkills(),
                pc.getCreatedBy()
        );
    }

    public List<PlayerConfig> findAll() {
        return jdbc.query(
                "SELECT * FROM player_configs ORDER BY created_at DESC",
                BeanPropertyRowMapper.newInstance(PlayerConfig.class)
        );
    }
}
