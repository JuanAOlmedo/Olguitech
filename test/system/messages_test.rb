# frozen_string_literal: true

require 'application_system_test_case'

# Testea los dos flujos de contacto posibles.
class MessagesTest < ApplicationSystemTestCase
    test 'should be able to contact when registered user' do
        visit '/es/contacto'

        fill_in 'message_content', with: 'Question'
        fill_in 'user_email', with: 'test1@test.com'

        assert_difference('User.count', 0) do
            assert_difference('Message.count', 1) do
                click_on 'Preguntar'
                sleep(1)
            end
        end

        assert_selector 'p', text: 'Gracias por su mensaje. Nos pondremos en contacto pronto.'
    end

    test 'should be able to contact when new user' do
        visit root_url

        click_on 'Contacto'

        fill_in 'message_content', with: 'Question'
        fill_in 'user_email', with: 'test3@test.com'

        assert_difference('User.count', 1) do
            assert_difference('Message.count', 1) do
                click_on 'Preguntar'
                sleep(1)
            end
        end

        assert_selector 'p', text: 'Gracias por su mensaje. Nos pondremos en contacto pronto.'
    end
end
