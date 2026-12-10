const express = require('express');
const router = express.Router();
const multer = require('multer');
const path = require('path');
const os = require('os');
const videoController = require('../controllers/videoController');
const { requireAuth, requireRole, optionalAuth } = require('../middleware/authMiddleware');

// Configuración de Multer para subida segura de videos y miniaturas
const upload = multer({
  dest: path.join(os.tmpdir(), 'tecflix-uploads'),
  limits: {
    fileSize: 500 * 1024 * 1024, // 500 MB
  },
  fileFilter: (req, file, cb) => {
    if (file.fieldname === 'video') {
      const allowedExts = ['.mp4', '.webm', '.mkv', '.mov'];
      const ext = path.extname(file.originalname).toLowerCase();
      if (allowedExts.includes(ext) || file.mimetype.startsWith('video/')) {
        cb(null, true);
      } else {
        cb(new Error('Solo se permiten formatos de video válidos (.mp4, .webm).'));
      }
    } else if (file.fieldname === 'thumbnail') {
      const ext = path.extname(file.originalname).toLowerCase();
      const allowedExts = ['.jpg', '.jpeg', '.png', '.webp'];
      if (allowedExts.includes(ext) || file.mimetype.startsWith('image/')) {
        cb(null, true);
      } else {
        cb(new Error('Solo se permiten formatos de imagen válidos (.jpg, .png, .webp).'));
      }
    } else {
      cb(null, true);
    }
  }
});

// Rutas de catálogo y streaming
router.get('/', optionalAuth, videoController.getVideos);
router.get('/stream/:id', videoController.streamVideo);
router.get('/:id', optionalAuth, videoController.getVideoById);

// Subida de video (Solo creador)
router.post(
  '/upload',
  requireAuth,
  requireRole('creator'),
  upload.fields([
    { name: 'video', maxCount: 1 },
    { name: 'thumbnail', maxCount: 1 }
  ]),
  videoController.uploadVideo
);

// Registrar reproducción y validar reglas de cobro (Suscriptor)
router.post('/:id/watch', requireAuth, videoController.watchVideo);

// Eliminar video (Solo creador propietario)
router.delete('/:id', requireAuth, requireRole('creator'), videoController.deleteVideo);

module.exports = router;
