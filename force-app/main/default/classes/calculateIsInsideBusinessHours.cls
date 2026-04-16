/**
 * Invocable Apex action that checks whether a given DateTime falls within
 * the active window of a specified Business Hours record.  Holidays defined
 * on the Business Hours record are taken into account.
 *
 * Use this in Flows to gate time-sensitive logic — for example, only send
 * a notification if the current time is inside support hours, or route a
 * case differently after hours.
 */
global class calculateIsInsideBusinessHours {

    global class request {
        @InvocableVariable(label='Date' description='The DateTime to evaluate against the business hours window' required=true)
        global DateTime givenDateTime;

        @InvocableVariable(label='Business Hours Id' description='The Salesforce record ID of the Business Hours to check against (from Setup > Business Hours)' required=true)
        global String businessHoursId;
    }

    global class response {
        @InvocableVariable(label='Is within Business Hours?' description='True if the given DateTime falls inside the specified business hours; false otherwise')
        global Boolean dateInsideBusinessHours;
    }

    @InvocableMethod(label='Professor Flow | Calculate if Date is Inside Business Hours'
        description='Returns true if the specified target date occurs within business hours. Holidays are included in the calculation.')
    global static List<response> DateInBusHours(List<request> inputParams) {
        List<response> responseList = new List<response>();

        if (inputParams == null || inputParams.isEmpty()) {
            return responseList;
        }

        for (request pf : inputParams) {
            response rs = new response();
            rs.dateInsideBusinessHours = BusinessHours.isWithin(pf.businessHoursId, pf.givenDateTime);
            responseList.add(rs);
        }

        return responseList;
    }
}
