package com.Controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import com.Controllers.Model.AadharInfo;
import com.Controllers.ServiceLayer.AadharService;

@Controller
public class AadharFormController 
{
	@RequestMapping("/AadharForm")
	public String aForm()
	{
		return "AadharForm";
	}
	
	

	
	@Autowired
	AadharService aS;
	
	@RequestMapping("/saveApplication")
	public String savData(@ModelAttribute AadharInfo aF,Model m,Model m2)
	{
		aS.storeInfo(aF);
		m.addAttribute("temp","Data Successfully Inserted");
		m2.addAttribute("temp2","AadharForm");
		return "Msg";
	}
	
	@RequestMapping("/displayData")
	public String display(Model m)
	{
		List<AadharInfo>l1=aS.show();
		System.out.println(l1);
		m.addAttribute("temp",l1);
		return "ShowData"; 
	}
	
	
	@RequestMapping("/edit-aadhar/{id}")
	public String updateData(@PathVariable("id")String s,Model m)
	{
		AadharInfo aI=aS.updateDataSpecific(s);
		System.out.println(aI);
		m.addAttribute("temp",aI);
		return "UpdatePage";
	}
	
	@RequestMapping("/saveUpdateApplication")
	public String updateAfter(@ModelAttribute AadharInfo aI,Model m,Model m2)
	{
		aS.update(aI);
		m.addAttribute("temp","Update Succesfully");
		m2.addAttribute("temp2","displayData");
		return "Msg";
	}
	
	
	@RequestMapping("/delete-aadhar/{id}")
	public String deleteAfter(@PathVariable("id")String id)
	{
		aS.delete(id);
//		m.addAttribute("temp","deleted Succesfully");
//		m2.addAttribute("temp2","displayData");
		return "redirect:/displayData";
	}
	
}
