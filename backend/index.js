// console.log("Starting backend/index.js");

// ======== IMPORTS =========
import express from "express";
import mongoose from "mongoose";
import bcrypt from "bcryptjs";
import jwt from "jsonwebtoken";
import cors from "cors";
import multer from "multer";
import path from "path";

const storage = multer.diskStorage({
  destination: "uploads/ads",
  filename: (req, file, cb) => {
    cb(null, Date.now() + path.extname(file.originalname));
  },
});
const upload = multer({ storage });

const profileStorage = multer.diskStorage({
  destination: "uploads/profiles", 
  filename: (req, file, cb) => {
    cb(null, "avatar-" + Date.now() + path.extname(file.originalname));
  },
});
const uploadProfile = multer({ storage: profileStorage });

// ======== APP SETUP =========
const app = express();
app.use(cors());
app.use(express.json());
app.use("/uploads", express.static("uploads"));


// ======== ENV VARIABLES =========
const PORT = process.env.PORT || 5000;
const MONGO_URI = process.env.MONGO_URI || "mongodb://127.0.0.1:27017/ads_app";
const JWT_SECRET = process.env.JWT_SECRET || "secretkey123";

// ======== USER MODEL =========
const userSchema = new mongoose.Schema({
  name: { type: String, required: true, trim: true },
  phone: { type: String, required: true, unique: true },
  password: { type: String, required: true },
  role: { type: String, enum: ["user", "admin"], default: "user" },
  status: { type: String, enum: ["pending","approved","rejected"], default: "pending" },
  isBlocked: { type: Boolean, default: false },
  avatar: { type: String, default: "" },
}, { timestamps: true });

const User = mongoose.model("User", userSchema);

// ======== CONNECT TO MONGODB =========
mongoose.connect(MONGO_URI)
  .then(() => console.log("MongoDB connected"))
  .catch(err => console.log(err));

  app.get("/", (req, res) => {
  res.send("API is running...");
});


app.get("/test", (req, res) => {
  res.json({ ok: true });
});


// ======== ROUTES =========

// --- REGISTER ---
app.post("/api/auth/register", async (req, res) => {
  console.log("headers", req.headers);
  console.log("Register endpoint hit", req.body);
  try {
    const { name, phone, password } = req.body;

    const existUser = await User.findOne({ phone });
    if (existUser) {
      console.log("Phone already exists");
      return res.status(400).json({ success: false, message: "Phone already exists" });
    }

    const hashedPassword = await bcrypt.hash(password, 10);

    const newUser = new User({
      name,
      phone,
      password: hashedPassword,
      role: "user",
      status: "pending",
    });

    await newUser.save()
      .then(doc => console.log("Saved user:", doc))
      .catch(err => console.error("Error saving user:", err));

    res.status(201).json({
      success: true,
      message: "User registered, waiting for approval",
    });

  } catch (error) {
    console.error("Catch error:", error);
    res.status(500).json({ success: false, message: error.message });
  }
});

// --- LOGIN ---
app.post("/api/auth/login", async (req, res) => {
  try {
    const { phone, password } = req.body;

    const user = await User.findOne({ phone });
    if (!user) {
      return res.status(401).json({ success: false, message: "Invalid credentials" });
    }

    const isMatch = await bcrypt.compare(password, user.password);
    if (!isMatch) {
      return res.status(401).json({ success: false, message: "Invalid credentials" });
    }

    if (user.role === "user" && user.status !== "approved") {
      return res.status(403).json({ success: false, message: "Account pending approval" });
    }

    const token = jwt.sign(
      { id: user._id, role: user.role },
      JWT_SECRET,
      { expiresIn: "7d" }
    );

    res.status(200).json({
      success: true,
      user: {
        _id: user._id,
        name: user.name,
        phone: user.phone,
        role: user.role,
        status: user.status,
        avatar: user.avatar,
      },
      token,
    });

  } catch (error) {
    res.status(500).json({ success: false, message: error.message });
  }
});


// ===== ADMIN ROUTES =====

app.get("/api/admin/pending-users", async (req, res) => {
  try {
    const users = await User.find({ status: "pending" });
    res.json({ success: true, users });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
});

app.put("/api/admin/approve-user/:id", async (req, res) => {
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

app.put("/api/admin/reject-user/:id", async (req, res) => {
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

// ===== USER PROFILE =====
app.get("/api/users/:id", async (req, res) => {
  try {
    const user = await User.findById(req.params.id).select("-password");

    if (!user) {
      return res
        .status(404)
        .json({ success: false, message: "User not found" });
    }

    res.json({ success: true, user });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
});


// تعديل المسار لاستقبال الـ ID في الرابط
app.put(
  "/api/profile/update/:id", // أضفنا :id هنا
  uploadProfile.single("avatar"),
  async (req, res) => {
    try {
      const userId = req.params.id; // نجلب الـ ID من الرابط
      const { name } = req.body;

      const updateData = { name };
      if (req.file) {
        updateData.avatar = req.file.filename;
      }

      const user = await User.findByIdAndUpdate(
        userId,
        updateData,
        { new: true }
      ).select("-password");

      if (!user) {
        return res.status(404).json({ success: false, message: "User not found" });
      }

      res.json({ success: true, user });
    } catch (err) {
      console.error("Update Error:", err);
      res.status(500).json({ success: false, message: err.message });
    }
  }
);

// ======== AD MODEL =========

const adSchema = new mongoose.Schema({
  title: { type: String, required: true },
  category: { type: String, required: true },
  price: { type: Number, required: true },
  description: String,
  phone: { type: String, required: true },
  images: [{ type: String }],
  

  user: {
    type: mongoose.Schema.Types.ObjectId,
    ref: "User",
    required: true,
  },

  status: {
    type: String,
    enum: ["pending", "approved", "rejected"],
    default: "pending",
  },
}, { timestamps: true });

const Ad = mongoose.model("Ad", adSchema);


// User Ads API

app.post("/api/ads", upload.single("image"), async (req, res) => {
  try {
    const ad = new Ad({
      ...req.body,
      images: req.file ? [req.file.filename] : [],
    });

    await ad.save();
    res.json({ success: true, ad });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
});




app.get("/api/ads", async (req, res) => {
  const ads = await Ad.find({ status: "approved" }).populate("user", "name phone");
  res.json({ success: true, ads });
});


app.get("/api/admin/pending-ads", async (req, res) => {
  const ads = await Ad.find({ status: "pending" }).populate("user", "name phone");
  res.json({ success: true, ads });
});

app.put("/api/admin/approve-ad/:id", async (req, res) => {
  await Ad.findByIdAndUpdate(req.params.id, { status: "approved" });
  res.json({ success: true });
});
app.put("/api/admin/reject-ad/:id", async (req, res) => {
  await Ad.findByIdAndUpdate(req.params.id, { status: "rejected" });
  res.json({ success: true });
});



app.get("/api/ads/my-ads/:userId", async (req, res) => {
  const { userId } = req.params;
  console.log("جاري البحث عن إعلانات المستخدم ID:", userId);
  try {
    const ads = await Ad.find({ user: userId }); 
    res.json({ success: true, ads });
  } catch (err) {
    res.status(500).json({ success: false, message: err.message });
  }
});



// ======== START SERVER =========
app.listen(PORT, "0.0.0.0", () => {
  console.log(`Server running on port ${PORT}`);
});


