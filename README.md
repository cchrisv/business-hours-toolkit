# Business Hours Toolkit

A complete suite of four Salesforce Flow invocable actions for working with Business Hours. Deploy all four actions at once to give your Flows full control over business-hours-aware date and time calculations.

**Docs:** [professorflow.com/components/business-hours-toolkit](https://professorflow.com/components/business-hours-toolkit)

## Included Actions

### 1. Add Business Hours

Add an interval of time from a start DateTime, traversing business hours only.

| Parameter | Type | Required | Direction | Description |
|-----------|------|----------|-----------|-------------|
| Start Date | DateTime | Yes | Input | The DateTime to start from |
| Business Hours Id | Text | Yes | Input | The Id of the Business Hours record |
| Interval To Add (Milliseconds) | Number | Yes | Input | The time interval to add in milliseconds |
| Next Business Date | DateTime | — | Output | The resulting DateTime after adding the interval |

[Full docs](https://professorflow.com/components/add-business-hours)

### 2. Calculate Business Hours Difference

Calculate the elapsed time between two DateTimes counting only business hours.

| Parameter | Type | Required | Direction | Description |
|-----------|------|----------|-----------|-------------|
| Business Hours Id | Text | Yes | Input | The Id of the Business Hours record |
| Start Date | DateTime | Yes | Input | The beginning of the time range |
| End Date | DateTime | Yes | Input | The end of the time range |
| Result (in milliseconds) | Number | — | Output | Difference in milliseconds |
| Result (in seconds) | Number | — | Output | Difference in seconds |
| Result (in minutes) | Number | — | Output | Difference in minutes |

[Full docs](https://professorflow.com/components/calculate-business-hours-diff)

### 3. Calculate Is Inside Business Hours

Check whether a given DateTime falls within business hours (holidays included).

| Parameter | Type | Required | Direction | Description |
|-----------|------|----------|-----------|-------------|
| Date | DateTime | Yes | Input | The DateTime to evaluate |
| Business Hours Id | Text | Yes | Input | The Id of the Business Hours record |
| Is within Business Hours? | Boolean | — | Output | True if the DateTime is inside business hours |

[Full docs](https://professorflow.com/components/calculate-is-inside-business-hours)

### 4. Calculate Next Business Date

Find the next DateTime when business hours are open from a given starting point.

| Parameter | Type | Required | Direction | Description |
|-----------|------|----------|-----------|-------------|
| Start Date | DateTime | Yes | Input | The DateTime to evaluate |
| Business Hours Id | Text | Yes | Input | The Id of the Business Hours record |
| Next Business Date | DateTime | — | Output | The next DateTime when business hours are open |

[Full docs](https://professorflow.com/components/calculate-next-business-date)

## Installation

### Deploy via SFDX

```bash
sf project deploy start --source-dir force-app
```

This deploys all four actions and their test classes in a single operation.

### Individual Actions

Each action is also available as a standalone repo if you only need one:

- [add-business-hours](https://github.com/cchrisv/add-business-hours)
- [calculate-business-hours-diff](https://github.com/cchrisv/calculate-business-hours-diff)
- [calculate-is-inside-business-hours](https://github.com/cchrisv/calculate-is-inside-business-hours)
- [calculate-next-business-date](https://github.com/cchrisv/calculate-next-business-date)

## Prerequisites

- A configured **Business Hours** record in Salesforce Setup (Setup > Business Hours)
- API version 66.0 (Spring '26)

## License

MIT
