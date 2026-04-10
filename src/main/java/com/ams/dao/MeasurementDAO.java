package com.ams.dao;

import com.ams.model.Measurement;
import java.util.List;


import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;



public class MeasurementDAO {


    private JdbcTemplate jdbcTemplate;
    
    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public void saveFile(Measurement m){

    	String sql="INSERT INTO measurement(project_id,file_name,file_type,batch_id,upload_date) VALUES(?,?,?,?,?)";

    	jdbcTemplate.update(sql,
    	    m.getProjectId(),
    	    m.getFileName(),
    	    m.getFileType(),
    	    m.getBatchId(),
    	    m.getUploadDate());
    }

    public List<Measurement> getFiles(int projectId){

        String sql="SELECT * FROM measurement WHERE project_id=?";

        return jdbcTemplate.query(
                sql,
                new BeanPropertyRowMapper<>(Measurement.class),
                projectId
        );
    }

    public void deleteFile(int id){

        String sql="DELETE FROM measurement WHERE id=?";

        jdbcTemplate.update(sql,id);
    }

}