import React from "react";
import { Avatar, Box, Card, CardContent, Chip, Container, Typography } from "@mui/material";
import EmailIcon from "@mui/icons-material/EmailOutlined";
import PhoneIcon from "@mui/icons-material/PhoneOutlined";
import LinkedInIcon from "@mui/icons-material/LinkedIn";
import GitHubIcon from "@mui/icons-material/GitHub";

const PROFILE = {
  name: "Tanmya Srivastava",
  role: "Building my backend skills with Java & Spring Boot",
  builtWith: [
    "Java",
    "Spring Boot",
    "REST APIs",
    "PostgreSQL",
    "Hibernate",
    "Spring Data JPA",
    "React",
    "Material UI",
  ],
};

const CONTACTS = [
  {
    icon: <EmailIcon />,
    label: "Email",
    text: "tanmyasrivastava25@gmail.com",
    href: "mailto:tanmyasrivastava25@gmail.com",
  },
  {
    icon: <PhoneIcon />,
    label: "Mobile",
    text: "+91 93055 17719",
    href: "tel:+919305517719",
  },
  {
    icon: <LinkedInIcon />,
    label: "LinkedIn",
    text: "tanmya-srivastava",
    href: "https://www.linkedin.com/in/tanmya-srivastava-ba4b291b7",
  },
  {
    icon: <GitHubIcon />,
    label: "GitHub",
    text: "tanmya9",
    href: "https://github.com/tanmya9",
  },
];

const initials = PROFILE.name
  .split(" ")
  .map((w) => w[0])
  .join("")
  .slice(0, 2)
  .toUpperCase();

const Contact = () => (
  <>
    {/* Coloured banner at the top */}
    <Box sx={{ background: "linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%)", height: 160 }} />

    <Container maxWidth="md" sx={{ mt: -10 }}>
      <Card sx={{ borderRadius: "16px" }}>
        <CardContent sx={{ p: { xs: 3, sm: 5 }, textAlign: "center" }}>
          <Avatar
            sx={{
              width: 112,
              height: 112,
              mx: "auto",
              mb: 2,
              fontSize: 40,
              fontWeight: 800,
              bgcolor: "primary.main",
              border: "4px solid white",
              boxShadow: "0 8px 24px rgba(79,70,229,.25)",
            }}
          >
            {initials}
          </Avatar>

          <Typography variant="h4" sx={{ fontWeight: 800 }}>
            {PROFILE.name}
          </Typography>
          <Typography color="primary" sx={{ fontWeight: 600, mt: 0.5 }}>
            {PROFILE.role}
          </Typography>

          {/* ---------- Contact details ---------- */}
          <Typography sx={{ fontWeight: 700, mt: 4, mb: 2 }}>Contact me</Typography>
          <Box
            sx={{
              display: "grid",
              gridTemplateColumns: { xs: "1fr", sm: "1fr 1fr" },
              gap: 2,
              textAlign: "left",
            }}
          >
            {CONTACTS.map((c) => (
              <Box
                key={c.label}
                component="a"
                href={c.href}
                target={c.href.startsWith("http") ? "_blank" : undefined}
                rel="noreferrer"
                sx={{
                  display: "flex",
                  alignItems: "center",
                  gap: 2,
                  p: 2,
                  border: "1px solid #e5e7eb",
                  borderRadius: "12px",
                  textDecoration: "none",
                  color: "inherit",
                  transition: "border-color .15s, background .15s",
                  "&:hover": { borderColor: "primary.main", bgcolor: "#f5f5ff" },
                }}
              >
                <Avatar sx={{ bgcolor: "#eef2ff", color: "primary.main" }}>{c.icon}</Avatar>
                <Box sx={{ minWidth: 0 }}>
                  <Typography variant="caption" color="text.secondary">
                    {c.label}
                  </Typography>
                  <Typography sx={{ fontWeight: 600, overflowWrap: "anywhere" }}>{c.text}</Typography>
                </Box>
              </Box>
            ))}
          </Box>

          {/* ---------- Technologies this project uses ---------- */}
          <Typography sx={{ fontWeight: 700, mt: 4, mb: 1.5 }}>Built with</Typography>
          <Box sx={{ display: "flex", flexWrap: "wrap", gap: 1, justifyContent: "center" }}>
            {PROFILE.builtWith.map((tech) => (
              <Chip key={tech} label={tech} sx={{ bgcolor: "#eef2ff", color: "primary.main" }} />
            ))}
          </Box>
        </CardContent>
      </Card>
    </Container>
  </>
);

export default Contact;
