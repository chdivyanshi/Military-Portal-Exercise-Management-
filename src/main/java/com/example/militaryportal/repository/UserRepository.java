package com.example.militaryportal.repository;

import com.example.militaryportal.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class UserRepository {

    @Autowired
    private JdbcTemplate jdbc;

    public User findByUsername(String username) {
        try {
            String sql = """
                SELECT id, username, password, enabled, role
                FROM users WHERE username = ?
                """;
            return jdbc.queryForObject(sql,
                    BeanPropertyRowMapper.newInstance(User.class), username);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    public void save(User user) {
        String sql = """
            INSERT INTO users (username, password, enabled, role)
            VALUES (?, ?, ?, ?)
            """;
        jdbc.update(sql, user.getUsername(), user.getPassword(),
                user.isEnabled(), user.getRole());
    }

    public boolean existsByUsername(String username) {
        String sql = "SELECT COUNT(*) FROM users WHERE username = ?";
        Integer count = jdbc.queryForObject(sql, Integer.class, username);
        return count != null && count > 0;
    }

    public List<User> findAllUsers() {
        String sql = "SELECT id, username, enabled, role FROM users ORDER BY username";
        return jdbc.query(sql, BeanPropertyRowMapper.newInstance(User.class));
    }

    public void updatePassword(String username, String encodedPassword) {
        String sql = "UPDATE users SET password = ? WHERE username = ?";
        jdbc.update(sql, encodedPassword, username);
    }

}