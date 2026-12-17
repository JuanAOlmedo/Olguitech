# olguitech.com
Repositorio para [olguitech.com](https://olguitech.com). Permite publicar artículos categorizados, manejar contactos y enviar newsletters a través de una interfaz de administrador, así como acceder como usuario a los artículos y contactarse con la empresa.

<img width="1478" height="944" alt="Captura del sitio de Olguitech" src="https://github.com/user-attachments/assets/d54bf7ed-227e-435a-ab28-f1ef14be23b0" />

La app usa Ruby on Rails en el backend y Hotwire (Stimulus y Turbo) en el frontend. Usa CSS personalizado, con elementos tomados de Bulma y Bootstrap y con íconos de Tabler Icons.

Para correr la app en desarrollo, basta con instalar el bundle con `bundle install` y ejecutar `rails server`. Se pueden ejecutar los tests con `rails test`, o `rails test:all` para incluir tests de sistema. Para probar a enviar correos desde la aplicación, usar [mailcatcher](https://mailcatcher.me/).
