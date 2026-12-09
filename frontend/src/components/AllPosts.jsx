import React, { useEffect, useState } from "react";
import axios from "axios";
import { Link as RouterLink, useLocation, useNavigate } from "react-router-dom";
import {
  Alert,
  Avatar,
  Box,
  Button,
  Card,
  CardActions,
  CardContent,
  Chip,
  Container,
  Dialog,
  DialogActions,
  DialogContent,
  DialogContentText,
  DialogTitle,
  Divider,
  IconButton,
  InputAdornment,
  Skeleton,
  Snackbar,
  TextField,
  Tooltip,
  Typography,
} from "@mui/material";
import SearchIcon from "@mui/icons-material/Search";
import SearchOffIcon from "@mui/icons-material/SearchOff";
import EditIcon from "@mui/icons-material/EditOutlined";
import DeleteIcon from "@mui/icons-material/DeleteOutline";
import AccessTimeIcon from "@mui/icons-material/AccessTime";
import AddIcon from "@mui/icons-material/Add";

const API = "http://localhost:8080";

// Pick a colour for the job's avatar from its title, so each job looks different
const avatarColors = ["#4f46e5", "#0ea5e9", "#10b981", "#f59e0b", "#ef4444", "#7c3aed"];
const colorFor = (text = "") => avatarColors[text.length % avatarColors.length];
const initialsOf = (text = "") =>
  text.split(" ").map((w) => w[0]).join("").slice(0, 2).toUpperCase() || "?";

// Shows grey placeholder cards while the jobs are loading
const LoadingCards = () =>
  Array.from({ length: 6 }).map((_, i) => (
    <Card key={i} sx={{ p: 2.5 }}>
      <Box sx={{ display: "flex", gap: 2, mb: 2 }}>
        <Skeleton variant="rounded" width={48} height={48} />
        <Box sx={{ flex: 1 }}>
          <Skeleton width="70%" />
          <Skeleton width="40%" />
        </Box>
      </Box>
      <Skeleton />
      <Skeleton />
      <Skeleton width="60%" />
    </Card>
  ));

