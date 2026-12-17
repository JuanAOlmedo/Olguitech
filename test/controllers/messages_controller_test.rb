# frozen_string_literal: true

require 'test_helper'

class MessagesControllerTest < ActionDispatch::IntegrationTest
    test 'should confirm user with valid token' do
        message = users(:one).messages.first
        message.regenerate_confirmation_token

        get confirm_message_path(confirmation_token: message.confirmation_token)

        assert_redirected_to root_path
        I18n.locale = :es
        assert_equal I18n.t('confirmed'), flash[:notice]
        assert message.reload.confirmed?
    end

    test 'should not confirm user with invalid token' do
        message = users(:one).messages.first
        message.regenerate_confirmation_token

        get confirm_message_path(confirmation_token: 'invalid_token')

        assert_redirected_to root_path
        I18n.locale = :es
        assert_equal I18n.t('link_broken'), flash[:alert]
    end
end
