package com.ams.dao;

import com.ams.model.Project;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

public class ProjectDAO {
	@Autowired
    private JdbcTemplate jdbcTemplate;

    public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // ADD PROJECT
    public void addProject(Project project) {

    	String sql = "INSERT INTO projects(" +
    			"project_name,manager,client,start_date,end_date,status," +
    			"architect_name,company_name,architect_phone,architect_email," +
    			"installation_start_date,installation_end_date,installation_status," +
    			"installer_name,installer_company,installer_phone,installer_email,client_email" +
    			") VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

    	jdbcTemplate.update(sql,
    	        project.getProjectName(),
    	        project.getManager(),
    	        project.getClient(),
    	        project.getStartDate(),
    	        project.getEndDate(),
    	        project.getStatus(),
    	        project.getArchitectName(),
    	        project.getCompanyName(),
    	        project.getArchitectPhone(),
    	        project.getArchitectEmail(),

    	        project.getInstallationStartDate(),
    	        project.getInstallationEndDate(),
    	        project.getInstallationStatus(),
    	        project.getInstallerName(),
    	        project.getInstallerCompany(),
    	        project.getInstallerPhone(),
    	        project.getInstallerEmail(),
    	        project.getClientEmail()
    	);
    }

    // GET ALL PROJECTS
    public List<Project> getAllProjects() {

        String sql = "SELECT * FROM projects";

        return jdbcTemplate.query(sql, new RowMapper<Project>() {

            @Override
            public Project mapRow(ResultSet rs, int rowNum) throws SQLException {

                Project p = new Project();

                p.setId(rs.getInt("id"));
                p.setProjectName(rs.getString("project_name"));
                p.setManager(rs.getString("manager"));
                p.setClient(rs.getString("client"));
                p.setStartDate(rs.getString("start_date"));
                p.setEndDate(rs.getString("end_date"));
                p.setStatus(rs.getString("status"));

                p.setArchitectName(rs.getString("architect_name"));
                p.setCompanyName(rs.getString("company_name"));
                p.setArchitectPhone(rs.getString("architect_phone"));
                p.setArchitectEmail(rs.getString("architect_email"));
                
                p.setInstallationStartDate(rs.getString("installation_start_date"));
                p.setInstallationEndDate(rs.getString("installation_end_date"));
                p.setInstallationStatus(rs.getString("installation_status"));

                p.setInstallerName(rs.getString("installer_name"));
                p.setInstallerCompany(rs.getString("installer_company"));
                p.setInstallerPhone(rs.getString("installer_phone"));
                p.setInstallerEmail(rs.getString("installer_email"));
                p.setClientEmail(rs.getString("client_email"));;

                return p;
            }
        });
    }

    // GET PROJECT BY ID
    public Project getProjectById(int id) {

        String sql = "SELECT * FROM projects WHERE id=?";

        try {
            return jdbcTemplate.queryForObject(sql,
                    (rs, rowNum) -> {

                        Project p = new Project();

                        p.setId(rs.getInt("id"));
                        p.setProjectName(rs.getString("project_name"));
                        p.setManager(rs.getString("manager"));
                        p.setClient(rs.getString("client"));
                        p.setStartDate(rs.getString("start_date"));
                        p.setEndDate(rs.getString("end_date"));
                        p.setStatus(rs.getString("status"));

                        p.setArchitectName(rs.getString("architect_name"));
                        p.setCompanyName(rs.getString("company_name"));
                        p.setArchitectPhone(rs.getString("architect_phone"));
                        p.setArchitectEmail(rs.getString("architect_email"));

                        p.setInstallationStartDate(rs.getString("installation_start_date"));
                        p.setInstallationEndDate(rs.getString("installation_end_date"));
                        p.setInstallationStatus(rs.getString("installation_status"));

                        p.setInstallerName(rs.getString("installer_name"));
                        p.setInstallerCompany(rs.getString("installer_company"));
                        p.setInstallerPhone(rs.getString("installer_phone"));
                        p.setInstallerEmail(rs.getString("installer_email"));
                        p.setClientEmail(rs.getString("client_email"));

                        return p;
                    },
                    id   // ✅ no Object[] warning
            );
        } catch (Exception e) {
            return null; // safe fallback
        }
    }

    // UPDATE PROJECT
    public void updateProject(Project p) {

        String sql = "UPDATE projects SET project_name=?, manager=?, client=?, start_date=?, end_date=?, status=?, architect_name=?, company_name=?, architect_phone=?, architect_email=? , installation_start_date=? , installation_end_date=?, installation_status=?, installer_name=? , installer_company=? ,installer_phone=?,installer_email=?,client_email=?  WHERE id=?";

        jdbcTemplate.update(sql,
                p.getProjectName(),
                p.getManager(),
                p.getClient(),
                p.getStartDate(),
                p.getEndDate(),
                p.getStatus(),
                p.getArchitectName(),
                p.getCompanyName(),
                p.getArchitectPhone(),
                p.getArchitectEmail(),
                p.getInstallationStartDate(),
                p.getInstallationEndDate(),
                p.getInstallationStatus(),
                p.getInstallerName(),
                p.getInstallerCompany(),
                p.getInstallerPhone(),
                p.getInstallerEmail(),
                p.getClientEmail(),
                p.getId());
        		
    }
    
    public void updateInstallationStatus(int projectId,String status){

        String sql="UPDATE projects SET installation_status=? WHERE id=?";

        jdbcTemplate.update(sql,status,projectId);
    }
    
    public void updateProjectStatus(int projectId,String status){

        String sql="UPDATE projects SET status=? WHERE id=?";

        jdbcTemplate.update(sql,status,projectId);
    }

    // DELETE PROJECT
    public void deleteProject(int id) {

        String sql = "DELETE FROM projects WHERE id=?";

        jdbcTemplate.update(sql, id);
    }
}