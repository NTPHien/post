# POST MANAGEMENT APPLICATION - EXAM REPORT

**Student ID**: [Replace with your Student ID - e.g., QE123456]  
**Date**: November 12, 2025

---

## 1. GitHub Repository Link

**Repository URL**: [Your GitHub Repository URL Here]

**Status**: Public Repository ✓

---

## 2. Deployed Website Link

**Live Demo URL**: [Your Vercel/Render/Railway URL Here]

**Status**: Deployed and Accessible ✓

---

## 3. Features Implemented

### ✅ Main Page (Post List Page)
- Display all posts with:
  - Post name (Required field)
  - Post description (Required field)
  - Post image (Optional - displays if available)
- **Search functionality**: Search posts by name in real-time
- **Sort functionality**: Toggle between A-Z and Z-A alphabetical sorting
- **Responsive grid layout**: Cards adapt to screen size (mobile, tablet, desktop)
- **Interactive cards**: Click on any post to navigate to edit page
- **Delete functionality**: Delete button on each card with confirmation dialog

### ✅ Create Post Page
- Form with three fields:
  - **Name** (Required with validation)
  - **Description** (Required with validation)
  - **Image URL** (Optional)
- Form validation: Shows error if required fields are empty
- Success handling: Redirects to post list after successful creation
- Error handling: Displays user-friendly error messages
- Cancel button to return to post list

### ✅ Edit Post Page
- Loads existing post data automatically
- Editable fields:
  - Name
  - Description
  - Image URL
- Form validation on submit
- Save changes and redirect to post list
- Cancel button to return without saving

### ✅ Delete Post
- Delete button on each post card
- Confirmation dialog before deletion
- Prevents accidental deletions
- Updates list immediately after deletion

### ✅ Additional Features
- **Material UI Design**: Modern, professional interface
- **Responsive Design**: Works on all device sizes
- **Loading States**: Shows loading indicators during data fetch
- **Error Handling**: User-friendly error messages
- **TypeScript**: Full type safety throughout the application

---

## 4. Technology Stack

### Frontend
- **Framework**: Next.js 14 (App Router with React 18)
- **UI Library**: Material UI (MUI) v5
- **Language**: TypeScript
- **Styling**: Material UI Components + Emotion

### Backend
- **API**: Next.js API Routes (serverless functions)
- **Database**: Supabase (PostgreSQL)
- **ORM/Client**: Supabase JavaScript Client

### Deployment
- **Hosting**: [Vercel/Render/Railway - specify which one you used]
- **Database**: Supabase Cloud (Free Tier)

---

## 5. Screenshots

### Main Page - Post List
[Insert screenshot showing post list with search and sort features]

**Description**: Homepage displaying all posts in a responsive grid layout with search bar and sort toggle buttons.

---

### Create Post Page
[Insert screenshot of create post form]

**Description**: Form for creating a new post with name, description, and optional image URL fields.

---

### Edit Post Page
[Insert screenshot of edit post form with data loaded]

**Description**: Edit form pre-populated with existing post data, allowing users to modify all fields.

---

### Delete Confirmation Dialog
[Insert screenshot of delete confirmation dialog]

**Description**: Confirmation dialog that appears before deleting a post to prevent accidental deletions.

---

### Search Functionality
[Insert screenshot showing search results]

**Description**: Search feature filtering posts by name in real-time.

---

### Sort Functionality
[Insert screenshot showing sorted posts]

**Description**: Posts sorted alphabetically (A-Z or Z-A) using toggle buttons.

---

## 6. Steps to Run the App Locally

