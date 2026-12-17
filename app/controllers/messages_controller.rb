# frozen_string_literal: true

class CaptchaError < StandardError; end

class MessagesController < ApplicationController
    include Captcha
    include Throttle

    invisible_captcha only: [:create], honeypot: :subtitle unless Rails.env.test?

    # POST /contacto
    # Crea un mensaje para el usuario que se está contactando.
    # Incluye la validación del módulo Throttle y validación por CAPTCHA
    def create
        @user = set_user
        @message = @user.messages.build message_params
        @show_form = true

        # No hacer la consulta si se hicieron muchas en poco tiempo
        if block_contact?
            @message.errors.add :base, message: I18n.t('contact.error_throttle_html')

            render 'main/contacto', status: :unprocessable_entity
        elsif check_recaptcha(@user) && @user.save
            increment_contact_count

            redirect_to root_path, notice: I18n.t('contact.sent')
        else
            render 'main/contacto', status: :unprocessable_entity
        end
    end

    # Confirmar mensaje si se provee un token de confirmación válido
    # PATCH /messages/confirmation/:confirmation_token
    def confirmation
        @message = Message.find_by confirmation_token: params[:confirmation_token]

        if @message&.confirm
            redirect_to root_path, notice: t('confirmed')
        else
            redirect_to root_path, alert: t('link_broken')
        end
    end

    private

    def message_params
        params.require(:message).permit :content
    end

    def user_params
        params.require(:user).permit :email, :name
    end

    # Crea o busca un usuario con el mail pasado por parámetro,
    # actualiza su nombre y locale.
    def set_user
        user = User.find_or_initialize_by(email: user_params[:email])
        user.name = user_params[:name].strip unless user_params[:name]&.strip.blank?
        user.locale = I18n.locale

        user
    end
end
