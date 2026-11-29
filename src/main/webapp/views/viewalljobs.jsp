<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" isELIgnored="false"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Post List</title>
    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
            rel="stylesheet"
            integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
            crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="style.css">

    <style>
        :root {
            --brand: #f59e0b;
            --brand-dark: #d97706;
            --brand-soft: #fff7e6;
            --ink: #1f2937;
            --muted: #6b7280;
        }
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(180deg, #fffaf0 0%, #ffffff 40%);
            color: var(--ink);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .navbar-custom {
            background: linear-gradient(90deg, var(--brand), var(--brand-dark));
            box-shadow: 0 4px 18px rgba(217, 119, 6, .25);
        }
        .navbar-custom .navbar-brand { color: #fff; font-weight: 700; font-size: 1.6rem; }
        .navbar-custom .nav-link { color: rgba(255,255,255,.9); font-weight: 500; margin-left: .5rem; }
        .navbar-custom .nav-link:hover,
        .navbar-custom .nav-link.active { color: #fff; }
        .navbar-custom .nav-link.active { border-bottom: 2px solid #fff; }

        .page-header { padding: 3rem 0 2rem; text-align: center; }
        .page-header .badge-soft {
            background: var(--brand-soft); color: var(--brand-dark);
            padding: .4rem 1rem; border-radius: 50px; font-weight: 500; font-size: .85rem;
        }
        .page-header h2 { font-weight: 700; margin-top: 1rem; }
        .page-header p { color: var(--muted); }

        .job-card {
            border: none; border-radius: 18px; background: #fff;
            box-shadow: 0 8px 28px rgba(0,0,0,.06);
            transition: transform .25s ease, box-shadow .25s ease;
            height: 100%; overflow: hidden;
            border-top: 5px solid var(--brand);
        }
        .job-card:hover { transform: translateY(-6px); box-shadow: 0 14px 36px rgba(217,119,6,.18); }
        .job-icon {
            width: 48px; height: 48px; border-radius: 12px;
            background: var(--brand-soft); color: var(--brand-dark);
            display: flex; align-items: center; justify-content: center; font-size: 1.4rem;
        }
        .job-card .card-title { font-weight: 600; margin: 0; }
        .label { font-size: .8rem; font-weight: 600; color: var(--muted); text-transform: uppercase; letter-spacing: .5px; }
        .exp-pill {
            background: #ecfdf5; color: #047857; border-radius: 50px;
            padding: .25rem .8rem; font-size: .85rem; font-weight: 500;
        }
        .tech-list { list-style: none; padding: 0; margin: 0; display: flex; flex-wrap: wrap; gap: .4rem; }
        .tech-list li {
            background: var(--brand-soft); color: var(--brand-dark);
            border: 1px solid #fde68a; border-radius: 50px;
            padding: .25rem .75rem; font-size: .8rem; font-weight: 500;
        }
        .job-card .card-footer { background: #fafafa; border-top: 1px solid #f1f1f1; }

        .empty-state {
            background: #fff; border-radius: 18px; padding: 3rem;
            box-shadow: 0 8px 28px rgba(0,0,0,.06); text-align: center;
        }
        .empty-state i { font-size: 3rem; color: var(--brand); }

        .btn-brand { background: var(--brand); color: #fff; border: none; border-radius: 50px; padding: .5rem 1.4rem; font-weight: 500; }
        .btn-brand:hover { background: var(--brand-dark); color: #fff; }

        footer { margin-top: auto; background: #1f2937; color: #d1d5db; padding: 1.2rem 0; text-align: center; font-size: .9rem; }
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
                <li class="nav-item"><a class="nav-link active" href="viewalljobs"><i class="bi bi-list-ul me-1"></i>All Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="https://telusko.com/"><i class="bi bi-envelope me-1"></i>Contact</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="page-header">
        <span class="badge-soft"><i class="bi bi-stars me-1"></i>Explore opportunities</span>
        <h2>Job Post List</h2>
        <p>Browse every open role and find the one that fits your skills.</p>
    </div>

    <c:if test="${empty jobPosts}">
        <div class="empty-state mb-5">
            <i class="bi bi-inbox"></i>
            <h5 class="mt-3 fw-semibold">No jobs posted yet</h5>
            <p class="text-muted">Be the first to post a job.</p>
            <a href="addjob" class="btn btn-brand"><i class="bi bi-plus-circle me-1"></i>Add Job</a>
        </div>
    </c:if>

    <div class="row row-cols-1 row-cols-md-2 g-4 mb-5">
        <c:forEach var="jobPost" items="${jobPosts}">
            <div class="col">
                <div class="card job-card">
                    <div class="card-body p-4">
                        <div class="d-flex align-items-center gap-3 mb-3">
                            <div class="job-icon"><i class="bi bi-briefcase"></i></div>
                            <h5 class="card-title">${jobPost.postProfile}</h5>
                        </div>

                        <div class="mb-3">
                            <div class="label mb-1"><i class="bi bi-card-text me-1"></i>Description</div>
                            <p class="card-text mb-0">${jobPost.postDesc}</p>
                        </div>

                        <div class="mb-3">
                            <div class="label mb-1"><i class="bi bi-clock-history me-1"></i>Experience Required</div>
                            <span class="exp-pill">${jobPost.reqExperience} years</span>
                        </div>

                        <div>
                            <div class="label mb-2"><i class="bi bi-code-slash me-1"></i>Tech Stack</div>
                            <ul class="tech-list">
                                <c:forEach var="tech" items="${jobPost.postTechStack}">
                                    <li>${tech}</li>
                                </c:forEach>
                            </ul>
                        </div>
                    </div>
                    <div class="card-footer px-4 py-3 text-muted small">
                        <i class="bi bi-geo-alt me-1"></i>Open position
                    </div>
                </div>
            </div>
        </c:forEach>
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
