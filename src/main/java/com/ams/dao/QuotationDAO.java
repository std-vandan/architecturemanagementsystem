package com.ams.dao;

import com.ams.model.Quotation;
import java.util.List;

import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

@Repository
public class QuotationDAO {

    private JdbcTemplate jdbcTemplate;

    public void setJdbcTemplate(JdbcTemplate jdbcTemplate){
        this.jdbcTemplate = jdbcTemplate;
    }

    // SAVE QUOTATION
    public void saveQuotation(Quotation q){

    	String sql = "INSERT INTO quotation(project_id,file_name,amount,upload_date) VALUES(?,?,?,?)";

    	jdbcTemplate.update(sql,
    	        q.getProjectId(),
    	        q.getFileName(),
    	        q.getAmount(),
    	        q.getUploadDate());
    }


    // GET FILES BY PROJECT
    public List<Quotation> getFiles(int projectId){

        String sql = "SELECT * FROM quotation WHERE project_id=?";

        return jdbcTemplate.query(sql,
                new BeanPropertyRowMapper<>(Quotation.class),
                projectId);
    }

 // GET ALL QUOTATIONS
    public List<Quotation> getAllQuotations(){

        String sql = "SELECT * FROM quotation";

        return jdbcTemplate.query(sql,
                new BeanPropertyRowMapper<>(Quotation.class));
    }



    // DELETE QUOTATION
    public void deleteQuotation(int id){

        String sql = "DELETE FROM quotation WHERE id=?";

        jdbcTemplate.update(sql,id);
    }
}