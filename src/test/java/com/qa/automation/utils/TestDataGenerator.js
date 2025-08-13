function fn() {
    var faker = Java.type('com.github.javafaker.Faker');
    var fakerInstance = new faker();
    
    var generateUser = function() {
        return {
            nome: fakerInstance.name().fullName(),
            email: fakerInstance.internet().emailAddress(),
            password: fakerInstance.internet().password(8, 16),
            administrador: fakerInstance.random().nextBoolean().toString()
        };
    };
    
    var generateInvalidUser = function() {
        return {
            nome: '',
            email: 'invalid-email',
            password: '123',
            administrador: 'invalid'
        };
    };
    
    var generateUserForUpdate = function() {
        return {
            nome: fakerInstance.name().fullName(),
            email: fakerInstance.internet().emailAddress(),
            password: fakerInstance.internet().password(8, 16),
            administrador: fakerInstance.random().nextBoolean().toString()
        };
    };
    
    return {
        generateUser: generateUser,
        generateInvalidUser: generateInvalidUser,
        generateUserForUpdate: generateUserForUpdate
    };
}
