//THIS CLASS REPRESENTS THE INFORMATION OF A JOB
package com.example.JobApp.model;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Component
@Entity
public class JobPost {

//    THIS IS THE ACTUAL STRUCTURE/TEMPLATE OF A JOB POST
    @Id
    private int postId;
    private String postProfile;
    private String postDesc;
    private int reqExperience;
    private List <String> postTechStack;
}
