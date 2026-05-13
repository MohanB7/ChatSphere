const Message = require('../models/Message');

exports.sendMessage = async (req, res) => {
  try {
    const { roomId, senderId, message } = req.body;
    const newMessage = await Message.create({ roomId, senderId, message });
    res.status(201).json(newMessage);
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};

exports.getMessages = async (req, res) => {
  try {
    const { roomId } = req.params;
    const messages = await Message.find({ roomId }).sort({ timestamp: 1 });
    res.json(messages);
  } catch (error) {
    res.status(500).json({ message: error.message });
  }
};
