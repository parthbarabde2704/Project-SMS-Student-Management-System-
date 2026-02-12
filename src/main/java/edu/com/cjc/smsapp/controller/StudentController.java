package edu.com.cjc.smsapp.controller;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import edu.com.cjc.smsapp.model.Student;
import edu.com.cjc.smsapp.service.StudentServiceI;

@Controller
public class StudentController 
{
	@Autowired
	StudentServiceI ss;
	
	@RequestMapping("/")
	public String selectLogin()
	{
		
		return "selectLogin";
	}
	
	@RequestMapping("adminLogin")
	public String adminLogin()
	{
		
		return "adminLogin";
	}
	
	@RequestMapping("login")
	public String adminScreen(@RequestParam("username") String username,@RequestParam("password") String password)
	{
		if(username.equals("admin") && password.equals("admin"))
		{
			return "adminScreen";
		}
		
		return "adminLogin";
	}
	
	@RequestMapping("registerStudent")
	public String registerStudent()
	{
		return "register";
	}
	
	@RequestMapping("saveStudent")
	public String saveStudent(@ModelAttribute Student s)
	{
		ss.saveStudentData(s);
		
		return "adminScreen";
	}
	
	@RequestMapping("viewStudents")
	public String viewStudent(Model m)
	{
		List<Student> data = ss.viewStudentData();
		
		m.addAttribute("data",data);
		
		return "viewStudent";
		
	}
	
	@RequestMapping("adminDashboard")
	public String adminDashBoard()
	{
		
		return "adminScreen";
	}
	
	@RequestMapping("payFees")
	public String payFees(Model model) {
	    List<Student> students = ss.viewStudentData();
	    model.addAttribute("students", students);

	    List<String> batches = students.stream()
	            .map(Student::getBatchNo)
	            .distinct()
	            .toList();

	    model.addAttribute("batches", batches);
	    return "payFeesAdmin";
	}

	
	@RequestMapping("processFees")
	public String processFees(@RequestParam("id") int id,@RequestParam("amount") double amount,Model m)
	{
		ss.addFees(id,amount);
		
		List<Student> list = ss.viewStudentData();
		
		m.addAttribute("data",list);
		
		return "viewStudent";
		
	}
	
	@RequestMapping("deleteStudent")
	public String deleteStudent(Model m)
	{
		List<Student> students = ss.viewStudentData();
	    m.addAttribute("students", students);

	    List<String> batches = students.stream()
	            .map(Student::getBatchNo)
	            .distinct()
	            .toList();

	    m.addAttribute("batches", batches);
	    
	    return "deleteStudent";
	}
	
	@RequestMapping("processDelete")
	public String deleteStudent(@RequestParam("id") int id, Model m)
	{
		ss.deleteStudentbyId(id);
		
		List<Student> list = ss.viewStudentData();
		
		m.addAttribute("data",list);
		
		return "viewStudent";
		
	}
	
	@RequestMapping("checkEmail")
    @ResponseBody
    public String checkEmail(@RequestParam("email") String email) 
	{
		boolean isexist = ss.existsByEmail(email);
		
        return isexist ? "exists" : "available";
    }
	
	@RequestMapping("shiftBatch")
	public String shiftBatch(Model m)
	{
		 List<Student> students = ss.viewStudentData();
		 
		 m.addAttribute("students",students);
		 
		 List<String> batches = students.stream()
		            .map(Student::getBatchNo)
		            .distinct()
		            .toList();

		    m.addAttribute("batches", batches);
		
		return "shiftBatch";
	}
	
	@RequestMapping("processShiftBatch")
	public String processShiftBatch(@RequestParam("studentId") int id,@RequestParam("newBatch") String batchNo,Model m)
	{
		ss.shiftStudentBatch(id,batchNo);
		
		List<Student> data = ss.viewStudentData();
		
		m.addAttribute("data",data);
		
		return "viewStudent";
		
	}
}
