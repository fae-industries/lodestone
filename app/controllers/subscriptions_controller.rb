class SubscriptionsController < ApplicationController
  def new
    @locale = 'na'
    @destination = 'discord'
    @categories = {}

    # Set default categories
    %w(topics maintenance updates developers).each do |category|
      @categories[category] ||= '1'
    end
  end
end
