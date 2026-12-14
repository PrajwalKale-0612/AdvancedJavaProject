package com.Controllers.DAOLayer;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.data.mongodb.core.query.Criteria;
import org.springframework.data.mongodb.core.query.Query;
import org.springframework.data.mongodb.core.query.Update;

import com.Controllers.Model.AadharInfo;
import com.Controllers.ServiceLayer.AadharService;

public class AadharDAO implements AadharService 
{

	@Autowired
	MongoTemplate m1;
	
	public void setM1(MongoTemplate m1) 
	{
		this.m1 = m1;
	}

	@Override
	public void storeInfo(AadharInfo aF) 
	{
		m1.insert(aF);
	}

	@Override
	public List<AadharInfo> show() 
	{
		List<AadharInfo> l1=m1.findAll(AadharInfo.class);
		return l1;
	}

	@Override
	public AadharInfo updateDataSpecific(String id) 
	{
		AadharInfo aI=m1.findById(id, AadharInfo.class);
		return aI;
	}

	@Override
	public void update(AadharInfo aF) 
	{
		Query q = new Query(Criteria.where("id").is(aF.getId()));

	    Update u = new Update();

	    u.set("appType", aF.getAppType());
	    u.set("preId", aF.getPreId());
	    u.set("aNumber", aF.getaNumber());
	    u.set("uType", aF.getuType());
	    u.set("fName", aF.getfName());
	    u.set("gender", aF.getGender());
	    u.set("dob", aF.getDob());
	    u.set("dobStatus", aF.getDobStatus());

	    u.set("aCareOf", aF.getaCareOf());
	    u.set("aHouseNo", aF.getaHouseNo());
	    u.set("aStreet", aF.getaStreet());
	    u.set("aLmark", aF.getaLmark());
	    u.set("aArea", aF.getaArea());
	    u.set("aCity", aF.getaCity());
	    u.set("aPostOff", aF.getaPostOff());
	    u.set("aDist", aF.getaDist());
	    u.set("aSDist", aF.getaSDist());
	    u.set("aState", aF.getaState());
	    u.set("aMob", aF.getaMob());
	    u.set("aEmail", aF.getaEmail());
	    u.set("aPin", aF.getaPin());
	    
	    

	    u.set("fDRel", aF.getfDRel());
	    u.set("fDName", aF.getfDName());

	    u.set("verType", aF.getVerType());
	    u.set("dPoi", aF.getdPoi());
	    u.set("dPoa", aF.getdPoa());
	    u.set("dDob", aF.getdDob());
	    u.set("dPor", aF.getdPor());
	    u.set("declaration", aF.getDeclaration());

	    m1.updateFirst(q, u, AadharInfo.class);
		
	}

	@Override
	public void delete(String id) 
	{
		Query q = new Query(Criteria.where("id").is(id));

	    m1.remove(q, AadharInfo.class);
	}
	
	

}
