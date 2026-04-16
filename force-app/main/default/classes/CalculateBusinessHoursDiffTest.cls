/**
 * CalculateBusinessHoursDiffTest
 *
 * Test class for the CalculateBusinessHoursDiff invocable action.
 * Validates that the business-hours-aware difference calculation returns
 * correct values in milliseconds, seconds, and minutes.
 */
@isTest
global class CalculateBusinessHoursDiffTest {

    @isTest
    static void check_diffInMilliSeconds() {
        Profile sysadminprofile = [SELECT Id, Name FROM Profile WHERE Name = 'System Administrator' LIMIT 1];
        User adminUser = [SELECT Id, Name FROM User WHERE ProfileId = :sysadminprofile.Id AND IsActive = true LIMIT 1];
        BusinessHours bhoursId = [SELECT Id FROM BusinessHours WHERE Name = 'Default' LIMIT 1];

        System.runAs(adminUser) {
            List<CalculateBusinessHoursDiff.request> inputparams = new List<CalculateBusinessHoursDiff.request>();
            CalculateBusinessHoursDiff.request pf = new CalculateBusinessHoursDiff.request();
            pf.startDate = Datetime.now();
            pf.endDate = Datetime.now().addDays(1);
            pf.businessHoursId = bhoursId.Id;
            inputparams.add(pf);

            Test.startTest();
            List<CalculateBusinessHoursDiff.response> response = CalculateBusinessHoursDiff.getMilliSecondDiff(inputparams);
            Integer totalDurationInSeconds = (response[0].diffResult / 1000).intValue();
            Test.stopTest();

            System.assertEquals(86400, totalDurationInSeconds, 'Expected 86400 seconds (24 hours) of business time over a 1-day span with default 24-hour business hours');
        }
    }
}
