package com.Controllers.ServiceLayer;

import java.util.List;

import com.Controllers.Model.AadharInfo;

public interface AadharService 
{
	public void storeInfo(AadharInfo aF);
	
	public List<AadharInfo> show();
	
	public AadharInfo updateDataSpecific(String id);
	
	public void update(AadharInfo aI);
	
	public void delete(String id);
	
	
}
