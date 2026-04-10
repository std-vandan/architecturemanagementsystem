package com.ams.dao;

import com.ams.model.Payment;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PaymentDAO {

    private JdbcTemplate jdbcTemplate;

    public void setJdbcTemplate(JdbcTemplate jdbcTemplate){
        this.jdbcTemplate=jdbcTemplate;
    }

    public void savePayment(Payment p){

        String sql="INSERT INTO payment(project_id,client_name,amount,payment_type,payment_date) VALUES(?,?,?,?,?)";

        jdbcTemplate.update(sql,
                p.getProjectId(),
                p.getClientName(),
                p.getAmount(),
                p.getPaymentType(),
                p.getPaymentDate()
        );
    }
    


    public void savePaymentProof(Payment p){

        String sql="INSERT INTO payment(project_id,file_name,payment_type,client_name,payment_date) VALUES(?,?,?,?,?)";

        jdbcTemplate.update(sql,
                p.getProjectId(),
                p.getFileName(),
                p.getPaymentType(),
                p.getClientName(),
                p.getPaymentDate()
        );
    }

    public List<Payment> getPayments(int projectId){

        String sql = "SELECT * FROM payment WHERE project_id=?";

        return jdbcTemplate.query(sql,
                (rs, rowNum) -> {

                    Payment p = new Payment();

                    p.setId(rs.getInt("id"));
                    p.setProjectId(rs.getInt("project_id"));
                    p.setClientName(rs.getString("client_name"));
                    p.setAmount(rs.getDouble("amount"));
                    p.setPaymentType(rs.getString("payment_type"));
                    p.setFileName(rs.getString("file_name"));
                    p.setPaymentDate(rs.getString("payment_date"));

                    return p;
                },
                projectId   // ✅ no Object[] warning
        );
    }

    public void deletePayment(int id){

        String sql = "DELETE FROM payment WHERE id=?";

        jdbcTemplate.update(sql, id);
    }
}