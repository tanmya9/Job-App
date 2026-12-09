# JobApp - Full Stack Job Portal

A full stack job portal with a **Spring Boot REST API** backend and a **React** frontend. You can view, search, add, edit and delete job posts, which are stored in PostgreSQL.

## Features

- View all job posts
- Search jobs by keyword (profile or description)
- Add, edit and delete job posts
- REST API with full CRUD
- Data stored in PostgreSQL using Spring Data JPA
- Modern, responsive UI built with Material UI

## Tech Stack

**Backend:** Java 21, Spring Boot, Spring Web (REST), Spring Data JPA, Hibernate, PostgreSQL, Lombok, Maven

**Frontend:** React, React Router, Axios, Material UI

## Project Structure

```text
JobApp/
├── backend/                 Spring Boot REST API
│   ├── src/main/java/com/example/JobApp/
│   │   ├── controller/      JobController (REST endpoints)
│   │   ├── model/           JobPost (JPA entity)
│   │   ├── repo/            JobRepo (JpaRepository)
│   │   └── service/         JobService (business logic)
│   ├── src/main/resources/application.properties
│   └── pom.xml
├── frontend/                React app
│   ├── public/
│   ├── src/components/      AllPosts, Create, Edit, Navbar, ...
│   └── package.json
└── README.md
```

## Architecture

```text
React (localhost:3000)
   |  HTTP (Axios)
   v
JobController  ->  JobService  ->  JobRepo  ->  PostgreSQL
(Spring Boot, localhost:8080)
```

## API Endpoints

| Method | Endpoint                      | Description            |
|--------|-------------------------------|------------------------|
| GET    | `/jobPosts`                   | Get all job posts      |
| GET    | `/jobPost/{postId}`           | Get one job post       |
| POST   | `/jobPost`                    | Add a job post         |
| PUT    | `/jobPost`                    | Update a job post      |
| DELETE | `/jobPost/{postId}`           | Delete a job post      |
| GET    | `/jobPosts/keyword/{keyword}` | Search by keyword      |
| GET    | `/load`                       | Load sample job posts  |

## How to Run

### Prerequisites
- Java 21 and Maven
- Node.js (LTS) and npm
- PostgreSQL running locally

### 1. Clone the repository
```bash
git clone https://github.com/tanmya9/Job-App.git
cd Job-App
```

### 2. Run the backend
1. Create a PostgreSQL database (default: `postgres`).
2. Set your DB details in `backend/src/main/resources/application.properties`:
   ```properties
   spring.datasource.url=jdbc:postgresql://localhost:5432/postgres
   spring.datasource.username=YOUR_USERNAME
   spring.datasource.password=YOUR_PASSWORD
   spring.jpa.hibernate.ddl-auto=update
   ```
3. Open the `backend` folder in IntelliJ and run `JobAppApplication`.
4. The API runs at `http://localhost:8080`. Visit `/load` once to add sample data.

### 3. Run the frontend
```bash
cd frontend
npm install
npm start
```
The app opens at `http://localhost:3000`.

## Learning Objectives

- Building REST APIs with Spring Boot
- Controller, Service and Repository layers
- Spring Data JPA, Hibernate and derived query methods
- Connecting Spring Boot to PostgreSQL
- Handling CORS between React and Spring Boot
- Consuming a REST API from React with Axios

## Future Improvements

- Add user authentication (Spring Security + JWT)
- Add pagination and sorting
- Add input validation and error handling
- Deploy backend and frontend online

---

**Author:** Tanmya Srivastava
