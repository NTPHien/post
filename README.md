# Post Management Application

A full-stack web application built with Next.js, Material UI, and Supabase for managing posts.

## Features

- ✅ View all posts with name, description, and optional images
- ✅ Search posts by name
- ✅ Sort posts alphabetically (A-Z / Z-A)
- ✅ Create new posts
- ✅ Edit existing posts
- ✅ Delete posts with confirmation dialog
- ✅ Responsive design with Material UI
- ✅ Full CRUD operations with Supabase backend

## Tech Stack

- **Framework**: Next.js 14 (App Router)
- **UI Library**: Material UI (MUI)
- **Database**: Supabase (PostgreSQL)
- **Language**: TypeScript
- **Styling**: Material UI + Emotion

## Prerequisites

Before you begin, ensure you have the following installed:
- Node.js (v18 or higher)
- npm or yarn
- A Supabase account (free tier available at https://supabase.com)

## Setup Instructions

### 1. Clone the Repository

```bash
git clone <your-repository-url>
cd PR
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Setup Supabase

1. Go to https://supabase.com and create a new project
2. Once your project is ready, go to Project Settings > API
3. Copy your project URL and anon/public key
4. In the SQL Editor, run the following schema (or use the `supabase-schema.sql` file):

```sql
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

-- Enable Row Level Security
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;

-- Create policy to allow all operations
CREATE POLICY "Allow all operations on posts" ON posts
  FOR ALL
  USING (true)
  WITH CHECK (true);
```

### 4. Environment Variables

1. Copy the example environment file:
```bash
copy .env.local.example .env.local
```

2. Edit `.env.local` and add your Supabase credentials:
```env
NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
```

### 5. Run the Development Server

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

## Project Structure

```
PR/
├── src/
│   ├── app/
│   │   ├── api/
│   │   │   └── posts/
│   │   │       ├── route.ts          # GET all posts, POST new post
│   │   │       └── [id]/
│   │   │           └── route.ts      # GET, PUT, DELETE single post
│   │   ├── posts/
│   │   │   ├── create/
│   │   │   │   └── page.tsx         # Create post page
│   │   │   └── [id]/
│   │   │       └── page.tsx         # Edit post page
│   │   ├── layout.tsx               # Root layout with MUI theme
│   │   └── page.tsx                 # Home page (post list)
│   └── lib/
│       └── supabase.ts              # Supabase client configuration
├── .env.local                       # Environment variables (create this)
├── .env.local.example               # Example environment file
├── package.json
├── tsconfig.json
├── next.config.js
└── supabase-schema.sql             # Database schema
```

## API Endpoints

### Get All Posts
```
GET /api/posts?search=<term>&sort=<asc|desc>
```

### Create Post
```
POST /api/posts
Body: { name: string, description: string, image_url?: string }
```

### Get Single Post
```
GET /api/posts/:id
```

### Update Post
```
PUT /api/posts/:id
Body: { name: string, description: string, image_url?: string }
```

### Delete Post
```
DELETE /api/posts/:id
```

## Deployment

### Deploy to Vercel

1. Push your code to GitHub
2. Go to https://vercel.com
3. Import your repository
4. Add environment variables in Vercel dashboard
5. Deploy!

### Deploy to Render/Railway

1. Connect your GitHub repository
2. Add environment variables
3. Deploy with build command: `npm run build`
4. Start command: `npm start`

## Features Implemented

### Main Page (Post List)
- Display all posts with name, description, and image (if available)
- Search functionality by post name
- Sort posts alphabetically (A-Z or Z-A)
- Click on post to navigate to edit page
- Delete button with confirmation dialog

### Create Post
- Form with name (required), description (required), and image URL (optional)
- Form validation
- Redirect to post list after creation

### Edit Post
- Load existing post data
- Update name, description, and image
- Form validation
- Redirect to post list after saving

### Delete Post
- Confirmation dialog before deletion
- Remove post from database

## Screenshots

(Add screenshots of your working application here)

## Database Schema

**posts** table:
- `id`: BIGSERIAL (Primary Key)
- `name`: VARCHAR(255) (Required)
- `description`: TEXT (Required)
- `image_url`: TEXT (Optional)
- `created_at`: TIMESTAMPTZ (Auto-generated)
- `updated_at`: TIMESTAMPTZ (Auto-updated)

## Troubleshooting

### TypeScript Errors
The errors showing in the editor will be resolved after running `npm install` to install all dependencies.

### Database Connection Issues
- Verify your Supabase URL and API key in `.env.local`
- Check that Row Level Security policies are set up correctly
- Ensure the posts table exists in your Supabase database

### Image Not Displaying
- Make sure the image URL is valid and publicly accessible
- Check Next.js image configuration in `next.config.js`

## License

MIT

## Author

Student ID: [Your Student ID]
