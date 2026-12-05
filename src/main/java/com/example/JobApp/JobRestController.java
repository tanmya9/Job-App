package com.example.JobApp;

import com.example.JobApp.model.JobPost;
import com.example.JobApp.service.JobService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
public class JobRestController {

    @Autowired
    private JobService service;

    @GetMapping("/")
    public String home(){
        return "home";
    }

    @PostMapping ("jobPost")
    public String addJob(@RequestBody JobPost jobPost){

        return service.addjob(jobPost);
    }

    @PostMapping ("handleForm")
//    Here spring automatically creates an object of JobPost, set user values against all input fields and binds the data in the object
    public String handleForm(JobPost jobPost){ //DTO - data transfer objects - they're getting transferred between different layers
        service.addJob(jobPost);
        return "success";
    }

    @GetMapping("viewalljobs")
    public String viewAllJobs(Model model){
        List<JobPost> jobs = service.getAllJobs(); //gives list of all jobs
        model.addAttribute("jobPosts", jobs); //attribute_name - name of variable to access data in JSP, value-
        return "viewalljobs";
    }

    @GetMapping("contact")
    public String contact(){
        return "contact";
    }
}
