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


## TODO

- [ ] **Notifications.** There is no push, no realtime and no notifications table. The person who liked first only finds out about a match when their Matches list reloads. Planned: push for new matches and new messages (Stream push providers plus a Supabase trigger or Realtime), and a Messages unread badge.
- [ ] **Video calls.** Not built in the Flutter app. The Next.js version used Stream Video. Needs the Stream video package, a call token function and a call screen in `features/chat`.
- [ ] **Unmatch and unlike.** Matches can't be ended from the app.
- [ ] **Stream push setup** in the Stream dashboard (depends on notifications).


