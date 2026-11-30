# DateYaFate

A Flutter dating app, ported from a Next.js original. It uses Supabase for auth, the database, photo storage and two Edge Functions, and Stream Chat for messaging.

Package name: `datingappflutter`.

## What works

- Email sign up and sign in, with a profile onboarding step
- Discover: like or pass on profiles
- Matches: a mutual like creates a match
- Matches list and one-to-one chat
- Messages tab with your Stream channels
- Profile view and edit, including photo upload

## Project structure

```
lib/
  main.dart                  App entry, Supabase startup
  app.dart                   MaterialApp
  config/
    env.dart                 Build-time keys (--dart-define)
  core/
    supabase_client.dart     Supabase init, `supabase`, `currentUserId`
    theme/app_theme.dart     Theme and brand colour
  common/
    models/user_profile.dart Shared profile model
    utils/                   calculate_age, format_time
  features/
    auth/                    Sign in, sign up, AuthGate
    profile/                 View and edit profile, photo upload
    discover/                Swipe deck, like and pass
    matches/                 Matches list
    chat/                    Stream client, chat screen, messages tab
    home/                    Bottom navigation shell
      provider/              Riverpod providers
      services/              Supabase and Stream calls
      screens/               Widgets

supabase/
  functions/
    _shared/edge.ts          Auth check, JSON helper, Stream client
    stream-token/            Issues a Stream user token
    create-or-get-channel/   Checks the match, then creates the Stream channel
```

A feature only gets the folders it needs. `home` has screens only.

Data flows one way: screen, then provider, then service, then Supabase or Stream. Screens reach services through providers.

## Setup

You need the Flutter SDK (Dart `^3.12.2`), a Supabase project, the Supabase CLI and a Stream app.

### 1. Keys for the app

Create `keys.json` in the project root and add it to `.gitignore`:

```json
{
  "NEXT_PUBLIC_SUPABASE_URL": "https://your-project.supabase.co",
  "NEXT_PUBLIC_SUPABASE_PUBLISHABLE_DEFAULT_KEY": "your-publishable-key",
  "STREAM_API_KEY": "your-stream-api-key"
}
```

Only public keys go in this file. Never put `STREAM_API_SECRET` here.

### 2. Backend

```
supabase link --project-ref your-project-ref
supabase secrets set STREAM_API_KEY=your-stream-api-key STREAM_API_SECRET=your-stream-secret
supabase functions deploy stream-token
supabase functions deploy create-or-get-channel
```

Redeploy both functions after any change under `supabase/functions`, including `_shared`.

### 3. Run

```
flutter pub get
flutter run --dart-define-from-file=keys.json
```

### Tests

```
flutter analyze
flutter test
```

Tests import from `package:datingappflutter/common/utils/...`. If you have older tests that import `utils/`, update the path.

## What the database needs

The app expects these to exist in Supabase:

- Tables `users`, `likes` and `matches` (`user1_id`, `user2_id`, `is_active`)
- A function `get_potential_matches()` that returns the profiles to swipe on
- A trigger `create_match_on_mutual_like` that inserts the match when two users like each other
- A public storage bucket `profile-photos`
- Row level security on all of the above

## TODO

- [ ] **Notifications.** There is no push, no realtime and no notifications table. The person who liked first only finds out about a match when their Matches list reloads. Planned: push for new matches and new messages (Stream push providers plus a Supabase trigger or Realtime), and a Messages unread badge.
- [ ] **Video calls.** Not built in the Flutter app. The Next.js version used Stream Video. Needs the Stream video package, a call token function and a call screen in `features/chat`.
- [ ] **Unmatch and unlike.** Matches can't be ended from the app.
- [ ] **Stream push setup** in the Stream dashboard (depends on notifications).

## Known issues

These came out of a code and database review and are not fixed yet.

- **Privacy:** the `users` select policy is open to every signed-in user, and `get_potential_matches` returns whole rows. Any signed-in user can read other users' email, birthdate and location columns. The app's own queries now select only the columns it shows, but the RPC and the policy still need to be locked down.
- **Self-edit:** a user can update any column on their own row, including `is_verified` and `email`. Restrict updates to the columns the edit screen uses.
- **Silent like failures:** the database blocks same-gender likes with an exception, and the app skips the profile without telling the user.
- **Signup:** two emails with the same prefix can collide on the generated username. With email confirmation on, the gender update right after sign up is likely to fail, because there is no session yet. A half-finished profile can show up in Discover.
- **Stream permissions:** check that the `user` role in the Stream dashboard can't create channels itself. If it can, it bypasses the match check in `create-or-get-channel`.
- **Channel ids:** they come from a 32-bit hash of the two user ids, so two different pairs could in theory collide.
- **Smaller:** `get_potential_matches` has no `ORDER BY`, and profile photos have no size or type limit on the bucket.