### Prerequisites
- Node.js (v18 or higher)
- npm or yarn package manager
- Supabase account (free at https://supabase.com)

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone [your-repository-url]
   cd PR
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Setup Supabase**
   - Create a new project at https://supabase.com
   - Go to Project Settings > API
   - Copy your Project URL and anon/public key
   - In SQL Editor, run the schema from `supabase-schema.sql`

4. **Configure environment variables**
   ```bash
   # Copy the example file
   copy .env.local.example .env.local
   
   # Edit .env.local and add your Supabase credentials:
   NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
   ```

5. **Run the development server**
   ```bash
   npm run dev
   ```

6. **Open in browser**
   - Navigate to http://localhost:3000
   - You should see the Post Management application

### Building for Production

```bash
# Create production build
npm run build

# Start production server
npm start
```

---

## 7. Database Schema

### Posts Table Structure

```sql
Table: posts
├── id              BIGSERIAL PRIMARY KEY
├── name            VARCHAR(255) NOT NULL
├── description     TEXT NOT NULL
├── image_url       TEXT (nullable)
├── created_at      TIMESTAMPTZ DEFAULT NOW()
└── updated_at      TIMESTAMPTZ DEFAULT NOW()

Indexes:
- PRIMARY KEY on id
- INDEX on name (for search optimization)

Row Level Security: ENABLED
Policy: Allow all operations (for demo purposes)
```

---

## 8. API Endpoints

### GET /api/posts
- **Description**: Fetch all posts with optional search and sort
- **Query Parameters**:
  - `search` (optional): Search by post name
  - `sort` (optional): "asc" or "desc" for sorting
- **Response**: Array of post objects

### POST /api/posts
- **Description**: Create a new post
- **Body**: `{ name: string, description: string, image_url?: string }`
- **Response**: Created post object

### GET /api/posts/[id]
- **Description**: Get a single post by ID
- **Response**: Post object

### PUT /api/posts/[id]
- **Description**: Update a post
- **Body**: `{ name: string, description: string, image_url?: string }`
- **Response**: Updated post object

### DELETE /api/posts/[id]
- **Description**: Delete a post
- **Response**: Success message

---

## 9. Project Structure

```
PR/
├── src/
│   ├── app/
│   │   ├── api/posts/           # API routes
│   │   │   ├── route.ts         # GET all, POST new
│   │   │   └── [id]/route.ts    # GET, PUT, DELETE by ID
│   │   ├── posts/
│   │   │   ├── create/page.tsx  # Create post page
│   │   │   └── [id]/page.tsx    # Edit post page
│   │   ├── layout.tsx           # Root layout with MUI theme
│   │   └── page.tsx             # Home page (list)
│   └── lib/
│       └── supabase.ts          # Supabase client config
├── .env.local                   # Environment variables
├── package.json                 # Dependencies
├── tsconfig.json                # TypeScript config
├── next.config.js               # Next.js config
├── supabase-schema.sql          # Database schema
└── README.md                    # Documentation
```

---

## 10. Challenges and Solutions

### Challenge 1: Image URL Validation
**Problem**: Users could enter invalid image URLs  
**Solution**: Added optional image field with URL validation and graceful error handling

### Challenge 2: Real-time Search
**Problem**: Search causing too many API calls  
**Solution**: Implemented useEffect hook that fetches posts when search term changes

### Challenge 3: Responsive Design
**Problem**: Layout breaking on mobile devices  
**Solution**: Used Material UI Grid system with responsive breakpoints

---

## 11. Future Enhancements

- [ ] Image upload functionality (instead of just URL)
- [ ] User authentication and authorization
- [ ] Pagination for large datasets
- [ ] Post categories/tags
- [ ] Rich text editor for descriptions
- [ ] Image optimization and compression
- [ ] Advanced filtering options

---

## 12. Conclusion

This project successfully implements a full-stack post management application meeting all the requirements specified in the PRN232 Practical Exam. The application features a modern, responsive UI built with Material UI, a robust backend powered by Next.js API routes and Supabase, and includes all CRUD operations with proper validation and error handling.

The application is deployed and accessible online, with the complete source code available in a public GitHub repository.

---

**Submitted by**: [Your Name]  
**Student ID**: [Your Student ID]  
**Date**: November 12, 2025
