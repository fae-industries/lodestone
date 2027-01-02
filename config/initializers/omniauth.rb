require Rails.root.join('lib/omniauth/strategies/patreon')

Rails.application.config.middleware.use OmniAuth::Builder do
  provider :patreon,
    Rails.application.credentials.dig(:patreon, :client_id),
    Rails.application.credentials.dig(:patreon, :client_secret),
    scope: 'identity'
end

OmniAuth.config.request_validation_phase = OmniAuth::AuthenticityTokenProtection.new(key: :_csrf_token)
