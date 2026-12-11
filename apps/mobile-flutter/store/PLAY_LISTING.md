# Play listing — Code's Thinker LMS

**Play Console app ID:** `4972643227704410547`  
**Package:** `com.codesthinker.lms.mobile_flutter`  
**Latest release AAB:** `1.2.6 (8)` — login fail-fast + no post-auth hang (Broken Functionality fix)  
**Previous:** `1.2.5 (7)` / `1.2.4 (6)`  
**Privacy:** https://www.codesthinkerlms.site/privacy  
**Contact:** ayaz@codesthinker.com  
**API (must be online for review):** https://lms-lkza.onrender.com/health  

### Google Play review / test logins (password for all: `codesthinker`)
Use these exact emails in Play Console → App content → App access. Do not use `ak@…`.
| Role on login screen | Email | Notes |
|---|---|---|
| Student | `ali@codesthinker.com` | Courses, fees, tasks |
| Staff (Teacher) | `hassan@codesthinker.com` | Teaching / classes |
| Intern | `usman@codesthinker.com` | Intern track |

## Console
https://play.google.com/console/u/0/developers/8232273867127029569/app/4972643227704410547/app-dashboard

## Short description (≤80 chars)
Learn, attend, pay fees, and track tasks with Code's Thinker LMS.

## Full description
Code's Thinker LMS is the official mobile app for Codes Thinker students, interns, and staff.

- Sign in with your institute account
- View courses, batches, tasks, and progress
- Mark attendance and office check-in (staff)
- Track fees and send payment proofs
- Get notifications for tasks, leave, and messages
- Upload a profile photo used across the app and admin portal

Requires an active Codes Thinker LMS account. Not for public self-signup.

## Status
- [x] App created under HEPTA FILOS
- [x] Store listing (name, short/full desc, icon, feature graphic, 4 screenshots)
- [x] Privacy policy, Ads, Sign-in details, Content rating, Target audience (16+), Data safety
- [x] Government / Financial / Health / Trader / Advertising ID
- [x] Photo & video permissions declaration
- [x] Category Education + store contact
- [x] Closed testing Alpha: 178 countries; testers step marked complete
- [x] Built signed AAB 1.2.2+4 without ACCESS_BACKGROUND_LOCATION / location FGS
- [x] Internal testing updated to 1.2.2 (cleared FOREGROUND_SERVICE_LOCATION from active artifacts)
- [x] Closed testing Alpha draft saved with only 1.2.2 — **in review** (Publishing overview)
- [ ] Production rollout after closed testing approved

## Signing
Upload keystore is local only (gitignored):
`apps/mobile-flutter/android/keystore/codesthinker-lms-upload.jks`
