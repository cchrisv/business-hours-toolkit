/**
 * @description Invocable Apex action that calculates the next available business date
 * from a given DateTime, based on a specified Business Hours record. If the given
 * DateTime already falls within business hours, it is returned as-is.
 * Uses the standard Salesforce BusinessHours.nextStartDate() method.
 *
 * @author Professor Flow
 * @date 2026-04-15
 */
global class CalculateNextBusinessDate {

    /**
     * @description Request wrapper containing the inputs for calculating the next business date.
     */
    global class request {
        @InvocableVariable(label='Start Date' description='The DateTime to evaluate. If this falls within business hours, it is returned unchanged.' required=true)
        global DateTime givenDateTime;

        @InvocableVariable(label='Business Hours Id' description='The Id of the BusinessHours record that defines the schedule to evaluate against.' required=true)
        global String businessHoursId;
    }

    /**
     * @description Response wrapper containing the calculated next business date.
     */
    global class response {
        @InvocableVariable(label='Next Business Date' description='The next DateTime when business hours are open, starting from the given Start Date.')
        global DateTime nextAvailableBusinessDate;
    }

    /**
     * @description Starting from the specified target date, returns the next date when
     * business hours are open. If the specified target date falls within business hours,
     * that same date is returned.
     * @param inputParams List of request objects containing Start Date and Business Hours Id
     * @return List of response objects containing the next available business date
     */
    @InvocableMethod(label='Professor Flow | Calculate Next Business Date'
        description='Starting from the specified target date, returns the next date when business hours are open. If the specified target date falls within business hours, this target date is returned.')
    global static List<response> getNextBusinessDate(List<request> inputParams) {
        List<response> responseList = new List<response>();

        if (inputParams == null || inputParams.isEmpty()) {
            return responseList;
        }

        for (request pf : inputParams) {
            DateTime nextDate = BusinessHours.nextStartDate(pf.businessHoursId, pf.givenDateTime);
            response rs = new response();
            rs.nextAvailableBusinessDate = nextDate;
            responseList.add(rs);
        }

        return responseList;
    }
}
