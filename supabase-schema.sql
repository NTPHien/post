-- Create posts table
CREATE TABLE IF NOT EXISTS posts (
  id BIGSERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT NOT NULL,
  image_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create index for searching by name
CREATE INDEX IF NOT EXISTS idx_posts_name ON posts(name);

-- Enable Row Level Security (optional, for production)
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;

-- Create policy to allow all operations (adjust based on your auth needs)
CREATE POLICY "Allow all operations on posts" ON posts
  FOR ALL
  USING (true)
  WITH CHECK (true);
