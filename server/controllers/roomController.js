const User = require('../models/User');
const Room = require('../models/Room');
const { v4: uuidv4 } = require('uuid');

exports.createRoom = async (req, res) => {
  try {
    const { username } = req.body;
    if (!username) return res.status(400).json({ message: 'Username is required' });

    const user = await User.create({ username });
    const roomId = uuidv4();
    const room = await Room.create({ roomId, participants: [user._id] });

    res.status(201).json({ roomId, userId: user._id, username });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

exports.getRoom = async (req, res) => {
  try {
    const room = await Room.findOne({ roomId: req.params.roomId }).populate('participants');
    if (!room) return res.status(404).json({ message: 'Room not found' });
    res.json(room);
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

exports.joinRoom = async (req, res) => {
  try {
    const { roomId, username } = req.body;
    const room = await Room.findOne({ roomId });

    if (!room) return res.status(404).json({ message: 'Room not found' });
    if (room.participants.length >= 2) return res.status(400).json({ message: 'Room is full' });

    const user = await User.create({ username });
    room.participants.push(user._id);
    await room.save();

    res.json({ roomId, userId: user._id, username });
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};
