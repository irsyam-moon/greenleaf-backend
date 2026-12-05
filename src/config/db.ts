import { Pool } from 'pg';
import dotenv from 'dotenv';
dotenv.config();

export const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  // Aiven wajib SSL. Lokal: DB_SSL=false
  ssl: process.env.DB_SSL === 'true' ? { rejectUnauthorized: false } : false,
  max: 3, // serverless: jaga jumlah koneksi tetap kecil
});