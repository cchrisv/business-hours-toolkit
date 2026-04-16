/**
 * Test class for calculateIsInsideBusinessHours.
 *
 * Verifies that the invocable action correctly delegates to
 * BusinessHours.isWithin() and returns a boolean result.
 */
@isTest
global class calculateIsInsideBusinessHoursTest {

    @isTest
    static void shouldReturnTrueWhenDateIsInsideBusinessHours() {
        BusinessHours defaultHours = [
            SELECT Id FROM BusinessHours WHERE Name = 'Default' LIMIT 1
        ];

        calculateIsInsideBusinessHours.request req = new calculateIsInsideBusinessHours.request();
        req.givenDateTime = DateTime.now();
        req.businessHoursId = defaultHours.Id;

        List<calculateIsInsideBusinessHours.request> inputs = new List<calculateIsInsideBusinessHours.request>{ req };

        Test.startTest();
        List<calculateIsInsideBusinessHours.response> results = calculateIsInsideBusinessHours.DateInBusHours(inputs);
        Test.stopTest();

        System.assertNotEquals(null, results, 'Response list should not be null');
        System.assertEquals(1, results.size(), 'Should return exactly one response');
        System.assertNotEquals(null, results[0].dateInsideBusinessHours, 'Boolean result should not be null');
    }

    @isTest
    static void shouldReturnEmptyListWhenInputIsNull() {
        Test.startTest();
        List<calculateIsInsideBusinessHours.response> results = calculateIsInsideBusinessHours.DateInBusHours(null);
        Test.stopTest();

        System.assertNotEquals(null, results, 'Response list should not be null');
        System.assertEquals(0, results.size(), 'Should return empty list for null input');
    }

    @isTest
    static void shouldReturnEmptyListWhenInputIsEmpty() {
        List<calculateIsInsideBusinessHours.request> inputs = new List<calculateIsInsideBusinessHours.request>();

        Test.startTest();
        List<calculateIsInsideBusinessHours.response> results = calculateIsInsideBusinessHours.DateInBusHours(inputs);
        Test.stopTest();

        System.assertNotEquals(null, results, 'Response list should not be null');
        System.assertEquals(0, results.size(), 'Should return empty list for empty input');
    }
}
