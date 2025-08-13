Feature: API de Usuarios - Crear Usuario
  Como un administrador del sistema
  Quiero poder registrar un nuevo usuario con datos válidos
  Para administrar la base de datos de usuarios

  Background:
    * url baseUrl
    * def testData = call read('classpath:com/qa/automation/utils/TestDataGenerator.js')
    * def validUser = testData.generateUser()
    * def invalidUser = testData.generateInvalidUser()
    * def schemas = read('classpath:schemas/user-schemas.json')
    * def userResponseSchema = schemas.userResponseSchema
    * def errorSchema = schemas.errorSchema

  @positive @smoke
  Scenario: Registrar un nuevo usuario con datos válidos
    Given path '/usuarios'
    And request validUser
    When method POST
    Then status 201
    And match response == userResponseSchema
    And match response contains { message: '#string', _id: '#string' }
    And match response.message == 'Cadastro realizado com sucesso'

  @negative
  Scenario: Intentar registrar usuario con datos inválidos
    Given path '/usuarios'
    And request invalidUser
    When method POST
    Then status 400
    And match response contains { nome: '#string', email: '#string', administrador: '#string' }

  @negative
  Scenario: Intentar registrar usuario con email duplicado
    Given path '/usuarios'
    And request validUser
    When method POST
    Then status 201
    * def firstUserId = response._id
    
    Given path '/usuarios'
    And request validUser
    When method POST
    Then status 400
    And match response contains { message: '#string' }
    And match response.message contains 'email'
