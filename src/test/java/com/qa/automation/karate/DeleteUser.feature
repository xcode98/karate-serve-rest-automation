Feature: API de Usuarios - Eliminar Usuario
  Como un administrador del sistema
  Quiero poder eliminar un usuario del sistema
  Para administrar la base de datos de usuarios

  Background:
    * url baseUrl
    * def testData = call read('classpath:com/qa/automation/utils/TestDataGenerator.js')
    * def validUser = testData.generateUser()
    * def schemas = read('classpath:schemas/user-schemas.json')
    * def userDeleteResponseSchema = schemas.userDeleteResponseSchema

  @positive @smoke
  Scenario: Eliminar un usuario del sistema
    Given path '/usuarios'
    And request validUser
    When method POST
    Then status 201
    * def userId = response._id
    
    Given path '/usuarios/' + userId
    When method DELETE
    Then status 200
    And match response == userDeleteResponseSchema
    And match response.message == 'Registro excluído com sucesso'

  @negative
  Scenario: Intentar eliminar usuario con ID inexistente
    Given path '/usuarios/inexistent-id-12345'
    When method DELETE
    Then status 200
    And match response == userDeleteResponseSchema
