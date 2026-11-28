<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Telusko Job Portal</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet"
          integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
          crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <link rel="stylesheet" type="text/css" href="../style.css">
    <link rel="stylesheet" type="text/css" href="../style1.css">

    <style>
        :root {
            --brand: #f59e0b;
            --brand-dark: #d97706;
            --ink: #1f2937;
            --muted: #6b7280;
            --soft: #fff7ed;
        }
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(180deg, var(--soft) 0%, #ffffff 60%);
            color: var(--ink);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        /* Navbar */
        .navbar-custom {
            background: linear-gradient(90deg, var(--brand), var(--brand-dark));
            box-shadow: 0 4px 18px rgba(217, 119, 6, .25);
        }
        .navbar-custom .navbar-brand { color: #fff; font-weight: 700; font-size: 1.5rem; }
        .navbar-custom .nav-link { color: rgba(255,255,255,.9); font-weight: 500; margin-left: .5rem; border-radius: 8px; padding: .4rem .9rem !important; transition: .2s; }
        .navbar-custom .nav-link:hover { background: rgba(255,255,255,.18); color: #fff; }

        /* Page header */
        .page-head { text-align: center; padding: 3rem 1rem 1.5rem; }
        .page-head .badge-pill {
            display: inline-block; background: #fff; color: var(--brand-dark);
            border: 1px solid #fde68a; border-radius: 50px; padding: .35rem 1rem;
            font-size: .85rem; font-weight: 500; margin-bottom: 1rem;
        }
        .page-head h1 { font-weight: 700; font-size: 2.2rem; }
        .page-head h1 span { color: var(--brand-dark); }
        .page-head p { color: var(--muted); max-width: 520px; margin: .5rem auto 0; }

        /* Form card */
        .form-card {
            border: none; border-radius: 18px; background: #fff;
            box-shadow: 0 15px 40px rgba(0,0,0,.08);
            border-top: 5px solid var(--brand);
        }
        .form-card .card-body { padding: 2.2rem; }
        .form-label { font-weight: 500; font-size: .92rem; margin-bottom: .35rem; }
        .form-label i { color: var(--brand-dark); margin-right: .35rem; }
        .form-control, .form-select {
            border-radius: 10px; border: 1.5px solid #e5e7eb; padding: .65rem .9rem;
            transition: .2s;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--brand);
            box-shadow: 0 0 0 .2rem rgba(245, 158, 11, .2);
        }
        .form-select[multiple] { height: 190px; }
        .form-select[multiple] option { padding: .35rem .5rem; border-radius: 6px; }
        .form-select[multiple] option:checked { background: var(--brand) linear-gradient(0deg, var(--brand), var(--brand)); color: #fff; }
        .hint { font-size: .8rem; color: var(--muted); margin-top: .3rem; }

        .btn-brand {
            background: linear-gradient(90deg, var(--brand), var(--brand-dark));
            color: #fff; border: none; border-radius: 10px;
            padding: .75rem; font-weight: 600; transition: .2s;
        }
        .btn-brand:hover { color: #fff; transform: translateY(-2px); box-shadow: 0 8px 20px rgba(217,119,6,.35); }
        .btn-outline-brand {
            border: 1.5px solid var(--brand); color: var(--brand-dark);
            border-radius: 10px; padding: .75rem; font-weight: 600;
        }
        .btn-outline-brand:hover { background: var(--soft); color: var(--brand-dark); }

        footer { margin-top: auto; background: var(--ink); color: #d1d5db; text-align: center; padding: 1.2rem; font-size: .9rem; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container">
        <a class="navbar-brand" href="#"><i class="bi bi-briefcase-fill me-2"></i>Telusko Job Portal Web App</a>
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="home"><i class="bi bi-house-door me-1"></i>Home</a></li>
                <li class="nav-item"><a class="nav-link" href="viewalljobs"><i class="bi bi-list-ul me-1"></i>All Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="https://telusko.com/"><i class="bi bi-envelope me-1"></i>Contact</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="page-head">
    <span class="badge-pill"><i class="bi bi-plus-circle me-1"></i>Hiring? Let's find your next star</span>
    <h1>Post a <span>new Job</span></h1>
    <p>Fill in the details below and your job will be visible to candidates right away.</p>
</div>

<div class="container mb-5">
    <div class="row justify-content-center">
        <div class="col-lg-7 col-md-9">
            <div class="card form-card">
                <div class="card-body">
                    <form action="handleForm" method="post">

                        <div class="row g-3">
                            <div class="col-md-5">
                                <label for="postId" class="form-label"><i class="bi bi-hash"></i>Post ID</label>
                                <input type="text" class="form-control" id="postId" name="postId"
                                       placeholder="e.g. 101" required>
                            </div>
                            <div class="col-md-7">
                                <label for="postProfile" class="form-label"><i class="bi bi-person-badge"></i>Post Profile</label>
                                <input type="text" class="form-control" id="postProfile" name="postProfile"
                                       placeholder="e.g. Java Developer" required>
                            </div>

                            <div class="col-12">
                                <label for="postDesc" class="form-label"><i class="bi bi-card-text"></i>Post Description</label>
                                <textarea class="form-control" id="postDesc" name="postDesc" rows="3"
                                          placeholder="Describe the role, responsibilities and perks..." required></textarea>
                            </div>

                            <div class="col-md-5">
                                <label for="reqExperience" class="form-label"><i class="bi bi-graph-up-arrow"></i>Required Experience</label>
                                <input type="number" class="form-control" id="reqExperience" name="reqExperience"
                                       min="0" placeholder="Years" required>
                            </div>

                            <div class="col-12">
                                <label for="postTechStack" class="form-label"><i class="bi bi-code-slash"></i>Tech Stack</label>
                                <select multiple class="form-select" id="postTechStack" name="postTechStack" required>
                                    <optgroup label="Languages">
                                        <option value="Java">Java</option>
                                        <option value="JavaScript">JavaScript</option>
                                        <option value="TypeScript">TypeScript</option>
                                        <option value="Swift">Swift</option>
                                        <option value="Go">Go</option>
                                        <option value="Kotlin">Kotlin</option>
                                        <option value="Rust">Rust</option>
                                        <option value="PHP">PHP</option>
                                        <option value="HTML5">HTML5</option>
                                        <option value="CSS3">CSS3</option>
                                        <option value="GraphQL">GraphQL</option>
                                    </optgroup>
                                    <optgroup label="Frameworks">
                                        <option value="Vue.js">Vue.js</option>
                                        <option value="Angular">Angular</option>
                                        <option value="React Native">React Native</option>
                                        <option value="Flutter">Flutter</option>
                                        <option value="Node.js">Node.js</option>
                                        <option value="Express.js">Express.js</option>
                                        <option value="Django">Django</option>
                                        <option value="Flask">Flask</option>
                                        <option value="Ruby on Rails">Ruby on Rails</option>
                                        <option value="Laravel">Laravel</option>
                                    </optgroup>
                                    <optgroup label="AI &amp; Data">
                                        <option value="TensorFlow">TensorFlow</option>
                                        <option value="PyTorch">PyTorch</option>
                                        <option value="Machine Learning">Machine Learning</option>
                                        <option value="Artificial Intelligence">Artificial Intelligence</option>
                                        <option value="Apache Kafka">Apache Kafka</option>
                                        <option value="Elasticsearch">Elasticsearch</option>
                                    </optgroup>
                                    <optgroup label="Cloud &amp; DevOps">
                                        <option value="Kubernetes">Kubernetes</option>
                                        <option value="Docker">Docker</option>
                                        <option value="Jenkins">Jenkins</option>
                                        <option value="AWS (Amazon Web Services)">AWS (Amazon Web Services)</option>
                                        <option value="Azure">Azure</option>
                                        <option value="Google Cloud">Google Cloud</option>
                                        <option value="DevOps">DevOps</option>
                                    </optgroup>
                                    <optgroup label="Security">
                                        <option value="Cybersecurity">Cybersecurity</option>
                                        <option value="CISSP (Certified Information Systems Security Professional)">CISSP (Certified Information Systems Security Professional)</option>
                                        <option value="CompTIA Security+">CompTIA Security+</option>
                                        <option value="Certified Ethical Hacker (CEH)">Certified Ethical Hacker (CEH)</option>
                                    </optgroup>
                                    <optgroup label="Hardware &amp; Games">
                                        <option value="Raspberry Pi">Raspberry Pi</option>
                                        <option value="Arduino">Arduino</option>
                                        <option value="IoT (Internet of Things)">IoT (Internet of Things)</option>
                                        <option value="Unity">Unity</option>
                                        <option value="Game Development">Game Development</option>
                                        <option value="Blockchain">Blockchain</option>
                                    </optgroup>
                                    <optgroup label="Methodologies">
                                        <option value="Scrum">Scrum</option>
                                        <option value="Agile">Agile</option>
                                        <option value="Kanban">Kanban</option>
                                    </optgroup>
                                </select>
                                <div class="hint"><i class="bi bi-info-circle me-1"></i>Hold Ctrl (Cmd on Mac) to select multiple technologies.</div>
                            </div>
                        </div>

                        <div class="d-flex gap-3 mt-4">
                            <a href="home" class="btn btn-outline-brand w-50"><i class="bi bi-arrow-left me-1"></i>Cancel</a>
                            <button type="submit" class="btn btn-brand w-50"><i class="bi bi-send-fill me-1"></i>Submit</button>
                        </div>

                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<footer>
    &copy; 2026 Telusko Job Portal &middot; Built with Spring Boot
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
</body>
</html>
