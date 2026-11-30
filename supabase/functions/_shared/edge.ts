import { createClient } from "npm:@supabase/supabase-js@2";
import { StreamChat } from "npm:stream-chat@9.56.1";

export function json(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });
}

export async function authenticate(req: Request) {
  const authHeader = req.headers.get("Authorization");
  if (!authHeader) return null;

  const supabase = createClient(
    Deno.env.get("SUPABASE_URL")!,
    Deno.env.get("SUPABASE_ANON_KEY")!,
    { global: { headers: { Authorization: authHeader } } },
  );

  const { data: { user } } = await supabase.auth.getUser(
    authHeader.replace("Bearer ", ""),
  );
  return user ? { supabase, user } : null;
}

export function streamServer() {
  return StreamChat.getInstance(
    Deno.env.get("STREAM_API_KEY")!,
    Deno.env.get("STREAM_API_SECRET")!,
  );
}
