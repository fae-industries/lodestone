class SubscriptionsController < ApplicationController
  def new
    # Set default categories
    %i(topics maintenance updates developers).each do |category|
      params[category] ||= '1'
    end
  end
end
