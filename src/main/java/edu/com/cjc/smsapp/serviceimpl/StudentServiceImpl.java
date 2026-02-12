package edu.com.cjc.smsapp.serviceimpl;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.bind.annotation.RequestParam;

import edu.com.cjc.smsapp.model.Student;
import edu.com.cjc.smsapp.repositery.StudentRepository;
import edu.com.cjc.smsapp.service.StudentServiceI;

@Service
public class StudentServiceImpl implements StudentServiceI
{
	@Autowired
	StudentRepository sr;

	@Override
	public void saveStudentData(Student s) 
	{
		sr.save(s);
		
	}

	@Override
	public List<Student> viewStudentData() {
		
		List<Student> data = sr.findAll();
		
		return data;
	}

	@Override
	public void addFees(int id, double amount) 
	{
		Student s = sr.findById(id).get(); 
		
		double updated = s.getFeesPaid()+amount;
		
		s.setFeesPaid(updated);
		
		sr.save(s);
		
	}

	@Override
	public void deleteStudentbyId(int id)
	{
		sr.deleteById(id);		
	}

	@Override
	public boolean existsByEmail(String email) {
		
		boolean existsByEmail = sr.existsByEmail(email);
		
		return existsByEmail;
	}

	@Override
	public void shiftStudentBatch(int id, String batchNo) 
	{
		Student s = sr.findById(id).get();
		
		s.setBatchNo(batchNo);
		
		sr.save(s);
		
	}

	

}
