package com.Controllers.Model;


import org.springframework.data.annotation.Id;
import org.springframework.data.mongodb.core.mapping.Document;

@Document(collection = "StudentDataStore")
public class StudentData 
{
	@Id
	private String id;
	
	public String getId() 
	{
		return id;
	}
	public void setId(String id) 
	{
		this.id = id;
	}
	private String sName;
	private String sEmail;
	private String sPass;
	private String sMob;
	private String sCourse;
	
	public static String validateFunc(StudentData sD)
	{
	    if(sD.sName == null || sD.sName.trim().isEmpty() || 
	       !sD.sName.matches("[a-zA-Z ]+"))
	    {
	        return "Please Enter Valid Student Name";
	    }

	    else if(sD.sEmail == null || sD.sEmail.trim().isEmpty() || 
	            !sD.sEmail.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$"))
	    {
	        return "Please Enter Valid Student Email";
	    }

	    else if(sD.sPass == null || sD.sPass.trim().isEmpty() || 
	            sD.sPass.length() < 7 || sD.sPass.length() > 20)
	    {
	        return "Password Must be Between 7 To 20 Characters";
	    }

	    else if(sD.sMob == null || sD.sMob.trim().isEmpty() || 
	            !sD.sMob.matches("[0-9]{10}"))
	    {
	        return "Please Enter Valid 10 Digit Mobile Number";
	    }

	    else if(sD.sCourse == null || sD.sCourse.trim().isEmpty())
	    {
	        return "Please Select Student Course";
	    }

	    return "valid";
	}
	
	public String getsName() 
	{
		return sName;
	}
	public void setsName(String sName) 
	{
		this.sName = sName;
	}
	public String getsEmail() 
	{
		return sEmail;
	}
	public void setsEmail(String sEmail) 
	{
		this.sEmail = sEmail;
	}
	public String getsPass() 
	{
		return sPass;
	}
	public void setsPass(String sPass) 
	{
		this.sPass = sPass;
	}
	public String getsMob() 
	{
		return sMob;
	}
	public void setsMob(String sMob) 
	{
		this.sMob = sMob;
	}
	public String getsCourse() 
	{
		return sCourse;
	}
	public void setsCourse(String sCourse) 
	{
		this.sCourse = sCourse;
	}
	
	
	@Override
	public String toString() 
	{
		return "StudentData [sName=" + sName + ", sEmail=" + sEmail + ", sPass=" + sPass + ", sMob=" + sMob
				+ ", sCourse=" + sCourse + "]";
	}
	
	
	
	
}
