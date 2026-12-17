# frozen_string_literal: true

# Guarda mensajes de contacto de usuarios.
# Los mensajes pueden ser confirmados mediante un link que le llega
# al mail a los usuarios.
class Message < ApplicationRecord
    LINK_PATTERN = %r/https?:\/\/|www\.|ftps?:\/\/|\.[a-z]{2,}\/|[a-z]+\.com/i

    belongs_to :user
    after_commit :send_mail, on: :create
    validates :content, format: {
        without: LINK_PATTERN
    }, length: { maximum: 2000 }

    has_secure_token :confirmation_token

    # Mandar un mail tanto al usuario como al administrador sobre el nuevo mensaje
    def send_mail
        MessageMailer.user_mail(user, self).deliver_later
        MessageMailer.admin_mail(user, self).deliver_later
    end

    def confirm
        return true if confirmed?

        self.confirmed_at = Time.now

        return if id.nil?

        save
    end

    def confirmed?
        !!confirmed_at
    end
end
