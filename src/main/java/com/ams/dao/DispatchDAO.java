package com.ams.dao;

import com.ams.model.Dispatch;
import com.ams.model.Purchase;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class DispatchDAO {
	
    private JdbcTemplate jdbcTemplate;

    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public void saveDispatch(Dispatch d){

    	String sql="INSERT INTO dispatch(project_id,file_name,freight,batch_id,upload_date) VALUES(?,?,?,?,?)";

    	jdbcTemplate.update(sql,
    	        d.getProjectId(),
    	        d.getFileName(),
    	        d.getFreight(),
    	        d.getBatchId(),
    	        d.getUploadDate()
    	);
    }

    public List<Dispatch> getFiles(int projectId){

        String sql="SELECT * FROM dispatch WHERE project_id=?";

        return jdbcTemplate.query(
                sql,
                new BeanPropertyRowMapper<>(Dispatch.class),
                projectId
        );
    }

    public void deleteDispatch(int id){

        String sql = "DELETE FROM dispatch WHERE id=?";

        jdbcTemplate.update(sql, id);
    }
}