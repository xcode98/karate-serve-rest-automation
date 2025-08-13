function fn() {
    var cleanupTestData = function(userIds) {
        if (userIds && userIds.length > 0) {
            for (var i = 0; i < userIds.length; i++) {
                var userId = userIds[i];
                if (userId) {
                    try {
                        karate.http('DELETE', baseUrl + '/usuarios/' + userId);
                    } catch (e) {
                        karate.log('Error cleaning up user: ' + userId + ', Error: ' + e.message);
                    }
                }
            }
        }
    };
    
    var cleanupSingleUser = function(userId) {
        if (userId) {
            try {
                karate.http('DELETE', baseUrl + '/usuarios/' + userId);
                karate.log('Successfully cleaned up user: ' + userId);
            } catch (e) {
                karate.log('Error cleaning up user: ' + userId + ', Error: ' + e.message);
            }
        }
    };
    
    return {
        cleanupTestData: cleanupTestData,
        cleanupSingleUser: cleanupSingleUser
    };
}
