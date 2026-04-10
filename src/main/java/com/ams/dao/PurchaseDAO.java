package com.ams.dao;

import com.ams.model.Measurement;
import com.ams.model.Purchase;
import java.util.List;

import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;

public class PurchaseDAO {

    private JdbcTemplate jdbcTemplate;

    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    public void savePurchase(Purchase p){

    	String sql = "INSERT INTO purchase(project_id,file_name,upload_date) VALUES(?,?,?)";

    	jdbcTemplate.update(sql,
    	    p.getProjectId(),
    	    p.getFileName(),
    	    p.getUploadDate()
    	);
    }

    public List<Purchase> getFiles(int projectId){

        String sql = "SELECT * FROM purchase WHERE project_id=?";

        return jdbcTemplate.query(sql, (rs, rowNum) -> {

            Purchase p = new Purchase();
            p.setId(rs.getInt("id"));
            p.setProjectId(rs.getInt("project_id"));
            p.setFileName(rs.getString("file_name"));
            p.setUploadDate(rs.getString("upload_date"));

            return p;

        }, projectId);
    }

    public void deleteFile(int id){

        String sql="DELETE FROM purchase WHERE id=?";

        jdbcTemplate.update(sql,id);
    }

}