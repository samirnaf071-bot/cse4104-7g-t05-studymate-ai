const express = require("express");
const pool = require("./config/db");
require("dotenv").config();

const app = express();

app.use(express.json());

// Backend Test
app.get("/", (req, res) => {
    res.send("StudyMate AI Backend is Running");
});

// Database Connection Test
app.get("/test-db", async (req, res) => {
    try {
        const result = await pool.query("SELECT NOW()");

        res.json({
            message: "Database Connected Successfully",
            time: result.rows[0].now
        });

    } catch (error) {
        console.error(error);
        res.status(500).json({
            message: "Database Connection Failed"
        });
    }
});

const PORT = process.env.PORT || 5000;

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});