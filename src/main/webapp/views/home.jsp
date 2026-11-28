<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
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
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="style.css">
    <link rel="stylesheet" type="text/css" href="style1.css">

    <style>
        :root {
            --brand: #f5a524;
            --brand-dark: #d98b0b;
            --ink: #1f2937;
            --muted: #6b7280;
        }
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(180deg, #fff8ec 0%, #ffffff 60%);
            color: var(--ink);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        /* Navbar */
        .app-navbar {
            background: var(--brand);
            box-shadow: 0 4px 18px rgba(217, 139, 11, .25);
        }
        .app-navbar .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
            color: #fff !important;
            letter-spacing: .3px;
        }
        .app-navbar .nav-link {
            color: rgba(255,255,255,.9) !important;
            font-weight: 500;
            margin-left: .5rem;
            padding: .4rem .9rem !important;
            border-radius: 999px;
            transition: background .2s;
        }
        .app-navbar .nav-link:hover,
        .app-navbar .nav-link.active {
            background: rgba(255,255,255,.2);
            color: #fff !important;
        }
        /* Hero */
        .hero {
            padding: 4.5rem 0 3rem;
            text-align: center;
        }
        .hero .badge-pill {
            display: inline-block;
            background: #fff1d6;
            color: var(--brand-dark);
            font-weight: 600;
            font-size: .85rem;
            padding: .4rem 1rem;
            border-radius: 999px;
            margin-bottom: 1rem;
        }
        .hero h1 {
            font-weight: 700;
            font-size: clamp(2rem, 4vw, 3rem);
        }
        .hero h1 span { color: var(--brand-dark); }
        .hero p {
            color: var(--muted);
            max-width: 560px;
            margin: 1rem auto 0;
        }
        /* Action cards */
        .action-card {
            border: none;
            border-radius: 1.25rem;
            box-shadow: 0 10px 30px rgba(31, 41, 55, .08);
            transition: transform .25s, box-shadow .25s;
            height: 100%;
        }
        .action-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 18px 40px rgba(31, 41, 55, .14);
        }
        .action-card .card-body { padding: 2.5rem 2rem; }
        .action-icon {
            width: 72px; height: 72px;
            border-radius: 1rem;
            display: flex; align-items: center; justify-content: center;
            font-size: 2rem;
            margin: 0 auto 1.25rem;
            background: #fff1d6;
            color: var(--brand-dark);
        }
        .action-card h3 { font-weight: 600; font-size: 1.35rem; }
        .action-card p { color: var(--muted); margin-bottom: 1.5rem; }
        .btn-brand {
            background: var(--brand);
            border: none;
            color: #fff;
            font-weight: 600;
            padding: .7rem 1.8rem;
            border-radius: 999px;
            transition: background .2s;
        }
        .btn-brand:hover { background: var(--brand-dark); color: #fff; }
        .btn-outline-brand {
            border: 2px solid var(--brand);
            color: var(--brand-dark);
            font-weight: 600;
            padding: .6rem 1.7rem;
            border-radius: 999px;
        }
        .btn-outline-brand:hover { background: var(--brand); color: #fff; }
        footer {
            margin-top: auto;
            padding: 1.5rem 0;
            text-align: center;
            color: var(--muted);
            font-size: .9rem;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark app-navbar">
    <div class="container">
        <a class="navbar-brand" href="#"><i class="bi bi-briefcase-fill me-2"></i><b>Rolevia:</b> The road to your next role</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link active" href="home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="viewalljobs">All Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="https://telusko.com/">Contact</a></li>
            </ul>
        </div>
    </div>
</nav>

<section class="hero">
    <div class="container">
        <span class="badge-pill"><i class="bi bi-stars me-1"></i>Your next career move starts here</span>
        <h1>Find &amp; Post <span>Jobs</span> with Ease</h1>
        <p>Browse open roles from top companies or post a new opening in just a few clicks.</p>
    </div>
</section>

<div class="container pb-5">
    <div class="row g-4 justify-content-center">
        <!-- Card 1 -->
        <div class="col-md-6 col-lg-5">
            <div class="card action-card">
                <div class="card-body text-center">
                    <div class="action-icon"><i class="bi bi-search"></i></div>
                    <h3>Explore Jobs</h3>
                    <p>See every open position and find the role that fits you best.</p>
                    <a href="/viewalljobs" class="btn btn-brand">View All Jobs <i class="bi bi-arrow-right ms-1"></i></a>
                </div>
            </div>
        </div>

        <!-- Card 2 -->
        <div class="col-md-6 col-lg-5">
            <div class="card action-card">
                <div class="card-body text-center">
                    <div class="action-icon"><i class="bi bi-plus-circle"></i></div>
                    <h3>Post a Job</h3>
                    <p>Hiring? Add a new opening and reach the right candidates fast.</p>
                    <a href="/addjob" class="btn btn-outline-brand">Add Job <i class="bi bi-plus-lg ms-1"></i></a>
                </div>
            </div>
        </div>
    </div>
</div>

<footer>
    &copy; Rolevia &middot; Built with Spring Boot
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
</body>
</html>
