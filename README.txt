CAFE POR FAVOR OWNER STUDIO — SETUP
1. Create a Supabase project. In Authentication settings disable public signups. Create the owner manually in Authentication > Users (confirm email). Copy the user UUID.
2. Run setup.sql once in SQL Editor. Then run the commented INSERT separately with the actual owner UUID.
3. In config.js enter the project URL and publishable (or legacy anon) key. Never use a secret/service_role key.
4. Upload all files and the admin folder to the existing GitHub Pages repository root. Keep the existing custom domain settings. Open https://cafeporfavor.com/admin/ and sign in.
5. Edit menu, food, text and photos, then publish. Refresh the public site. Before first publish, the original menu is used. If the backend cannot be read, the public site falls back to the bundled original content.
6. Test with a signed-out browser: public content should be readable, writes should be rejected. Test owner publishing and photo uploads. Configure password recovery through Supabase administrator tools if needed.
Limitations: this is a section-based editor, not a drag-and-drop page builder. Unpublished changes are in browser memory only. Photo removal unlinks the photo; storage files remain for manual cleanup. No version history, account management or automated password reset UI yet. Supabase integration requires a live project to test. Existing photos and menu are retained, including items without photos.
