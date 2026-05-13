const express = require('express');
const router = express.Router();
const messageController = require('../controllers/messageController');

router.post('/sendMessage', messageController.sendMessage);
router.get('/messages/:roomId', messageController.getMessages);

module.exports = router;
