/**
 * @description Test class for CalculateNextBusinessDate invocable action.
 * Verifies that the action correctly returns the next available business date
 * using the default Business Hours record.
 *
 * @author Professor Flow
 * @date 2026-04-15
 */
@IsTest
private class CalculateNextBusinessDateTest {

    /**
     * @description Verifies that calling the invocable with a valid DateTime
     * and the default Business Hours Id returns a non-null next business date.
     */
    @IsTest
    static void testGetNextBusinessDate() {
        BusinessHours defaultBH = [SELECT Id FROM BusinessHours WHERE IsDefault = true LIMIT 1];

        CalculateNextBusinessDate.request req = new CalculateNextBusinessDate.request();
        req.givenDateTime = DateTime.newInstance(2026, 4, 15, 10, 0, 0);
        req.businessHoursId = defaultBH.Id;

        List<CalculateNextBusinessDate.request> requests = new List<CalculateNextBusinessDate.request>{ req };

        Test.startTest();
        List<CalculateNextBusinessDate.response> responses = CalculateNextBusinessDate.getNextBusinessDate(requests);
        Test.stopTest();

        System.assertNotEquals(null, responses, 'Response list should not be null');
        System.assertEquals(1, responses.size(), 'Should return exactly one response');
        System.assertNotEquals(null, responses[0].nextAvailableBusinessDate, 'Next business date should not be null');
    }

    /**
     * @description Verifies that passing an empty list returns an empty response.
     */
    @IsTest
    static void testEmptyInput() {
        List<CalculateNextBusinessDate.request> requests = new List<CalculateNextBusinessDate.request>();

        Test.startTest();
        List<CalculateNextBusinessDate.response> responses = CalculateNextBusinessDate.getNextBusinessDate(requests);
        Test.stopTest();

        System.assertNotEquals(null, responses, 'Response list should not be null');
        System.assertEquals(0, responses.size(), 'Should return zero responses for empty input');
    }

    /**
     * @description Verifies that passing null returns an empty response.
     */
    @IsTest
    static void testNullInput() {
        Test.startTest();
        List<CalculateNextBusinessDate.response> responses = CalculateNextBusinessDate.getNextBusinessDate(null);
        Test.stopTest();

        System.assertNotEquals(null, responses, 'Response list should not be null');
        System.assertEquals(0, responses.size(), 'Should return zero responses for null input');
    }

    /**
     * @description Verifies bulk processing works correctly with multiple requests.
     */
    @IsTest
    static void testBulkProcessing() {
        BusinessHours defaultBH = [SELECT Id FROM BusinessHours WHERE IsDefault = true LIMIT 1];

        List<CalculateNextBusinessDate.request> requests = new List<CalculateNextBusinessDate.request>();

        for (Integer i = 0; i < 5; i++) {
            CalculateNextBusinessDate.request req = new CalculateNextBusinessDate.request();
            req.givenDateTime = DateTime.newInstance(2026, 4, 15 + i, 10, 0, 0);
            req.businessHoursId = defaultBH.Id;
            requests.add(req);
        }

        Test.startTest();
        List<CalculateNextBusinessDate.response> responses = CalculateNextBusinessDate.getNextBusinessDate(requests);
        Test.stopTest();

        System.assertEquals(5, responses.size(), 'Should return five responses for five inputs');
        for (CalculateNextBusinessDate.response res : responses) {
            System.assertNotEquals(null, res.nextAvailableBusinessDate, 'Each response should have a next business date');
        }
    }
}
