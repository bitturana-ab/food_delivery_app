// backend/server.js
// Node.js + Express + MongoDB Backend

const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const jwt = require('jsonwebtoken');
const bcrypt = require('bcryptjs');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;
const JWT_SECRET = process.env.JWT_SECRET || 'food_delivery_secret_2024';
const MONGODB_URI = process.env.MONGODB_URI || 'mongodb://localhost:27017/food_delivery';

// Middleware
app.use(cors());
app.use(express.json());

// Connect to MongoDB
mongoose.connect(MONGODB_URI)
  .then(() => console.log('✅ MongoDB Connected'))
  .catch(err => console.error('❌ MongoDB Error:', err));

// ============================================
// MODELS
// ============================================

const UserSchema = new mongoose.Schema({
  name: { type: String, required: true },
  email: { type: String, required: true, unique: true },
  password: { type: String, required: true },
  phone: { type: String, required: true },
  address: String,
  avatarUrl: String,
  createdAt: { type: Date, default: Date.now },
});

const RestaurantSchema = new mongoose.Schema({
  name: { type: String, required: true },
  imageUrl: { type: String, required: true },
  rating: { type: Number, default: 4.0 },
  deliveryTime: { type: String, default: '30 mins' },
  cuisines: [String],
  isOpen: { type: Boolean, default: true },
  minOrder: { type: Number, default: 5 },
  address: String,
  latitude: Number,
  longitude: Number,
});

const MenuItemSchema = new mongoose.Schema({
  restaurantId: { type: mongoose.Schema.Types.ObjectId, ref: 'Restaurant', required: true },
  name: { type: String, required: true },
  description: String,
  price: { type: Number, required: true },
  imageUrl: String,
  rating: { type: Number, default: 4.0 },
  prepTime: { type: String, default: '30 mins' },
  isVeg: { type: Boolean, default: true },
  category: String,
  isAvailable: { type: Boolean, default: true },
});

const OrderSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  restaurantId: { type: mongoose.Schema.Types.ObjectId, ref: 'Restaurant', required: true },
  items: [{
    itemId: { type: mongoose.Schema.Types.ObjectId, ref: 'MenuItem' },
    quantity: Number,
    price: Number,
  }],
  deliveryAddress: String,
  totalAmount: Number,
  status: {
    type: String,
    enum: ['pending', 'confirmed', 'preparing', 'on_the_way', 'delivered', 'cancelled'],
    default: 'pending',
  },
  deliveryPartner: {
    name: String,
    phone: String,
    vehicleNumber: String,
    latitude: Number,
    longitude: Number,
  },
  placedAt: { type: Date, default: Date.now },
  estimatedDelivery: Date,
});

const CartSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true, unique: true },
  restaurantId: { type: mongoose.Schema.Types.ObjectId, ref: 'Restaurant' },
  items: [{
    itemId: { type: mongoose.Schema.Types.ObjectId, ref: 'MenuItem' },
    quantity: Number,
    price: Number,
  }],
  updatedAt: { type: Date, default: Date.now },
});

const User = mongoose.model('User', UserSchema);
const Restaurant = mongoose.model('Restaurant', RestaurantSchema);
const MenuItem = mongoose.model('MenuItem', MenuItemSchema);
const Order = mongoose.model('Order', OrderSchema);
const Cart = mongoose.model('Cart', CartSchema);

// ============================================
// MIDDLEWARE
// ============================================

const authMiddleware = (req, res, next) => {
  const token = req.headers.authorization?.split(' ')[1];
  if (!token) return res.status(401).json({ message: 'No token provided' });

  try {
    const decoded = jwt.verify(token, JWT_SECRET);
    req.userId = decoded.userId;
    next();
  } catch (err) {
    res.status(401).json({ message: 'Invalid token' });
  }
};

// ============================================
// AUTH ROUTES
// ============================================

