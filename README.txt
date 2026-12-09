IIMK EPGP-18 Quarter V Planner — Cohort Edition

WHAT'S NEW
- Track-first course picker: tap Track 1–5, then select subjects.
- Full course names, codes, faculty and number of scheduled sessions.
- My selected courses drive the personal calendar.
- Cohort Community: IIMK-domain email magic-link sign-in (only @iimk.ac.in), shared student profile, course enrolments and course-wise classmate directory.
- Live refresh: profile and course-enrolment changes are broadcast to signed-in users.
- Student mobile numbers are stored in a separate table and are private to the student by default.
- Existing calendar, event manager and Excel/PDF export remain.

SCHEDULE SOURCE
- Imported from the supplied EPGP-18 QV Platform Schedule.xlsx.
- 336 class-session rows, Tracks 1–5, 12 Dec 2026–26 Mar 2027.
- Course/section entries retain their full course names, codes and faculty as provided in the source workbook.

SUPABASE STATUS — DATABASE ACTIVATED
- Existing Supabase project restored successfully and is ACTIVE_HEALTHY.
- Cohort tables, row-level security policies and Realtime publication have been applied.
- The app is already configured with the project URL and public publishable key.
- Email login is restricted in the app to addresses ending in @iimk.ac.in (example: EIL25ahtaysham@iimk.ac.in).

BEFORE SHARING WITH THE COHORT
1. Host the complete iimk-epgp-premium folder on an HTTPS static host (for example, GitHub Pages, Netlify or Cloudflare Pages). Do not upload only index.html; keep the assets folder beside it.
2. In Supabase Dashboard > Authentication > URL Configuration, set the deployed website URL as the Site URL and add the exact deployed URL (and any required callback path) to Redirect URLs.
3. Confirm Email OTP / magic-link sign-in is enabled. Supabase's default mail service has low sending limits; configure custom SMTP before inviting the whole cohort for reliable delivery.
4. Open the hosted app, sign in with an @iimk.ac.in email, create a test profile and enrol in a course. Use a second IIMK account to verify the directory and live roster update.
5. Share the hosted URL with students only after the two-account test succeeds.

The database is active, but the app is not yet publicly hosted and end-to-end email sign-in has not been tested. Mobile OTP is not enabled; it requires an SMS provider and may incur per-message charges.
SECURITY
- The frontend uses only the Supabase publishable key. Never paste a service_role or secret key into index.html.
- RLS is enabled on all three tables.
- Only authenticated users can see cohort profiles and course enrolments.
- A student can insert/update their own profile and only add/remove their own enrolments.
- Mobile number is held in private_contacts and only its owner can read/update it.
- The shared directory includes name, roll number, section, city, centre and course enrolments, not mobile number. The separate “My Local Student Notes” section remains device-local; use “Cohort Community” for shared records.
- The @iimk.ac.in domain check verifies institute-domain access, not EPGP-18 batch membership by itself. For a strictly closed cohort, add an admin-approved EPGP-18 invite/roll-number verification process before distributing the URL.
- Ask students to enter only information they agree to share with the cohort.

FREE-TIER NOTE
Supabase offers a free tier, but free projects may pause after inactivity and have usage limits. Review current limits before relying on it for an entire cohort. The app needs an internet connection for shared sign-in and live roster updates. Phone-number OTP is not enabled yet; it requires an SMS provider and may incur per-message charges. Local calendar and event data remain browser-local in this version.

OPEN
Open index.html in a modern browser for a local preview. Shared login requires the app to be hosted over HTTPS with its URL allowlisted in Supabase Authentication settings.
