# frozen_string_literal: true

require 'application_system_test_case'

class UsersTest < ApplicationSystemTestCase
    test 'editing user' do
        user = users(:one)
        new_name = "new #{user.name}"
        new_company = 'new company'

        visit edit_user_url(id: user.id, edit_token: user.edit_token)

        fill_in 'Nombre', with: new_name
        fill_in 'Empresa', with: new_company
        click_on 'Editar cuenta'

        assert_selector 'p', text: 'Usuario editado exitosamente'

        user.reload

        assert_equal new_name, user.name
        assert_equal new_company, user.company
    end

    test 'deleting user' do
        user = users(:one)

        assert_difference('User.count', -1) do
            visit edit_user_url(id: user.id, edit_token: user.edit_token)
            accept_confirm do
                click_on 'Eliminar cuenta'
            end
        end
    end
end
