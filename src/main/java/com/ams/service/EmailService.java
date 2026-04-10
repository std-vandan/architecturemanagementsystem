package com.ams.service;

import com.ams.model.Project;

public interface EmailService {
	void sendProjectEmail(String to, Project project);
	void sendInstallationCompleteEmail(String to, Project project);
}