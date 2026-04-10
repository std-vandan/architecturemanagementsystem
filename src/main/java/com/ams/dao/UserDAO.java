package com.ams.dao;

import com.ams.model.User;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import jakarta.servlet.*;


@Repository
public class UserDAO {
	@Autowired
    private JdbcTemplate jdbcTemplate;

    // VERY IMPORTANT
    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public boolean register(User user) {

        String sql = "INSERT INTO users(name,email,password) VALUES(?,?,?)";

        int result = jdbcTemplate.update(sql,
                user.getName(),
                user.getEmail(),
                user.getPassword());

        return result > 0;
    }

    public User login(String email, String password) {

        String sql = "SELECT * FROM users WHERE email=? AND password=?";

        try {
            return jdbcTemplate.queryForObject(sql,
                    (rs, rowNum) -> {
                        User user = new User();
                        user.setId(rs.getInt("id"));
                        user.setName(rs.getString("name"));
                        user.setEmail(rs.getString("email"));
                        return user;
                    },
                    email, password   
            );
        } catch (Exception e) {
            return null; 
        }
    }
    public void updatePassword(String email, String password){

        String sql = "UPDATE users SET password=? WHERE email=?";

        jdbcTemplate.update(sql, password, email);
    }
}