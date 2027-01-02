class SubscriptionsController < ApplicationController
  def new
    # TODO: Restore form fields after navigating back from Patreon. This should override defaults.

    @locale = 'na'
    @destination = 'discord'
    @categories = {}

    # Set default categories
    %w(topics maintenance updates developers).each do |category|
      @categories[category] ||= '1'
    end
  end
end
