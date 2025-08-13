package com.qa.automation.karate;

import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.Test;

/**
 * Test Runner para la suite de pruebas de la API de Usuarios
 * Ejecuta todos los feature files de Karate
 */
public class UsersAPITestRunner {

    @Test
    void testAllFeatures() {
        // Ejecutar todos los feature files
        Karate.run("ListUsers.feature", "CreateUser.feature", "GetUserById.feature", "UpdateUser.feature", "DeleteUser.feature")
                .tags("~@ignore")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate testListUsers() {
        return Karate.run("ListUsers.feature")
                .tags("~@ignore")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate testCreateUser() {
        return Karate.run("CreateUser.feature")
                .tags("~@ignore")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate testGetUserById() {
        return Karate.run("GetUserById.feature")
                .tags("~@ignore")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate testUpdateUser() {
        return Karate.run("UpdateUser.feature")
                .tags("~@ignore")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate testDeleteUser() {
        return Karate.run("DeleteUser.feature")
                .tags("~@ignore")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate testSmokeTests() {
        return Karate.run("ListUsers.feature", "CreateUser.feature", "GetUserById.feature", "UpdateUser.feature", "DeleteUser.feature")
                .tags("@smoke")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate testPositiveScenarios() {
        return Karate.run("ListUsers.feature", "CreateUser.feature", "GetUserById.feature", "UpdateUser.feature", "DeleteUser.feature")
                .tags("@positive")
                .relativeTo(getClass());
    }

    @Karate.Test
    Karate testNegativeScenarios() {
        return Karate.run("ListUsers.feature", "CreateUser.feature", "GetUserById.feature", "UpdateUser.feature", "DeleteUser.feature")
                .tags("@negative")
                .relativeTo(getClass());
    }
}
