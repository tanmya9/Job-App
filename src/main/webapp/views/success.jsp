<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="com.example.JobApp.model.JobPost" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Job Post Details</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet"
          integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
          crossorigin="anonymous">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="style.css">

    <style>
        :root {
            --brand: #f97316;
            --brand-dark: #ea580c;
            --brand-soft: #fff7ed;
            --ink: #1f2937;
            --muted: #6b7280;
        }
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(180deg, #fff7ed 0%, #ffffff 45%);
            color: var(--ink);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        /* Navbar */
        .navbar {
            background: #fff !important;
            box-shadow: 0 2px 12px rgba(0,0,0,.06);
            padding: .9rem 0;
        }
        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
            color: var(--ink) !important;
        }
        .navbar-brand i { color: var(--brand); }
        .nav-link {
            font-weight: 500;
            color: var(--ink) !important;
            margin: 0 .4rem;
            transition: color .2s;
        }
        .nav-link:hover { color: var(--brand) !important; }

        /* Success banner */
        .success-banner { text-align: center; margin: 3rem 0 2rem; }
        .success-icon {
            width: 76px; height: 76px;
            border-radius: 50%;
            background: #dcfce7;
            color: #16a34a;
            font-size: 2.4rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1rem;
            animation: pop .5s ease-out;
        }
        @keyframes pop {
            0% { transform: scale(.4); opacity: 0; }
            80% { transform: scale(1.08); }
            100% { transform: scale(1); opacity: 1; }
        }
        .success-banner h2 { font-weight: 700; }
        .success-banner p { color: var(--muted); }

        /* Job card */
        .job-card {
            background: #fff;
            border: none;
            border-radius: 18px;
            box-shadow: 0 12px 35px rgba(249,115,22,.12);
            overflow: hidden;
        }
        .job-card-header {
            background: linear-gradient(135deg, var(--brand), var(--brand-dark));
            color: #fff;
            padding: 1.6rem 1.8rem;
        }
        .job-card-header small {
            text-transform: uppercase;
            letter-spacing: 1px;
            opacity: .85;
            font-size: .75rem;
        }
        .job-card-header h3 { font-weight: 700; margin: .3rem 0 0; }
        .job-card-body { padding: 1.8rem; }
        .detail-row {
            display: flex;
            gap: 1rem;
            padding: 1rem 0;
            border-bottom: 1px dashed #f3f4f6;
        }
        .detail-row:last-child { border-bottom: none; }
        .detail-icon {
            flex-shrink: 0;
            width: 42px; height: 42px;
            border-radius: 12px;
            background: var(--brand-soft);
            color: var(--brand);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
        }
        .detail-label {
            font-size: .8rem;
            color: var(--muted);
            text-transform: uppercase;
            letter-spacing: .5px;
            margin-bottom: .2rem;
        }
        .detail-value { font-weight: 500; margin: 0; }
        .tech-list {
            list-style: none;
            padding: 0;
            margin: .3rem 0 0;
            display: flex;
            flex-wrap: wrap;
            gap: .5rem;
        }
        .tech-list li {
            background: var(--brand-soft);
            color: var(--brand-dark);
            border: 1px solid #fed7aa;
            padding: .3rem .85rem;
            border-radius: 999px;
            font-size: .85rem;
            font-weight: 500;
        }
        .job-card-footer {
            background: #fafafa;
            padding: 1.2rem 1.8rem;
            display: flex;
            gap: .75rem;
            flex-wrap: wrap;
            justify-content: center;
        }
        .btn-brand {
            background: var(--brand);
            color: #fff;
            border: none;
            border-radius: 10px;
            padding: .6rem 1.4rem;
            font-weight: 500;
        }
        .btn-brand:hover { background: var(--brand-dark); color: #fff; }
        .btn-outline-brand {
            border: 2px solid var(--brand);
            color: var(--brand);
            border-radius: 10px;
            padding: .5rem 1.3rem;
            font-weight: 500;
        }
        .btn-outline-brand:hover { background: var(--brand); color: #fff; }

        footer {
            margin-top: auto;
            background: var(--ink);
            color: #d1d5db;
            text-align: center;
            padding: 1.2rem 0;
            font-size: .9rem;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light bg-warning">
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
                <li class="nav-item"><a class="nav-link" href="home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="viewalljobs">All Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="https://telusko.com/">Contact</a></li>
            </ul>
        </div>
    </div>
</nav>

<%
    JobPost myJobPost = (JobPost) request.getAttribute("jobPost");
%>

<div class="container mb-5">
    <div class="success-banner">
        <div class="success-icon"><i class="bi bi-check-lg"></i></div>
        <h2>Job Post Details</h2>
        <p>Your job has been posted successfully. Here's a summary.</p>
    </div>

    <div class="row justify-content-center">
        <div class="col-lg-7 col-md-9">
            <div class="job-card">
                <div class="job-card-header">
                    <small>Job Profile</small>
                    <h3><%= myJobPost.getPostProfile() %></h3>
                </div>

                <div class="job-card-body">
                    <div class="detail-row">
                        <div class="detail-icon"><i class="bi bi-file-text"></i></div>
                        <div>
                            <div class="detail-label">Description</div>
                            <p class="detail-value"><%= myJobPost.getPostDesc() %></p>
                        </div>
                    </div>

                    <div class="detail-row">
                        <div class="detail-icon"><i class="bi bi-clock-history"></i></div>
                        <div>
                            <div class="detail-label">Experience Required</div>
                            <p class="detail-value"><%= myJobPost.getReqExperience() %> years</p>
                        </div>
                    </div>

                    <div class="detail-row">
                        <div class="detail-icon"><i class="bi bi-code-slash"></i></div>
                        <div>
                            <div class="detail-label">Tech Stack</div>
                            <ul class="tech-list">
                                <% for (String tech : myJobPost.getPostTechStack()) { %>
                                <li><%= tech %></li>
                                <% } %>
                            </ul>
                        </div>
                    </div>
                </div>

                <div class="job-card-footer">
                    <a href="home" class="btn btn-outline-brand"><i class="bi bi-house me-1"></i>Home</a>
                    <a href="viewalljobs" class="btn btn-brand"><i class="bi bi-list-ul me-1"></i>View All Jobs</a>
                </div>
            </div>
        </div>
    </div>
</div>

<footer>
    &copy; 2026 Telusko Job Portal. All rights reserved.
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
</body>
</html>
