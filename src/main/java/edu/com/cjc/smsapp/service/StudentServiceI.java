package edu.com.cjc.smsapp.service;

import java.util.List;

import edu.com.cjc.smsapp.model.Student;

public interface StudentServiceI 
{

	public void saveStudentData(Student s);

	public List<Student> viewStudentData();

	public void addFees(int id, double amount);

	public void deleteStudentbyId(int id);

	public boolean existsByEmail(String email);

	public void shiftStudentBatch(int id, String batchNo);

	

}
