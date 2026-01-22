const bcrypt = require('bcryptjs');
const db = require('./config/db');
require('dotenv').config();

async function createAdmin() {
  try {
    const email = process.env.ADMIN_EMAIL || 'admin@okurmen.kg';
    const password = process.env.ADMIN_PASSWORD || 'admin123';
    
    // Hash password
    const hashedPassword = await bcrypt.hash(password, 10);
    
    // Check if admin exists
    const existing = await db.query('SELECT id FROM admins WHERE email = $1', [email]);
    
    if (existing.rows.length > 0) {
      console.log('Admin already exists. Updating password...');
      await db.query('UPDATE admins SET password = $1 WHERE email = $2', [hashedPassword, email]);
      console.log('✅ Admin password updated successfully!');
    } else {
      await db.query('INSERT INTO admins (email, password) VALUES ($1, $2)', [email, hashedPassword]);
      console.log('✅ Admin created successfully!');
    }
    
    console.log(`Email: ${email}`);
    console.log(`Password: ${password}`);
    console.log('\n⚠️  IMPORTANT: Change the default password after first login!');
    
    process.exit(0);
  } catch (error) {
    console.error('Error creating admin:', error);
    process.exit(1);
  }
}

createAdmin();

