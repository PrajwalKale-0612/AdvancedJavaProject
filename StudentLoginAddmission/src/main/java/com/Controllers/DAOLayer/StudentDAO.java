package com.Controllers.DAOLayer;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.data.mongodb.core.query.Criteria;
import org.springframework.data.mongodb.core.query.Query;
import org.springframework.data.mongodb.core.query.Update;

import com.Controllers.Model.StudentData; 
import com.Controllers.ServiceLayer.StudentService;
import com.mongodb.client.result.UpdateResult;

public class StudentDAO implements StudentService 
{

	@Autowired
	MongoTemplate m1;
	
	public void setM1(MongoTemplate m1) 
	{
		this.m1 = m1;
	}

	public StudentData checkDuplicate(String sEmail)
	{
		Query q=new Query();
		q.addCriteria(Criteria.where("sEmail").is(sEmail));
		
		 StudentData data = m1.findOne(q, StudentData.class);
		 
		 return data; 
	}
	@Override
	public void insertInDb(StudentData sD) 
	{
//		Query q=new Query();
//		q.addCriteria(Criteria.where("sEmail").is(sD.getsEmail()));
//		
//		 StudentData data = m1.findOne(q, StudentData.class);
		m1.insert(sD);
	}

	@Override
	public List<StudentData> displayData() 
	{
		List<StudentData>l1=m1.findAll(StudentData.class);
		return l1;
	}

	@Override
	public StudentData updateData(String id) 
	{
		StudentData sD=m1.findById(id,StudentData.class);
		return sD;
	}

	@Override
	public void updateNew(StudentData sD) 
	{
		Query q = new Query(Criteria.where("id").is(sD.getId()));

	    Update u = new Update();

	    u.set("sName", sD.getsName());
	    u.set("sEmail", sD.getsEmail());
	    u.set("sPass", sD.getsPass());
	    u.set("sMob", sD.getsMob());
	    u.set("sCourse", sD.getsCourse());
	    
	    m1.updateFirst(q, u, StudentData.class);
	}

	@Override
	public void deleteData(String id) 
	{
		Query q=new Query(Criteria.where("id").is(id));
		m1.remove(q,StudentData.class);
	}

	@Override
	public void resetPass(String sEmail, String sPass) 
	{
		Query q=new Query(Criteria.where("sEmail").is(sEmail));
		
		    Update u = new Update();
		    u.set("sPass", sPass);

		    m1.updateFirst(q, u, StudentData.class);
		
	}

}
