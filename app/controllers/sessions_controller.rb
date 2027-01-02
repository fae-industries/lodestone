class SessionsController < ApplicationController
  def create
    membership = request.env['omniauth.auth'].info.memberships[0]

    unless membership.present?
      session[:expedient] = false
      flash[:error] = I18n.t('subscribe.error.not_expedient_eligible')
      return redirect_to root_path
    end

    amount = membership.attributes.lifetime_support_cents

    if amount > 500
      session[:expedient] = true
      flash[:success] = I18n.t('subscribe.success.expedient')
    else
      session[:expedient] = false
      flash[:error] = I18n.t('subscribe.error.not_expedient_eligible')
    end

    redirect_to root_path
  end

  def failure
    redirect_to root_path
  end
end
