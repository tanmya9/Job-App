import React, { useEffect, useState } from "react";
import axios from "axios";
import { Navigate, useLocation, useNavigate } from "react-router-dom";
import { Alert, Box, CircularProgress, Container } from "@mui/material";
import JobForm from "./JobForm";

const API = "http://localhost:8080";

const Edit = () => {
  const location = useLocation();
  const navigate = useNavigate();
  const id = location.state?.id; // the job id sent from the Edit button
  const [job, setJob] = useState(null);
  const [error, setError] = useState("");

  useEffect(() => {
    if (id === undefined) return;
    axios
      .get(`${API}/jobPost/${id}`)
      .then((response) => setJob({ ...response.data, postTechStack: response.data.postTechStack || [] }))
      .catch((err) => {
        console.log(err);
        setError("Could not load this job. Is the Spring Boot server running?");
      });
  }, [id]);

  // If someone opens /edit directly (no job chosen), send them back home
  if (id === undefined) return <Navigate to="/" replace />;

  if (error)
    return (
      <Container maxWidth="sm" sx={{ py: 6 }}>
        <Alert severity="error">{error}</Alert>
      </Container>
    );

  if (!job)
    return (
      <Box sx={{ textAlign: "center", py: 10 }}>
        <CircularProgress />
      </Box>
    );

  const saveJob = async (updated) => {
    await axios.put(`${API}/jobPost`, updated);
    navigate("/", { state: { message: `"${updated.postProfile}" was updated` } });
  };

  return (
    <JobForm
      title="Edit job"
      subtitle="Change the details and click Save changes."
      submitLabel="Save changes"
      initialValues={job}
      onSubmit={saveJob}
      lockId
    />
  );
};

export default Edit;
