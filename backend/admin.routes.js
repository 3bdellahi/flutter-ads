import express from "express";
// import User from "../models/ser.js";

const router = express.Router();

router.get("/pending-users", async (req, res) => {
  try {
    const users = await User.find({ status: "pending" });
    res.json({ success: true, users });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
});

router.put("/approve-user/:id", async (req, res) => {
  try {
    const user = await User.findByIdAndUpdate(
      req.params.id,
      { status: "approved" },
      { new: true }
    );
    res.json({ success: true, message: "User approved", user });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
});

router.put("/reject-user/:id", async (req, res) => {
  try {
    const user = await User.findByIdAndUpdate(
      req.params.id,
      { status: "rejected" },
      { new: true }
    );
    res.json({ success: true, message: "User rejected", user });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
});

export default router;
