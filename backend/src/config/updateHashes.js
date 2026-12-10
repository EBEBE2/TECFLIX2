const bcrypt = require('bcryptjs');
const { pool } = require('./db');

async function updatePasswords() {
  const creatorHash = bcrypt.hashSync('TecflixCreator2026!', 10);
  const userHash = bcrypt.hashSync('TecflixUser2026!', 10);

  await pool.query('UPDATE users SET password_hash = $1 WHERE email = $2', [creatorHash, 'creador@tecflix.com']);
  await pool.query('UPDATE users SET password_hash = $1 WHERE email = $2', [userHash, 'suscriptor@tecflix.com']);
  await pool.query('UPDATE users SET password_hash = $1 WHERE email = $2', [userHash, 'nuevo@tecflix.com']);

  console.log('Updated hashes directly from JS:');
  console.log('Creator hash:', creatorHash);
  console.log('User hash:', userHash);

  // Now verify
  const cUser = await pool.query('SELECT * FROM users WHERE email = $1', ['creador@tecflix.com']);
  const sUser = await pool.query('SELECT * FROM users WHERE email = $1', ['suscriptor@tecflix.com']);
  const nUser = await pool.query('SELECT * FROM users WHERE email = $1', ['nuevo@tecflix.com']);

  console.log('Verify Creator:', bcrypt.compareSync('TecflixCreator2026!', cUser.rows[0].password_hash));
  console.log('Verify Subscriber:', bcrypt.compareSync('TecflixUser2026!', sUser.rows[0].password_hash));
  console.log('Verify New User:', bcrypt.compareSync('TecflixUser2026!', nUser.rows[0].password_hash));

  process.exit(0);
}

updatePasswords().catch(err => {
  console.error(err);
  process.exit(1);
});
