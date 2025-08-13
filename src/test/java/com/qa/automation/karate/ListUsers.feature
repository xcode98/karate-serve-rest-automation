Feature: API de Usuarios - Listar Usuarios
  Como un administrador del sistema
  Quiero poder obtener la lista de todos los usuarios
  Para administrar la base de datos de usuarios

  Background:
    * url baseUrl
    * def schemas = read('classpath:schemas/user-schemas.json')
    * def userListSchema = schemas.userListSchema
    * def userSchema = schemas.userSchema

  @positive @smoke
  Scenario: Obtener lista de todos los usuarios
    Given path '/usuarios'
    When method GET
    Then status 200
    And match response == userListSchema
    And match response.usuarios[*] contains userSchema
    And match response contains { usuarios: '#array', quantidade: '#number' }
    And match response.usuarios[*] contains { _id: '#string', nome: '#string', email: '#string', password: '#string', administrador: '#string' }
