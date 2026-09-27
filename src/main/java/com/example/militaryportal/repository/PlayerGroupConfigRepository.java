package com.example.militaryportal.repository;

import com.example.militaryportal.model.PlayerGroupConfig;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PlayerGroupConfigRepository {

    @Autowired
    private JdbcTemplate jdbc;

    public void save(PlayerGroupConfig groupConfig) {
        String sql = """
            INSERT INTO player_group_configs (
                group_name, group_size, leader, mission_type,
                operational_area, equipment, created_by
            ) VALUES (?, ?, ?, ?, ?, ?, ?)
            """;

        jdbc.update(
            sql,
            groupConfig.getGroupName(),
            groupConfig.getGroupSize(),
            groupConfig.getLeader(),
            groupConfig.getMissionType(),
            groupConfig.getOperationalArea(),
            groupConfig.getEquipment(),
            groupConfig.getCreatedBy()
        );
    }

    public List<PlayerGroupConfig> findAll() {
        return jdbc.query(
            "SELECT * FROM player_group_configs ORDER BY created_at DESC",
            BeanPropertyRowMapper.newInstance(PlayerGroupConfig.class)
        );
    }
}
