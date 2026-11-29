
# JobApp - Job Portal

A simple Job Portal application built using Java and Spring Boot. This project demonstrates the basics of Spring MVC, dependency injection, and the MVC architecture.

## Features

- View the home page
- Add new job posts through a form
- View all available job posts
- Handle form submissions using Spring MVC
- Store job posts in an in-memory ArrayList

## Technologies Used

- Java
- Spring Boot
- Spring MVC
- JSP
- HTML
- CSS
- Maven

## Project Structure

```text
JobApp/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/JobApp/
│       │       ├── controller/
│       │       │   └── JobController.java
│       │       ├── model/
│       │       │   └── JobPost.java
│       │       ├── service/
│       │       │   └── JobService.java
│       │       └── repo/
│       │            └── JobRepo.java
│       └── webapp/
│           └── views/
│               ├── home.jsp
│               ├── addjob.jsp
│               ├── success.jsp
│               └── viewalljobs.jsp
├── pom.xml
└── README.md
```

## Application Flow

The application follows the MVC architecture:

```text
User
  |
  v
JobController
  |
  v
JobService
  |
  v
JobRepo
  |
  v
ArrayList<JobPost>
```

- **Controller:** Handles HTTP requests and returns views.
- **Service:** Handles application logic and communicates with the repository.
- **Repository:** Stores and retrieves job posts.
- **Model:** Represents the details of a job post.

## How to Run

1. Clone this repository:

   ```bash
   git clone https://github.com/tanmya9/Job-App.git
   ```

2. Open the project in IntelliJ IDEA or your preferred Java IDE.

3. Make sure Java and Maven are installed.

4. Run the Spring Boot application from the main application class.

5. Open your browser and visit:

   ```text
   http://localhost:8080/
   ```

## Important Note

Currently, job posts are stored in an in-memory `ArrayList`.

This means:
- Newly added job posts are available while the application is running.
- Data is not permanently stored.
- Newly added job posts will be lost when the application restarts.

## Learning Objectives

This project helps in understanding:

- Spring MVC
- Controller, Service, and Repository layers
- Dependency Injection
- Spring annotations
- GET and POST requests
- Form data binding
- Passing data from Controller to JSP using Model
- Basic CRUD concepts

## Future Improvements

- Add database integration using MySQL
- Implement update and delete functionality
- Add job search functionality
- Add user authentication
- Implement pagination

---

**Author:** Tanmya Srivastava
