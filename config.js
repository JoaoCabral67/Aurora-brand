// ===== EDITE ESTES 3 VALORES =====
const SUPABASE_URL = "https://atohjfbzrgxrvupkupop.supabase.co/rest/v1/";
const SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF0b2hqZmJ6cmd4cnZ1cGt1cG9wIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTc0OTE4MjIsImV4cCI6MjExMzA2NzgyMn0.08JOsKNAOhWU7uoT780Z2DmICAUhB-buLxj2PMigFsE";
const WHATSAPP_NUMERO = "5588992595661"; // 55 + DDD + número, só dígitos
// =================================
const NOME_LOJA = "Aurora brand";
const db = supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
const brl = (n) => Number(n).toLocaleString("pt-BR", { style: "currency", currency: "BRL" });
