import { authenticate, json, streamServer } from "../_shared/edge.ts";

Deno.serve(async (req) => {
  try {
    const auth = await authenticate(req);
    if (!auth) return json({ error: "Unauthorized" }, 401);
    const { supabase, user } = auth;

    const { data: profile } = await supabase
      .from("users")
      .select("full_name, avatar_url")
      .eq("id", user.id)
      .single();
    if (!profile) return json({ error: "Profile not found" }, 404);

    const stream = streamServer();
    const userImage = profile.avatar_url ?? undefined;

    await stream.upsertUser({
      id: user.id,
      name: profile.full_name,
      image: userImage,
    });

    return json({
      token: stream.createToken(user.id),
      userId: user.id,
      userName: profile.full_name,
      userImage,
    });
  } catch (error) {
    console.error("stream-token failed:", error);
    return json({ error: "Failed to create token" }, 500);
  }
});
