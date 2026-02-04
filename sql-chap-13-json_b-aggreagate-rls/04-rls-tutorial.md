# RLS Tutorial for React Developers (YouTube)

---

# TODO: Project Checklist

## Phase 1: Build the App (Do This First)

### Supabase Setup
- [ ] Create new Supabase project
- [ ] Get project URL and anon key
- [ ] Learn Supabase Auth basics (replaces Clerk for this project)
- [ ] Learn Supabase Auth  link: https://supabase.com/docs/guides/auth/quickstarts/react

### Database
- [ ] Create `profiles` table in Supabase
- [ ] Create `messages` table in Supabase


- [ ] Create two test users (Alice & Bob) via Supabase Auth UI
- [ ] Add seed data (sample messages between Alice & Bob)
- [ ] Test queries in SQL Editor (without RLS)

### React App
- [ ] Create new React/Next.js project
- [ ] Install `@supabase/supabase-js` and `@supabase/auth-helpers-react`
- [ ] Set up Supabase client with env variables
- [ ] Build login page (email/password)
- [ ] Build messages page (list of DMs)
- [ ] Build send message form
- [ ] Test app works WITHOUT RLS (see the security hole)

### RLS (The Tutorial Part)
- [ ] Enable RLS on `messages` table
- [ ] Write SELECT policy for received messages
- [ ] Write SELECT policy for sent messages
- [ ] Write INSERT policy for sending messages
- [ ] Enable RLS on `profiles` table
- [ ] Write policies for profiles
- [ ] Test everything works with RLS

### Repo Prep
- [ ] Clean up code
- [ ] Create `/starter` branch (no RLS)
- [ ] Create `/complete` branch (with RLS)
- [ ] Write README with setup instructions
- [ ] Add `.env.example` file
- [ ] Add SQL files to `/database` folder

---

## Phase 2: Record the Tutorial

### Pre-Recording
- [ ] Practice the demo 2-3 times
- [ ] Pre-write all SQL policies in a notes app (for copy/paste)
- [ ] Set up two browser profiles (Alice & Bob)
- [ ] Set Supabase to dark mode
- [ ] Close unnecessary tabs
- [ ] Test screen recording software

