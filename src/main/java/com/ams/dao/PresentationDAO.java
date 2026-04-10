package com.ams.dao;

import com.ams.model.Presentation;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PresentationDAO {

    private JdbcTemplate jdbcTemplate;

    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public void uploadPresentation(Presentation p) {

        String sql = "INSERT INTO presentation(project_id,file_name,upload_date) VALUES(?,?,?)";

        jdbcTemplate.update(sql,
                p.getProjectId(),
                p.getFileName(),
                p.getUploadDate());
    }

    public List<Presentation> getPresentation(int projectId) {

        String sql = "SELECT * FROM presentation WHERE project_id=?";

        return jdbcTemplate.query(sql,
                (rs, rowNum) -> {

                    Presentation p = new Presentation();

                    p.setId(rs.getInt("id"));
                    p.setProjectId(rs.getInt("project_id"));
                    p.setFileName(rs.getString("file_name"));
                    p.setUploadDate(rs.getString("upload_date"));

                    return p;
                },
                projectId   // ✅ no Object[] warning
        );
    }
    public void deletePresentation(int id){

        String sql="DELETE FROM presentation WHERE id=?";

        jdbcTemplate.update(sql,id);
    }
}