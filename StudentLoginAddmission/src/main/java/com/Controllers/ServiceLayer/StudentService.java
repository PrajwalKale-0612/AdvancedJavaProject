package com.Controllers.ServiceLayer;

import java.util.List;

import com.Controllers.Model.StudentData;

public interface StudentService 
{
	public void insertInDb(StudentData sD);
	
	public StudentData checkDuplicate(String sEmail);
	
	public List<StudentData> displayData();
	
	public StudentData updateData(String id);
	
	public void updateNew(StudentData sD);
	
	public void deleteData(String id);
	
	public void resetPass(String sEmail,String sPass);
}

