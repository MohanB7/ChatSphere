const express = require('express');
const router = express.Router();
const roomController = require('../controllers/roomController');

router.post('/createRoom', roomController.createRoom);
router.get('/room/:roomId', roomController.getRoom);
router.post('/joinRoom', roomController.joinRoom);

module.exports = router;
