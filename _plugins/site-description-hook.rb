# Polyglot builds each language with the same site config, so the English
# pages, feed and JSON-LD would get the Czech `description`. While the
# English version is built, `description_en` takes its place.

Jekyll::Hooks.register :site, :post_read do |site|
  next unless site.respond_to?(:active_lang)

  site.config['description_default'] ||= site.config['description']
  translated = site.config["description_#{site.active_lang}"]
  site.config['description'] = translated || site.config['description_default']
end