const AllPosts = () => {
  const [query, setQuery] = useState("");
  const [posts, setPosts] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [toDelete, setToDelete] = useState(null); // the job waiting for delete confirmation
  const navigate = useNavigate();
  const location = useLocation();
  // Create and Edit send us a message like "Job posted" to show at the bottom
  const [toast, setToast] = useState(location.state?.message || "");

  useEffect(() => {
    // 3 or more letters typed -> search. Otherwise -> show every job.
    const text = query.trim();
    const url =
      text.length > 2 ? `${API}/jobPosts/keyword/${encodeURIComponent(text)}` : `${API}/jobPosts`;

    // Wait 300ms after typing stops, so we don't call the server on every key press
    const timer = setTimeout(async () => {
      try {
        setLoading(true);
        const response = await axios.get(url);
        setPosts(response.data);
        setError("");
      } catch (err) {
        console.log(err);
        setError("Could not load jobs. Is the Spring Boot server running on port 8080?");
      } finally {
        setLoading(false);
      }
    }, 300);
    return () => clearTimeout(timer);
  }, [query]);

  const confirmDelete = async () => {
    const job = toDelete;
    setToDelete(null);
    try {
      await axios.delete(`${API}/jobPost/${job.postId}`);
      setPosts((current) => current.filter((p) => p.postId !== job.postId));
      setToast(`"${job.postProfile}" was deleted`);
    } catch (err) {
      console.log(err);
      setError("Could not delete the job. Please try again.");
    }
  };

  return (
    <>
      {/* ---------- Hero banner with the search box ---------- */}
      <Box
        sx={{
          background: "linear-gradient(135deg, #4f46e5 0%, #7c3aed 100%)",
          color: "white",
          pt: { xs: 6, md: 9 },
          pb: { xs: 10, md: 12 },
        }}
      >
        <Container maxWidth="md" sx={{ textAlign: "center" }}>
          <Typography variant="h3" sx={{ fontSize: { xs: "2rem", md: "3rem" }, mb: 1.5 }}>
            Find your next tech role
          </Typography>
          <Typography sx={{ opacity: 0.85, mb: 4, fontSize: { md: "1.1rem" } }}>
            Browse openings, search by skill, and post new jobs in seconds.
          </Typography>
          <TextField
            fullWidth
            placeholder="Search by role, skill or keyword, e.g. Java"
            value={query}
            onChange={(e) => setQuery(e.target.value)}
            sx={{
              bgcolor: "white",
              borderRadius: 3,
              "& fieldset": { border: "none" },
              boxShadow: "0 10px 30px rgba(0,0,0,0.15)",
            }}
            InputProps={{
              startAdornment: (
                <InputAdornment position="start">
                  <SearchIcon color="primary" />
                </InputAdornment>
              ),
            }}
          />
        </Container>
      </Box>

      {/* ---------- Job list ---------- */}
      <Container maxWidth="lg" sx={{ mt: -6 }}>
        <Box
          sx={{
            bgcolor: "white",
            border: "1px solid #e5e7eb",
            borderRadius: "16px",
            px: 3,
            py: 2,
            mb: 3,
            display: "flex",
            justifyContent: "space-between",
            alignItems: "center",
            flexWrap: "wrap",
            gap: 1,
          }}
        >
          <Typography sx={{ fontWeight: 600 }}>
            {loading
              ? "Loading jobs..."
              : `${posts.length} open position${posts.length === 1 ? "" : "s"}`}
            {query.trim().length > 2 && !loading && (
              <Typography component="span" color="text.secondary">
                {" "}for "{query.trim()}"
              </Typography>
            )}
          </Typography>
          {query && (
            <Button size="small" onClick={() => setQuery("")}>
              Clear search
            </Button>
          )}
        </Box>

        {error && <Alert severity="error" sx={{ mb: 3 }}>{error}</Alert>}

        {!loading && posts.length === 0 && !error ? (
          <Box sx={{ textAlign: "center", py: 8, color: "text.secondary" }}>
            <SearchOffIcon sx={{ fontSize: 56, mb: 1, color: "#c7cbd4" }} />
            <Typography variant="h6" color="text.primary">
              No jobs found
            </Typography>
            <Typography sx={{ mb: 3 }}>
              {query ? "Try a different keyword." : "Be the first to post a job."}
            </Typography>
            <Button component={RouterLink} to="/create" variant="contained" startIcon={<AddIcon />}>
              Post a job
            </Button>
          </Box>
        ) : (
          // 1 card per row on phones, 2 on tablets, 3 on laptops
          <Box
            sx={{
              display: "grid",
              gridTemplateColumns: { xs: "1fr", sm: "repeat(2, 1fr)", md: "repeat(3, 1fr)" },
              gap: 3,
            }}
          >
            {loading ? (
              <LoadingCards />
            ) : (
              posts.map((p) => (
                <Card
                  key={p.postId}
                  sx={{
                    display: "flex",
                    flexDirection: "column",
                    transition: "transform .15s, box-shadow .15s",
                    "&:hover": { transform: "translateY(-4px)", boxShadow: "0 12px 28px rgba(79,70,229,.12)" },
                  }}
                >
                  <CardContent sx={{ flexGrow: 1, p: 2.5 }}>
                    <Box sx={{ display: "flex", gap: 2, alignItems: "center", mb: 2 }}>
                      <Avatar
                        variant="rounded"
                        sx={{ bgcolor: colorFor(p.postProfile), width: 48, height: 48, fontWeight: 700 }}
                      >
                        {initialsOf(p.postProfile)}
                      </Avatar>
                      <Box sx={{ minWidth: 0 }}>
                        <Typography variant="h6" noWrap sx={{ fontSize: "1.1rem" }}>
                          {p.postProfile}
                        </Typography>
                        <Typography variant="caption" color="text.secondary">
                          Job #{p.postId}
                        </Typography>
                      </Box>
                    </Box>

                    <Chip
                      icon={<AccessTimeIcon />}
                      label={`${p.reqExperience}+ yrs experience`}
                      size="small"
                      sx={{ bgcolor: "#eef2ff", color: "primary.main", mb: 1.5, "& .MuiChip-icon": { color: "primary.main" } }}
                    />

                    {/* Show at most 3 lines of the description */}
                    <Typography
                      variant="body2"
                      color="text.secondary"
                      sx={{
                        mb: 2,
                        display: "-webkit-box",
                        WebkitLineClamp: 3,
                        WebkitBoxOrient: "vertical",
                        overflow: "hidden",
                      }}
                    >
                      {p.postDesc}
                    </Typography>

                    <Box sx={{ display: "flex", flexWrap: "wrap", gap: 0.75 }}>
                      {(p.postTechStack || []).map((skill) => (
                        <Chip key={skill} label={skill} size="small" variant="outlined" />
                      ))}
                    </Box>
                  </CardContent>

                  <Divider />
                  <CardActions sx={{ px: 2.5, py: 1.5, justifyContent: "space-between" }}>
                    <Button
                      size="small"
                      startIcon={<EditIcon />}
                      onClick={() => navigate("/edit", { state: { id: p.postId } })}
                    >
                      Edit
                    </Button>
                    <Tooltip title="Delete job">
                      <IconButton size="small" color="error" onClick={() => setToDelete(p)}>
                        <DeleteIcon />
                      </IconButton>
                    </Tooltip>
                  </CardActions>
                </Card>
              ))
            )}
          </Box>
        )}
      </Container>

      {/* ---------- "Are you sure?" popup before deleting ---------- */}
      <Dialog open={Boolean(toDelete)} onClose={() => setToDelete(null)}>
        <DialogTitle>Delete this job?</DialogTitle>
        <DialogContent>
          <DialogContentText>
            "{toDelete?.postProfile}" will be removed permanently.
          </DialogContentText>
        </DialogContent>
        <DialogActions sx={{ px: 3, pb: 2 }}>
          <Button onClick={() => setToDelete(null)}>Cancel</Button>
          <Button color="error" variant="contained" onClick={confirmDelete}>
            Delete
          </Button>
        </DialogActions>
      </Dialog>

      {/* ---------- Small message at the bottom, e.g. "Job posted" ---------- */}
      <Snackbar
        open={Boolean(toast)}
        autoHideDuration={3000}
        onClose={() => setToast("")}
        anchorOrigin={{ vertical: "bottom", horizontal: "center" }}
      >
        <Alert severity="success" variant="filled" onClose={() => setToast("")}>
          {toast}
        </Alert>
      </Snackbar>
    </>
  );
};

export default AllPosts;
