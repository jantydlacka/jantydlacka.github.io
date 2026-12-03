# Polyglot renders pages without a `lang` front matter (home, tags, 404)
# into every language but leaves page.lang empty, so the theme falls back
# to site.lang and /en/ pages get <html lang="cs">. The render payload of
# a page is built before this hook runs, so it is set there as well.
# Posts and tabs are left out: they carry their own lang, and a post
# without one falls back to /en/ with Czech content.

Jekyll::Hooks.register :pages, :pre_render do |page, payload|
  active_lang = page.site.respond_to?(:active_lang) ? page.site.active_lang : nil
  next unless active_lang

  page.data['lang'] ||= active_lang
  payload['page']['lang'] ||= active_lang
end
