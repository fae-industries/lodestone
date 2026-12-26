module SubscriptionsHelper
  def locale_options
    options_for_select([
      ['North America', 'na'],
      ['Europe / Oceania', 'eu'],
      ['France', 'fr'],
      ['Deutschland', 'de'],
      ['日本', 'jp'],
    ])
  end

  def destination_options
    options_for_select([
      [t('subscribe.destinations.discord'), 'discord'],
      [t('subscribe.destinations.rss'), 'rss'],
    ])
  end
end
