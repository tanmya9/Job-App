package com.example.JobApp.service;
import com.example.JobApp.model.JobPost;
import com.example.JobApp.repo.JobRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class JobService {

    @Autowired
    private JobRepo repo;
    public void addJob(JobPost jobPost){ //to add data
        repo.addJob(jobPost); //JobPost is actually an object which contains the details of a particular job
    }

    public List<JobPost> getAllJobs(){ //To view data, will return the list of all job posts

        return repo.getAllJobs();
    }

    public String addjob(JobPost jobPost) {
        return repo.addJob(jobPost);
    }
}
