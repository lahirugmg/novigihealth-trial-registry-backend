import ballerina/time;

# Service information record
public type ServiceInfo record {|
    string name;
    string description;
    string[] capabilities;
|};

# Clinical trial record
public type Trial record {|
    int id;
    string nctId;
    string title;
    string condition;
    string phase;
    string status;
    string principalInvestigator;
    time:Date startDate;
    time:Date? endDate;
    float? siteDistanceKm;
    string? eligibilitySummary;
|};

# Trial creation payload record
public type TrialCreate record {|
    string? nctId;
    string title;
    string condition;
    string phase;
    string status;
    string principalInvestigator;
    time:Date startDate;
    time:Date? endDate;
|};

# Error response record
public type ErrorResponse record {|
    string detail;
|};