package com.Controllers;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.Controllers.Model.StudentData;
import com.Controllers.ServiceLayer.StudentService;

@Controller
public class StudentController 
{
	@RequestMapping("/student-addmission")
	public String studentAdd()
	{
		return "StudentAddmission";
	}
	
	@Autowired
	StudentService ss;
	
	@RequestMapping("/RegisterStudent")
	public String studentReg(@ModelAttribute StudentData sD,Model m)
	{
		
		String vD=StudentData.validateFunc(sD);
		
		System.out.println(vD);
		if(vD.equals("valid"))
		{
			
			StudentData s1=ss.checkDuplicate(sD.getsEmail());
			if(s1==null)
			{
				ss.insertInDb(sD);
				Map<String,String> mp=new HashMap<>();
				mp.put("temp", "Add Successfully");
				mp.put("temp1", "display-student");
				m.addAllAttributes(mp);
				return "Msg";
			}else
			{
				return "EmailVerify";
			}	
		}
		
		return "redirect:/student-addmission";
	}
	
	@RequestMapping("/display-student")
	public String show(Model m)
	{
		List<StudentData> l1=ss.displayData();
		m.addAttribute("temp",l1);
		return "ShowData";
	}
	
	
	@RequestMapping("/edit-student/{id}")
	public String editRoute(@PathVariable("id") String id,Model m)
	{
		StudentData sD=ss.updateData(id);
		m.addAttribute("temp",sD);
		return "UpdateStudent";
	}
	
	@RequestMapping("/updateStudentData")
	public String editBefore(@ModelAttribute StudentData sD,Model m)
	{
		ss.updateNew(sD);
		Map<String,String> mp=new HashMap<>();
		mp.put("temp", "Update and Add Successfully");
		mp.put("temp1", "display-student");
		m.addAllAttributes(mp);
		return "Msg";
	}
	
	
	@RequestMapping("/delete-student/{id}")
	public String deleteRoute(@PathVariable("id") String id,Model m)
	{
		ss.deleteData(id);
		Map<String,String> mp=new HashMap<>();
		mp.put("temp", "Delete Successfully");
		mp.put("temp1", "/StudentLoginAddmission/display-student");
		m.addAllAttributes(mp); 
		return "Msg"; 
	}
	
	@RequestMapping("/student-login")
	public String sLogin()
	{
		return "StudentLogin";
	}
	
	@RequestMapping("/forget-password")
	public String forgetPass()
	{
		return "ForgetPassword";
	}
	
	@RequestMapping("/resetPassword")
	public String resetPass(@RequestParam("sEmail")String sEmail,@RequestParam("nPass")String sPass,@RequestParam("cPass")String cPass,Model m)
	{
		Map<String,String> mp=new HashMap<>();
 
		if(sEmail==null || sEmail.trim().isEmpty() || !sEmail.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$"))
		{
			mp.put("temp", "Please Enter Email or valid Email");
			mp.put("temp1", "ForgetPassword");
			m.addAllAttributes(mp);
	        return "Msg";
		}
		else if(sPass.length()<7  || sPass.length()>20)
		{
			mp.put("temp", "Please Enter valid Password");
			mp.put("temp1", "ForgetPassword");
			m.addAllAttributes(mp);
	        return "Msg";
		}
		else if(!sPass.equals(cPass))
		{
			mp.put("temp", "Please Enter both Password same");
			mp.put("temp1", "ForgetPassword");
			m.addAllAttributes(mp);
	        return "Msg";
		}
		
		StudentData s1=ss.checkDuplicate(sEmail);
		
		if(s1==null)
		{
			mp.put("temp", "Email Not Found");
			mp.put("temp1", "ForgetPassword");
			m.addAllAttributes(mp);
		     return "Msg";
		}
		else
		{
			ss.resetPass(sEmail, sPass);
			mp.put("temp", "Passowrd Update Successfully");
			mp.put("temp1", "student-login");
			m.addAllAttributes(mp);
			return "Msg";
		}
    }
	
	
	@RequestMapping("/student-dashboard")
	public String studentDash(@RequestParam("sEmail") String sEmail,@RequestParam("sPass")String sPass,Model m,HttpSession hs)
	{
		StudentData s1=ss.checkDuplicate(sEmail);
		Map<String,String> mp=new HashMap<>();
		if(s1!=null && s1.getsPass().equals(sPass))
		{
			hs.setAttribute("s", s1.getsName());
			return "StudentDashBoard";
		}
		
		mp.put("temp", "Please check enterd data like Pass and email");
		mp.put("temp1", "student-login");
		m.addAllAttributes(mp);
		return "Msg";
	}
	
	@RequestMapping("/logout")
	public String logout(HttpSession hs)
	{
		hs.invalidate();
		return "redirect:/student-login";
	}
	
	
	
	@RequestMapping("/StudentDashboard")
	public String studentDashB(HttpSession hs)
	{
	    if(hs.getAttribute("s") == null)
	    {
	        return "redirect:/student-login";
	    }
	    return "StudentDashBoard";
	}
	
	
	
}
