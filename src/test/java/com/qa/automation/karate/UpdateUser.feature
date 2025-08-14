Feature: API de Usuarios - Actualizar Usuario
  Como un administrador del sistema
  Quiero poder actualizar la información de un usuario existente
  Para administrar la base de datos de usuarios

  Background:
    * url baseUrl
    * def testData = call read('classpath:com/qa/automation/utils/TestDataGenerator.js')
    * def validUser = testData.generateUser()
    * def userForUpdate = testData.generateUserForUpdate()
    * def schemas = read('classpath:schemas/user-schemas.json')
    * def userUpdateResponseSchema = schemas.userUpdateResponseSchema
    * def userCreateResponseSchema = schemas.userCreateResponseSchema

  @positive @smoke
  Scenario: Actualizar la información de un usuario existente
    Given path '/usuarios'
    And request validUser
    When method POST
    Then status 201
    * def userId = response._id
    
    Given path '/usuarios/' + userId
    And request userForUpdate
    When method PUT
    Then status 200
    And match response == userUpdateResponseSchema
    And match response.message == 'Registro alterado com sucesso'

  @negative
  Scenario: Intentar actualizar usuario con ID inexistente
    Given path '/usuarios/inexistent-id-12345'
    And request userForUpdate
    When method PUT
    Then status 201
    And match response == userCreateResponseSchema
