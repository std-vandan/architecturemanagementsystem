package com.ams.dao;

import com.ams.model.Installation;
import java.util.List;

import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;

public class InstallationDAO {

    private JdbcTemplate jdbcTemplate;

    public void setJdbcTemplate(JdbcTemplate jdbcTemplate){
        this.jdbcTemplate = jdbcTemplate;
    }

    public void saveInstallation(Installation i){

        String sql="INSERT INTO installation(project_id,start_date,end_date,status,notes,file_name,batch_id,upload_date) VALUES(?,?,?,?,?,?,?,?)";

        jdbcTemplate.update(sql,
                i.getProjectId(),
                i.getStartDate(),
                i.getEndDate(),
                i.getStatus(),
                i.getNotes(),
                i.getFileName(),
                i.getBatchId(),
                i.getUploadDate()   // 🔥 NEW
        );
    }

    public List<Installation> getFiles(int projectId){

        String sql="SELECT * FROM installation WHERE project_id=?";

        return jdbcTemplate.query(
                sql,
                new BeanPropertyRowMapper<>(Installation.class),
                projectId
        );
    }
    public List<Installation> getAllInstallations(){

        String sql = "SELECT * FROM installation ORDER BY id DESC";

        return jdbcTemplate.query(
            sql,
            new BeanPropertyRowMapper<>(Installation.class)
        );
    }
    public List<Installation> getByProjectId(int projectId){

        String sql = "SELECT * FROM installation WHERE project_id=? ORDER BY id DESC";

        return jdbcTemplate.query(
            sql,
            new BeanPropertyRowMapper<>(Installation.class),
            projectId
        );
    }

    public void deleteById(int id){

        String sql = "DELETE FROM installation WHERE id=?";
        jdbcTemplate.update(sql, id);
    }
    
    public void deleteByProjectId(int projectId){

        String sql = "DELETE FROM installation WHERE project_id=?";
        jdbcTemplate.update(sql, projectId);
    }
}