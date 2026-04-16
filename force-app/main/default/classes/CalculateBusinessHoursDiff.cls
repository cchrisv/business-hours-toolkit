/**
 * CalculateBusinessHoursDiff
 *
 * Salesforce Flow invocable action that calculates the difference between two
 * DateTimes while only counting time within a specified set of Business Hours.
 * Returns the result in milliseconds, seconds, and minutes so downstream Flow
 * logic can use whichever unit is most convenient.
 *
 * Uses the platform-native BusinessHours.diff() method under the hood.
 *
 * @see https://professorflow.com/components/calculate-business-hours-diff
 */
global class CalculateBusinessHoursDiff {

    global class request {
        @InvocableVariable(label='Business Hours Id' description='The record ID of the Business Hours to evaluate against (from Setup > Business Hours)' required=true)
        global String businessHoursId;

        @InvocableVariable(label='Start Date' description='The beginning of the time range to measure' required=true)
        global DateTime startDate;

        @InvocableVariable(label='End Date' description='The end of the time range to measure' required=true)
        global DateTime endDate;
    }

    global class response {
        @InvocableVariable(label='Result (in milliseconds)' description='Difference between start and end dates in milliseconds, counting only business hours')
        global Long diffResult;

        @InvocableVariable(label='Result (in seconds)' description='Difference between start and end dates in seconds, counting only business hours')
        global Long diffResultSec;

        @InvocableVariable(label='Result (in minutes)' description='Difference between start and end dates in minutes, counting only business hours')
        global Long diffResultMin;
    }

    @InvocableMethod(label='Professor Flow | Calculate Business Hours Difference'
        description='Returns the difference in milliseconds, seconds, or minutes between a start and end Datetime based on a specific set of business hours.')
    global static List<response> getMilliSecondDiff(List<request> inputParams) {
        List<response> finalList = new List<response>();

        if (inputParams != null && inputParams.size() > 0) {
            for (request pf : inputParams) {
                Long diffinms = BusinessHours.diff(pf.businessHoursId, pf.startDate, pf.endDate);
                response resp = new response();
                resp.diffResult = diffinms;
                resp.diffResultSec = diffinms / 1000;
                resp.diffResultMin = diffinms / 60000;
                finalList.add(resp);
            }
        }

        return finalList;
    }
}
