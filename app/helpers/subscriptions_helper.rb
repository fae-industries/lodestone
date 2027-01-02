module SubscriptionsHelper
  def locale_options(selected = nil)
    options_for_select([
      ['North America', 'na'],
      ['Europe / Oceania', 'eu'],
      ['France', 'fr'],
      ['Deutschland', 'de'],
      ['日本', 'jp'],
    ], selected)
  end

  def destination_options(selected = nil)
    options_for_select([
      [t('subscribe.destinations.discord'), 'discord'],
      [t('subscribe.destinations.rss'), 'rss'],
    ], selected)
  end

  def patreon_url
    'https://www.patreon.com/cw/raelys'
  end
end
