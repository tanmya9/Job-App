import React from "react";
import { Box, Typography } from "@mui/material";

const Footer = () => (
  <Box component="footer" sx={{ borderTop: "1px solid #e5e7eb", bgcolor: "white", py: 3, mt: 6 }}>
    <Typography variant="body2" color="text.secondary" align="center">
      © {new Date().getFullYear()} JobPortal · Built with React, Material UI and Spring Boot
    </Typography>
  </Box>
);

export default Footer;
