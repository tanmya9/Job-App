import React from "react";
import axios from "axios";
import { useNavigate } from "react-router-dom";
import JobForm from "./JobForm";

const API = "http://localhost:8080";
const emptyJob = { postId: "", postProfile: "", reqExperience: 0, postTechStack: [], postDesc: "" };

const Create = () => {
  const navigate = useNavigate();

  const saveJob = async (job) => {
    // Wait for the save to finish, then go home and show a "posted" message
    await axios.post(`${API}/jobPost`, job);
    navigate("/", { state: { message: `"${job.postProfile}" was posted` } });
  };

  return (
    <JobForm
      title="Post a new job"
      subtitle="Fill in the details below. Fields with * are required."
      submitLabel="Post job"
      initialValues={emptyJob}
      onSubmit={saveJob}
    />
  );
};

export default Create;