### Recording
- [ ] Record intro (the hook)
- [ ] Record the security hole demo
- [ ] Record RLS explanation
- [ ] Record enabling RLS in Supabase
- [ ] Record writing policies (paste, don't type)
- [ ] Record the "it works" demo
- [ ] Record outro + CTA

### Post-Recording
- [ ] Edit video (cut mistakes, add zooms)
- [ ] Add thumbnail
- [ ] Write description with repo link
- [ ] Add timestamps in description
- [ ] Upload and schedule

---

# Supabase Auth vs Clerk (What You Need to Know)

## Quick Comparison

| Feature | Clerk | Supabase Auth |
|---------|-------|---------------|
| Login/Signup | Yes | Yes |
| OAuth (Google, GitHub) | Yes | Yes |
| Magic Links | Yes | Yes |
| Session Management | Yes | Yes |
| Pre-built UI Components | Yes (better) | Yes (basic) |
| User Management Dashboard | Yes (better) | Yes |
| React Hooks | `useUser()` | `useSession()` |
| Price | Free tier + paid | Free tier + paid |

## The Key Difference

**Clerk:** Auth only. External service. Your database doesn't know about users.

**Supabase Auth:** Auth + users live IN your database. RLS uses `auth.uid()` directly.

```
Clerk:
React → Clerk → Your API → Prisma → Database
                  ↑
           Users live here (separate)


Supabase:
React → Supabase → Database
                      ↑
              Users + Data together (RLS works)
```

## Why Supabase Auth Matters for RLS

```sql
-- This works because auth.uid() is built-in
CREATE POLICY "Users see own messages"
ON messages FOR SELECT
USING (sender_id = auth.uid());
```

With Clerk, you'd need to:
1. Get user ID from Clerk
2. Pass it to your API
3. Manually filter in your queries
4. RLS doesn't help you

## Should You Switch from Clerk?

**Stay with Clerk if:**
- You love Clerk's UI components
- You use Prisma for everything
- You don't need RLS
- Your auth is separate from your database

**Use Supabase Auth if:**
- You want RLS (database-level security)
- You want auth + database in one place
- You're already using Supabase
- You want realtime + auth together

## Code Comparison

**Clerk:**
```javascript
import { useUser } from '@clerk/nextjs'

const { user } = useUser()
// Then manually pass user.id to your API
```

**Supabase:**
```javascript
import { useSession } from '@supabase/auth-helpers-react'

const session = useSession()
// Supabase client automatically includes the user
// RLS just works, no manual passing
```

## Learning Curve

Supabase Client is easy if you know Prisma:

| Prisma | Supabase |
|--------|----------|
| `prisma.messages.findMany()` | `supabase.from('messages').select('*')` |
| `prisma.messages.create({ data })` | `supabase.from('messages').insert(data)` |
| `where: { id: 1 }` | `.eq('id', 1)` |

Takes 30 min to learn. Not a big shift.

## Bottom Line

For this tutorial: Use Supabase Auth (required for `auth.uid()` to work).

For your other projects: Clerk is fine, just know RLS won't be as seamless.

---

## Video Info
- **Target Length:** 12-15 minutes (sweet spot for tutorials)
- **Audience:** React devs who use Supabase or want to learn it
- **Goal:** Understand RLS and implement it in under 15 min

---

## Will This Be a Good Tutorial?

**YES - Here's Why:**

1. **Solves a real problem** - Most React devs handle auth but ignore authorization
2. **Supabase is hot** - Tons of React devs use it, built-in audience
3. **Visual payoff** - Toggle RLS on, data disappears. Satisfying demo.
4. **Underserved topic** - Few beginner-friendly RLS videos exist
5. **Evergreen content** - RLS isn't changing, video stays relevant

**Risks to Avoid:**
- Don't go over 15 min - viewers drop off
- Don't explain SQL basics - assume they know SELECT/INSERT
- Don't build React from scratch - waste of time

---

## Catchy Table Ideas (Pick One Theme)

### Option A: Expense Tracker (Relatable)
```
users: id, email, name
expenses: id, user_id, amount, category, description, date
budgets: id, user_id, category, limit_amount
```
**Hook:** "Can you imagine if anyone could see your spending habits?"

### Option B: Secret Notes App (Privacy Angle)
```
users: id, email, username
notes: id, user_id, title, content, is_private, created_at
```
**Hook:** "Your diary. Your secrets. Let's make sure they stay yours."

### Option C: Team Task Manager (SaaS Feel)
```
users: id, email, role (admin/member)
teams: id, name, owner_id
tasks: id, team_id, assigned_to, title, status, due_date
```
**Hook:** "Build Notion-level security in 10 minutes"

### Option D: DMs / Chat App (Everyone Gets It)
```
users: id, email, username, avatar_url
messages: id, sender_id, receiver_id, content, sent_at, read
```
**Hook:** "Instagram doesn't show you everyone's DMs. Here's how."

### My Pick: Option D (Messages)
- Everyone understands DMs
- Privacy is obvious
- Easy to demo: "Login as Alice, see her messages. Login as Bob, see his."

---

## Video Script Outline

### Intro (0:00 - 1:00)
"What if I told you that most apps have a security hole where User A can see User B's private data just by changing a number in the URL?"

"Today I'm going to show you how to fix this with ONE feature in Supabase called Row Level Security - and it takes 5 minutes to set up."

"Clone the repo in the description, let's go."

---

### The Problem (1:00 - 3:00)

**Show the app:**
- Login as Alice
- See Alice's messages
- Open Network tab, find the API call
- Change user_id to Bob's ID
- See Bob's messages

**Say:** "This is broken. Authentication tells us WHO you are. But we never told the database WHAT you can see. That's authorization. Let's fix it."

---

### What is RLS? (3:00 - 4:30)

**Simple explanation:**
"RLS is like an automatic WHERE clause that runs on EVERY query."

"Instead of writing `WHERE user_id = current_user` in every API call, you write it ONCE as a policy, and the database enforces it forever."

**Show diagram:**
```
Without RLS:
SELECT * FROM messages → Returns ALL messages (bad)

With RLS:
SELECT * FROM messages → Returns only YOUR messages (good)
```

---

### Setup in Supabase (4:30 - 6:00)

1. Open Supabase Dashboard
2. Go to Authentication → Users (show Alice and Bob exist)
3. Go to Table Editor → Show messages table
4. Point out: "Right now, no security"

**Run query in SQL Editor:**
```sql
SELECT * FROM messages;
-- Returns everything - this is the problem
```

---

### Enable RLS (6:00 - 7:00)

**In Supabase UI:**
1. Go to messages table
2. Click "RLS Disabled" button
3. Toggle ON

**Show the result:**
"Now if I query messages... ZERO rows. RLS blocks everything by default. We need a policy."

---

### Create Your First Policy (7:00 - 10:00)

**Policy 1: See your own received messages**
```sql
CREATE POLICY "Users see their own messages"
ON messages
FOR SELECT
USING (receiver_id = auth.uid());
```

**Explain:**
- `auth.uid()` = Supabase gives you the logged-in user's ID automatically
- `USING` = the filter that runs on every SELECT

**Demo:**
- Login as Alice in app
- See only messages sent TO Alice
- Login as Bob
- See only messages sent TO Bob

"Same query. Different results. The database knows who you are."

---

### Add More Policies (10:00 - 12:00)

**Policy 2: See messages you SENT**
```sql
CREATE POLICY "Users see messages they sent"
ON messages
FOR SELECT
USING (sender_id = auth.uid());
```

**Policy 3: Insert your own messages only**
```sql
CREATE POLICY "Users send as themselves"
ON messages
FOR INSERT
WITH CHECK (sender_id = auth.uid());
```

**Quick demo:** Try to insert a message as someone else → BLOCKED

---

### Recap & Outro (12:00 - 13:00)

**Quick recap:**
1. RLS = database-level security
2. Enable it with one toggle
3. Write policies with `USING` (for reading) and `WITH CHECK` (for writing)
4. `auth.uid()` is your best friend in Supabase

**Call to action:**
"The repo is in the description. Star it if this helped. Next video: role-based policies for admin dashboards."

---

## Repo Structure

```
rls-tutorial/
├── README.md
├── database/
│   ├── 01-setup-tables.sql      ← Run this first
│   ├── 02-seed-data.sql         ← Sample users & messages
│   └── 03-rls-policies.sql      ← We write this together
├── app/                          ← Pre-built React app
│   ├── src/
│   └── package.json
└── .env.example
```

---

## SQL Files for Repo

### 01-setup-tables.sql
```sql
-- Users are handled by Supabase Auth, but we need a profiles table
CREATE TABLE profiles (
    id UUID REFERENCES auth.users PRIMARY KEY,
    username TEXT UNIQUE,
    avatar_url TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Messages table
CREATE TABLE messages (
    id SERIAL PRIMARY KEY,
    sender_id UUID REFERENCES profiles(id),
    receiver_id UUID REFERENCES profiles(id),
    content TEXT NOT NULL,
    sent_at TIMESTAMP DEFAULT NOW(),
    read BOOLEAN DEFAULT FALSE
);
```

### 02-seed-data.sql
```sql
-- Note: Run this AFTER creating two users via Supabase Auth UI
-- Replace these UUIDs with your actual user IDs from auth.users

INSERT INTO profiles (id, username) VALUES
('alice-uuid-here', 'alice'),
('bob-uuid-here', 'bob');

INSERT INTO messages (sender_id, receiver_id, content) VALUES
('alice-uuid', 'bob-uuid', 'Hey Bob, how are you?'),
('bob-uuid', 'alice-uuid', 'Good! Working on RLS today'),
('alice-uuid', 'bob-uuid', 'Nice, me too!'),
('bob-uuid', 'alice-uuid', 'This is a secret message');
```

### 03-rls-policies.sql (What you code live)
```sql
-- Enable RLS
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

-- Policy: See messages you received
CREATE POLICY "Users see received messages"
ON messages FOR SELECT
USING (receiver_id = auth.uid());

-- Policy: See messages you sent
CREATE POLICY "Users see sent messages"
ON messages FOR SELECT
USING (sender_id = auth.uid());

-- Policy: Can only send as yourself
CREATE POLICY "Users send as themselves"
ON messages FOR INSERT
WITH CHECK (sender_id = auth.uid());

-- Policy: Anyone can see profiles
CREATE POLICY "Profiles are public"
ON profiles FOR SELECT
USING (true);

-- Policy: Users update own profile
CREATE POLICY "Users update own profile"
ON profiles FOR UPDATE
USING (id = auth.uid());
```

---

## Thumbnail Ideas

1. Lock icon + Supabase logo + "RLS" text
2. Two user avatars with a wall between them
3. "Your Data is NOT Safe" with red X
4. Split screen: "Without RLS" (scary) vs "With RLS" (safe)

---

## Video Title Options

1. "Supabase RLS in 10 Minutes - Protect Your React App"
2. "Row Level Security Explained for React Developers"
3. "Your Supabase App Has a Security Hole (Here's the Fix)"
4. "Stop Leaking User Data - RLS Tutorial for Beginners"
5. "The #1 Security Feature Every Supabase Dev Needs"

---

## Notes for Recording

- Use Supabase dark mode (looks better on video)
- Zoom in on SQL editor when typing
- Have two browser profiles ready (Alice & Bob)
- Pre-write the policies in a notes app, paste don't type
- Keep energy up, this is a short video

---

## Follow-up Video Ideas

1. "Role-Based Access Control with RLS" (admin/user/moderator)
2. "Multi-Tenant Apps with RLS" (SaaS isolation)
3. "RLS Performance Tips" (indexes, avoiding slow policies)
4. "RLS + Edge Functions" (server-side Supabase)

---

## Why Not Prisma for This Tutorial?

**Prisma bypasses RLS by default** - It uses a direct connection with the `postgres` role (superuser), which ignores RLS policies completely.

**For this tutorial:** Use Supabase JS client only. Simple, RLS just works.

**For your real projects:** You can use both:

| Use Case | Tool |
|----------|------|
| Complex queries, joins, migrations, types | Prisma |
| Auth, RLS, realtime, storage | Supabase Client |

---

## Quick Reference: Supabase Client Basics

```javascript
// Setup
import { createClient } from '@supabase/supabase-js'
const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY)

// Auth
await supabase.auth.signUp({ email, password })
await supabase.auth.signInWithPassword({ email, password })
await supabase.auth.signOut()
const { data: { user } } = await supabase.auth.getUser()

// Queries (RLS applies automatically)
const { data } = await supabase.from('messages').select('*')
const { data } = await supabase.from('messages').select('*').eq('id', 1)
const { data } = await supabase.from('messages').insert({ content: 'Hello' })
const { data } = await supabase.from('messages').update({ read: true }).eq('id', 1)
const { data } = await supabase.from('messages').delete().eq('id', 1)
```

---

## Resources

- [Supabase Docs - RLS](https://supabase.com/docs/guides/auth/row-level-security)
- [Supabase Docs - Auth](https://supabase.com/docs/guides/auth)
- [Supabase JS Client](https://supabase.com/docs/reference/javascript/introduction)
- [Supabase + Next.js Guide](https://supabase.com/docs/guides/getting-started/quickstarts/nextjs)
