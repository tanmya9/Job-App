<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Contact | Rolevia</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet"
          integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
          crossorigin="anonymous">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --brand: #f5a524;
            --brand-dark: #d98b0b;
            --brand-soft: #fff1d6;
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

        /* Navbar (same as home.jsp) */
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

        /* Page header */
        .page-header { padding: 3.5rem 0 2rem; text-align: center; }
        .page-header .badge-pill {
            display: inline-block;
            background: var(--brand-soft);
            color: var(--brand-dark);
            font-weight: 600;
            font-size: .85rem;
            padding: .4rem 1rem;
            border-radius: 999px;
            margin-bottom: 1rem;
        }
        .page-header h1 { font-weight: 700; font-size: clamp(1.8rem, 4vw, 2.6rem); }
        .page-header h1 span { color: var(--brand-dark); }
        .page-header p { color: var(--muted); max-width: 520px; margin: .75rem auto 0; }

        /* Contact card */
        .contact-card {
            border: none;
            border-radius: 1.25rem;
            box-shadow: 0 10px 30px rgba(31, 41, 55, .08);
            overflow: hidden;
        }
        .contact-top {
            background: linear-gradient(135deg, var(--brand), var(--brand-dark));
            height: 110px;
        }
        .avatar {
            width: 110px; height: 110px;
            border-radius: 50%;
            background: #fff;
            color: var(--brand-dark);
            display: flex; align-items: center; justify-content: center;
            font-size: 3.5rem;
            margin: -55px auto 0;
            border: 5px solid #fff;
            box-shadow: 0 8px 20px rgba(31, 41, 55, .12);
        }
        .contact-card h2 { font-weight: 700; margin-top: 1rem; margin-bottom: .25rem; }
        .role-tag {
            display: inline-block;
            background: var(--brand-soft);
            color: var(--brand-dark);
            font-weight: 500;
            font-size: .9rem;
            padding: .3rem .9rem;
            border-radius: 999px;
        }

        /* Contact rows */
        .contact-list { list-style: none; padding: 0; margin: 2rem 0 0; text-align: left; }
        .contact-list li + li { margin-top: .75rem; }
        .contact-list a {
            display: flex; align-items: center; gap: 1rem;
            padding: .85rem 1rem;
            border: 1px solid #f1f1f1;
            border-radius: 1rem;
            text-decoration: none;
            color: var(--ink);
            transition: border-color .2s, background .2s, transform .2s;
        }
        .contact-list a:hover {
            border-color: var(--brand);
            background: #fffaf0;
            transform: translateX(4px);
        }
        .contact-icon {
            flex-shrink: 0;
            width: 46px; height: 46px;
            border-radius: .8rem;
            background: var(--brand-soft);
            color: var(--brand-dark);
            display: flex; align-items: center; justify-content: center;
            font-size: 1.25rem;
        }
        .contact-label { display: block; font-size: .78rem; color: var(--muted); }
        .contact-value { display: block; font-weight: 500; word-break: break-word; }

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
        <a class="navbar-brand" href="home"><i class="bi bi-briefcase-fill me-2"></i><b>Rolevia:</b> The road to your next role</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><a class="nav-link" href="home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="viewalljobs">All Jobs</a></li>
                <li class="nav-item"><a class="nav-link active" href="contact">Contact</a></li>
            </ul>
        </div>
    </div>
</nav>

<section class="page-header">
    <div class="container">
        <span class="badge-pill"><i class="bi bi-chat-dots me-1"></i>Get in touch</span>
        <h1>Let's <span>Connect</span></h1>
        <p>Have a question about Rolevia or want to say hello? Reach me through any of the options below.</p>
    </div>
</section>

<div class="container pb-5">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">
            <div class="card contact-card">
                <div class="contact-top"></div>
                <div class="card-body text-center px-4 pb-4">
                    <div class="avatar"><i class="bi bi-person-fill"></i></div>

                    <h2>Tanmya Srivastava</h2>
                    <span class="role-tag"><i class="bi bi-cup-hot me-1"></i>Aspiring Java Developer</span>

                    <ul class="contact-list">
                        <li>
                            <a href="mailto:tanmyasrivastava25@gmail.com">
                                <span class="contact-icon"><i class="bi bi-envelope"></i></span>
                                <span>
                                    <span class="contact-label">Email</span>
                                    <span class="contact-value">tanmyasrivastava25@gmail.com</span>
                                </span>
                            </a>
                        </li>
                        <li>
                            <a href="https://github.com/tanmya9" target="_blank">
                                <span class="contact-icon"><i class="bi bi-github"></i></span>
                                <span>
                                    <span class="contact-label">GitHub</span>
                                    <span class="contact-value">github.com/tanmya9</span>
                                </span>
                            </a>
                        </li>
                        <li>
                            <a href="https://www.linkedin.com/in/tanmya-srivastava-ba4b291b7/" target="_blank">
                                <span class="contact-icon"><i class="bi bi-linkedin"></i></span>
                                <span>
                                    <span class="contact-label">LinkedIn</span>
                                    <span class="contact-value">linkedin.com/in/tanmya-srivastava</span>
                                </span>
                            </a>
                        </li>
                        <li>
                            <a href="tel:+919305517719">
                                <span class="contact-icon"><i class="bi bi-telephone"></i></span>
                                <span>
                                    <span class="contact-label">Phone</span>
                                    <span class="contact-value">+91 93055 17719</span>
                                </span>
                            </a>
                        </li>
                    </ul>

                    <a href="home" class="btn btn-brand mt-4"><i class="bi bi-arrow-left me-1"></i>Back to Home</a>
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
