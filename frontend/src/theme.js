import { createTheme } from "@mui/material/styles";

// One place for the app's colours, fonts and rounded corners.
// Change a colour here and every page updates.
const theme = createTheme({
  palette: {
    primary: { main: "#4f46e5" }, // indigo
    secondary: { main: "#7c3aed" }, // violet
    background: { default: "#f6f7fb" },
    text: { primary: "#111827", secondary: "#6b7280" },
  },
  shape: { borderRadius: 12 },
  typography: {
    fontFamily: '"Inter", "Segoe UI", Roboto, Arial, sans-serif',
    h3: { fontWeight: 800, letterSpacing: "-0.02em" },
    h5: { fontWeight: 700 },
    h6: { fontWeight: 700 },
    button: { textTransform: "none", fontWeight: 600 },
  },
  components: {
    MuiButton: {
      defaultProps: { disableElevation: true },
      styleOverrides: { root: { borderRadius: 10 } },
    },
    MuiCard: {
      styleOverrides: { root: { border: "1px solid #e5e7eb", boxShadow: "none" } },
    },
    MuiChip: { styleOverrides: { root: { fontWeight: 500 } } },
  },
});

export default theme;