// POST /api/signup
app.post('/api/signup', async (req, res) => {
  try {
    const { name, email, password, phone } = req.body;

    const existingUser = await User.findOne({ email });
    if (existingUser) {
      return res.status(400).json({ message: 'Email already registered' });
    }

    const hashedPassword = await bcrypt.hash(password, 12);
    const user = new User({ name, email, password: hashedPassword, phone });
    await user.save();

    const token = jwt.sign({ userId: user._id }, JWT_SECRET, { expiresIn: '7d' });
    res.status(201).json({
      token,
      user: { id: user._id, name: user.name, email: user.email, phone: user.phone },
    });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// POST /api/login
app.post('/api/login', async (req, res) => {
  try {
    const { email, password } = req.body;
    const user = await User.findOne({ email });
    if (!user) return res.status(401).json({ message: 'Invalid credentials' });

    const isMatch = await bcrypt.compare(password, user.password);
    if (!isMatch) return res.status(401).json({ message: 'Invalid credentials' });

    const token = jwt.sign({ userId: user._id }, JWT_SECRET, { expiresIn: '7d' });
    res.json({
      token,
      user: { id: user._id, name: user.name, email: user.email, phone: user.phone },
    });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// ============================================
// RESTAURANT ROUTES
// ============================================

// GET /api/restaurants
app.get('/api/restaurants', async (req, res) => {
  try {
    const { category, search, page = 1, limit = 20 } = req.query;
    let query = {};

    if (search) {
      query.$or = [
        { name: { $regex: search, $options: 'i' } },
        { cuisines: { $in: [new RegExp(search, 'i')] } },
      ];
    }
    if (category) {
      query.cuisines = { $in: [new RegExp(category, 'i')] };
    }

    const restaurants = await Restaurant.find(query)
      .skip((page - 1) * limit)
      .limit(parseInt(limit));

    res.json({ restaurants, total: await Restaurant.countDocuments(query) });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// GET /api/restaurants/:id
app.get('/api/restaurants/:id', async (req, res) => {
  try {
    const restaurant = await Restaurant.findById(req.params.id);
    if (!restaurant) return res.status(404).json({ message: 'Restaurant not found' });
    res.json(restaurant);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// GET /api/menu/:restaurantId
app.get('/api/menu/:restaurantId', async (req, res) => {
  try {
    const items = await MenuItem.find({
      restaurantId: req.params.restaurantId,
      isAvailable: true,
    });
    res.json({ items });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// ============================================
// CART ROUTES
// ============================================

// GET /api/cart
app.get('/api/cart', authMiddleware, async (req, res) => {
  try {
    const cart = await Cart.findOne({ userId: req.userId })
      .populate('items.itemId');
    res.json(cart || { items: [] });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// POST /api/cart
app.post('/api/cart', authMiddleware, async (req, res) => {
  try {
    const { restaurantId, items } = req.body;
    const cart = await Cart.findOneAndUpdate(
      { userId: req.userId },
      { restaurantId, items, updatedAt: new Date() },
      { upsert: true, new: true }
    );
    res.json(cart);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// DELETE /api/cart
app.delete('/api/cart', authMiddleware, async (req, res) => {
  try {
    await Cart.findOneAndDelete({ userId: req.userId });
    res.json({ message: 'Cart cleared' });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// ============================================
// ORDER ROUTES
// ============================================

// POST /api/order
app.post('/api/order', authMiddleware, async (req, res) => {
  try {
    const { restaurantId, items, deliveryAddress, totalAmount } = req.body;

    const order = new Order({
      userId: req.userId,
      restaurantId,
      items,
      deliveryAddress,
      totalAmount,
      status: 'confirmed',
      estimatedDelivery: new Date(Date.now() + 30 * 60 * 1000),
      deliveryPartner: {
        name: 'John Kumar',
        phone: '+1234567890',
        vehicleNumber: 'MH01AB1234',
        latitude: 37.7749,
        longitude: -122.4194,
      },
    });

    await order.save();
    // Clear cart after order
    await Cart.findOneAndDelete({ userId: req.userId });

    res.status(201).json({ order, orderId: order._id });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// GET /api/order-status
app.get('/api/order-status', authMiddleware, async (req, res) => {
  try {
    const order = await Order.findOne({ userId: req.userId })
      .sort({ placedAt: -1 })
      .populate('restaurantId');
    res.json(order || {});
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// GET /api/orders (history)
app.get('/api/orders', authMiddleware, async (req, res) => {
  try {
    const orders = await Order.find({ userId: req.userId })
      .sort({ placedAt: -1 })
      .populate('restaurantId');
    res.json({ orders });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// ============================================
// SEED ROUTE (development only)
// ============================================

app.post('/api/seed', async (req, res) => {
  try {
    await Restaurant.deleteMany({});
    await MenuItem.deleteMany({});

    const restaurants = await Restaurant.insertMany([
      {
        name: 'Spice Villa',
        imageUrl: 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
        rating: 4.5,
        deliveryTime: '30 mins',
        cuisines: ['Indian', 'North Indian'],
        isOpen: true,
        minOrder: 5,
        address: '123 Main Street, Downtown',
        latitude: 37.7749,
        longitude: -122.4194,
      },
      {
        name: 'The Burger House',
        imageUrl: 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=800',
        rating: 4.4,
        deliveryTime: '25 mins',
        cuisines: ['American', 'Burgers'],
        isOpen: true,
        minOrder: 8,
        address: '456 Oak Avenue',
        latitude: 37.7750,
        longitude: -122.4184,
      },
    ]);

    const menuItems = [];
    for (const restaurant of restaurants) {
      menuItems.push(
        { restaurantId: restaurant._id, name: 'Paneer Tikka', description: 'Grilled cottage cheese', price: 8.99, imageUrl: 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=400', rating: 4.3, prepTime: '30 mins', isVeg: true, category: 'Starters', isAvailable: true },
        { restaurantId: restaurant._id, name: 'Butter Naan', description: 'Soft fluffy bread with butter', price: 2.50, imageUrl: 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=400', rating: 4.5, prepTime: '15 mins', isVeg: true, category: 'Breads', isAvailable: true },
        { restaurantId: restaurant._id, name: 'Chicken Tikka', description: 'Succulent marinated chicken', price: 12.99, imageUrl: 'https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=400', rating: 4.6, prepTime: '30 mins', isVeg: false, category: 'Starters', isAvailable: true },
      );
    }
    await MenuItem.insertMany(menuItems);

    res.json({ message: 'Database seeded successfully', restaurants: restaurants.length });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

app.listen(PORT, () => {
  console.log(`🚀 Server running on http://localhost:${PORT}`);
});

module.exports = app;
