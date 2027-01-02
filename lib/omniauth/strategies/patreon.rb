require 'omniauth-oauth2'

# TODO: convert this to a gem
module OmniAuth
  module Strategies
    class Patreon < OmniAuth::Strategies::OAuth2
      option :name, 'patreon'

      option :client_options, {
        site: 'https://www.patreon.com',
        authorize_url: 'oauth2/authorize',
        token_url: 'api/oauth2/token'
      }

      option :authorize_options, [:scope]

      uid { raw_info.dig('data', 'id') }

      info do
        {
          id: raw_info.dig('data', 'id'),
          memberships: raw_info.dig('included').map do |membership|
            {
              id: membership['id'],
              attributes: {
                lifetime_support_cents: membership.dig('attributes', 'lifetime_support_cents')
              }
            }
          end
        }
      end

      extra do
        {
          raw_info: raw_info
        }
      end

      def raw_info
        # With just the identity scope, this should only include the campaign for the configured credentials
        @raw_info ||= access_token.get('/api/oauth2/v2/identity?include=memberships.campaign&fields[member]=lifetime_support_cents').parsed
      end
    end
  end
end
