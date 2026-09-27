package com.example.militaryportal.repository;

import com.example.militaryportal.model.GameConfig;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class GameConfigRepository {

    @Autowired
    private JdbcTemplate jdbc;

    public void save(GameConfig gameConfig) {
        String sql = """
            INSERT INTO game_configs (
                game_name, game_type, scenario, max_players,
                difficulty_level, duration, created_by
            ) VALUES (?, ?, ?, ?, ?, ?, ?)
            """;

        jdbc.update(
            sql,
            gameConfig.getGameName(),
            gameConfig.getGameType(),
            gameConfig.getScenario(),
            gameConfig.getMaxPlayers(),
            gameConfig.getDifficultyLevel(),
            gameConfig.getDuration(),
            gameConfig.getCreatedBy()
        );
    }

    public List<GameConfig> findAll() {
        return jdbc.query(
            "SELECT * FROM game_configs ORDER BY created_at DESC",
            BeanPropertyRowMapper.newInstance(GameConfig.class)
        );
    }
}
