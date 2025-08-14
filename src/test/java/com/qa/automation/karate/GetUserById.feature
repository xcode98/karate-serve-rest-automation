Feature: API de Usuarios - Buscar Usuario por ID
  Como un administrador del sistema
  Quiero poder buscar un usuario específico por su ID
  Para administrar la base de datos de usuarios

  Background:
    * url baseUrl
    * def testData = call read('classpath:com/qa/automation/utils/TestDataGenerator.js')
    * def validUser = testData.generateUser()
    * def schemas = read('classpath:schemas/user-schemas.json')
    * def userSchema = schemas.userSchema
    * def idValidationErrorSchema = schemas.idValidationErrorSchema

  @positive @smoke
  Scenario: Buscar un usuario específico por su ID
    Given path '/usuarios'
    And request validUser
    When method POST
    Then status 201
    * def userId = response._id
    
    Given path '/usuarios/' + userId
    When method GET
    Then status 200
    And match response == userSchema
    And match response contains { _id: '#string', nome: '#string', email: '#string', password: '#string', administrador: '#string' }
    And match response._id == userId

  @negative
  Scenario: Intentar buscar usuario con ID inexistente
    Given path '/usuarios/inexistent-id-12345'
    When method GET
    Then status 400
    And match response == idValidationErrorSchema
