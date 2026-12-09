import React, { useState } from "react";
import { Link as RouterLink } from "react-router-dom";
import {
  Alert,
  Box,
  Button,
  Chip,
  Container,
  InputAdornment,
  Paper,
  TextField,
  Typography,
} from "@mui/material";
import ArrowBackIcon from "@mui/icons-material/ArrowBack";

const defaultSkills = ["Java", "Spring", "Javascript", "React", "Python", "Django", "Rust", "SQL"];

// The form used by BOTH "Post a job" and "Edit job", so they always look the same.
// The parent page decides what happens on save via the onSubmit prop.
const JobForm = ({ title, subtitle, submitLabel, initialValues, onSubmit, lockId = false }) => {
  const [form, setForm] = useState(initialValues);
  const [newSkill, setNewSkill] = useState("");
  const [error, setError] = useState("");
  const [saving, setSaving] = useState(false);

  // Show the default skills plus any extra skills this job already has
  const allSkills = [...new Set([...defaultSkills, ...form.postTechStack])];

  const updateField = (field) => (e) => setForm({ ...form, [field]: e.target.value });

  // Click a skill once to select it, click again to remove it
  const toggleSkill = (skill) => {
    setForm((current) => ({
      ...current,
      postTechStack: current.postTechStack.includes(skill)
        ? current.postTechStack.filter((s) => s !== skill)
        : [...current.postTechStack, skill],
    }));
  };

  const addCustomSkill = () => {
    const skill = newSkill.trim();
    if (skill && !form.postTechStack.includes(skill)) {
      setForm({ ...form, postTechStack: [...form.postTechStack, skill] });
    }
    setNewSkill("");
  };

  const handleSubmit = async (e) => {
    e.preventDefault();
    if (!form.postId || !form.postProfile.trim() || !form.postDesc.trim()) {
      setError("Please fill in the Job ID, Job title and Description.");
      return;
    }
    try {
      setSaving(true);
      setError("");
      await onSubmit(form);
    } catch (err) {
      console.log(err);
      setError("Could not save the job. Is the Spring Boot server running on port 8080?");
      setSaving(false);
    }
  };

  return (
    <Container maxWidth="sm" sx={{ py: { xs: 3, md: 6 } }}>
      <Button component={RouterLink} to="/" startIcon={<ArrowBackIcon />} sx={{ mb: 2 }}>
        Back to jobs
      </Button>

      <Paper elevation={0} sx={{ p: { xs: 3, sm: 4 }, border: "1px solid #e5e7eb", borderRadius: "16px" }}>
        <Typography variant="h5">{title}</Typography>
        <Typography color="text.secondary" sx={{ mb: 3 }}>
          {subtitle}
        </Typography>

        {error && <Alert severity="error" sx={{ mb: 2 }}>{error}</Alert>}

        <Box
          component="form"
          noValidate
          autoComplete="off"
          onSubmit={handleSubmit}
          sx={{ display: "flex", flexDirection: "column", gap: 2.5 }}
        >
          <Box sx={{ display: "grid", gridTemplateColumns: { xs: "1fr", sm: "1fr 1fr" }, gap: 2.5 }}>
            <TextField
              label="Job ID"
              type="number"
              required
              disabled={lockId}
              helperText={lockId ? "The ID can't be changed" : "A unique number"}
              inputProps={{ min: 1 }}
              value={form.postId}
              onChange={updateField("postId")}
            />
            <TextField
              label="Experience"
              type="number"
              inputProps={{ min: 0 }}
              InputProps={{ endAdornment: <InputAdornment position="end">years</InputAdornment> }}
              value={form.reqExperience}
              onChange={updateField("reqExperience")}
            />
          </Box>
          <TextField
            label="Job title"
            placeholder="e.g. Java Developer"
            required
            value={form.postProfile}
            onChange={updateField("postProfile")}
          />
          <TextField
            label="Description"
            placeholder="What will this person work on?"
            required
            multiline
            rows={4}
            value={form.postDesc}
            onChange={updateField("postDesc")}
          />

          <Box>
            <Typography sx={{ fontWeight: 600, mb: 0.5 }}>Required skills</Typography>
            <Typography variant="body2" color="text.secondary" sx={{ mb: 1.5 }}>
              Click to select. Selected skills turn blue.
            </Typography>
            <Box sx={{ display: "flex", flexWrap: "wrap", gap: 1, mb: 1.5 }}>
              {allSkills.map((skill) => {
                const selected = form.postTechStack.includes(skill);
                return (
                  <Chip
                    key={skill}
                    label={skill}
                    clickable
                    color={selected ? "primary" : "default"}
                    variant={selected ? "filled" : "outlined"}
                    onClick={() => toggleSkill(skill)}
                  />
                );
              })}
            </Box>
            <Box sx={{ display: "flex", gap: 1 }}>
              <TextField
                size="small"
                placeholder="Add another skill"
                value={newSkill}
                onChange={(e) => setNewSkill(e.target.value)}
                onKeyDown={(e) => {
                  if (e.key === "Enter") {
                    e.preventDefault(); // don't submit the whole form
                    addCustomSkill();
                  }
                }}
                sx={{ flex: 1 }}
              />
              <Button variant="outlined" onClick={addCustomSkill}>
                Add
              </Button>
            </Box>
          </Box>

          <Box sx={{ display: "flex", gap: 1.5, justifyContent: "flex-end", mt: 1 }}>
            <Button component={RouterLink} to="/" color="inherit">
              Cancel
            </Button>
            <Button variant="contained" type="submit" size="large" disabled={saving}>
              {saving ? "Saving..." : submitLabel}
            </Button>
          </Box>
        </Box>
      </Paper>
    </Container>
  );
};

export default JobForm;
