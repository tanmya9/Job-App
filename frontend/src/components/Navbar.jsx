import React from "react";
import { AppBar, Box, Button, Toolbar, Typography } from "@mui/material";
import WorkOutlineIcon from "@mui/icons-material/WorkOutline";
import AddIcon from "@mui/icons-material/Add";
import { Link as RouterLink, useLocation } from "react-router-dom";

const Navbar = () => {
  const { pathname } = useLocation(); // which page are we on?

  return (
    <AppBar
      position="sticky"
      elevation={0}
      sx={{
        bgcolor: "rgba(255,255,255,0.9)",
        backdropFilter: "blur(8px)",
        color: "text.primary",
        borderBottom: "1px solid #e5e7eb",
      }}
    >
      <Toolbar sx={{ maxWidth: 1200, width: "100%", mx: "auto", gap: 1 }}>
        {/* Logo: a small coloured square with an icon, then the name */}
        <Box
          component={RouterLink}
          to="/"
          sx={{ display: "flex", alignItems: "center", gap: 1, flexGrow: 1, textDecoration: "none", color: "inherit" }}
        >
          <Box
            sx={{
              width: 36,
              height: 36,
              borderRadius: 2,
              display: "grid",
              placeItems: "center",
              color: "white",
              background: "linear-gradient(135deg, #4f46e5, #7c3aed)",
            }}
          >
            <WorkOutlineIcon fontSize="small" />
          </Box>
          <Typography variant="h6" sx={{ fontWeight: 800 }}>
            Job<span style={{ color: "#4f46e5" }}>Portal</span>
          </Typography>
        </Box>

        <Button
          component={RouterLink}
          to="/"
          color={pathname === "/" ? "primary" : "inherit"}
          sx={{ display: { xs: "none", sm: "inline-flex" } }}
        >
          Browse jobs
        </Button>
                <Button
          component={RouterLink}
          to="/contact"
          color={pathname === "/contact" ? "primary" : "inherit"}
          sx={{ display: { xs: "none", sm: "inline-flex" } }}
        >
          Contact us
        </Button>
        <Button component={RouterLink} to="/create" variant="contained" startIcon={<AddIcon />}>
          Post a job
        </Button>
      </Toolbar>
    </AppBar>
  );
};

export default Navbar;
