import ballerina/http;

# In-memory storage for trials
Trial[] trials = [
    {
        id: 1,
        nctId: "NCT05566789",
        title: "SGLT2i Outcomes in CKD Stage 3",
        condition: "Type 2 diabetes mellitus",
        phase: "Phase III",
        status: "Recruiting",
        principalInvestigator: "Dr. Amina Perera",
        startDate: {year: 2023, month: 9, day: 1},
        endDate: (),
        siteDistanceKm: 12.4,
        eligibilitySummary: "Adults 40-75 with type 2 diabetes and eGFR 45-60"
    },
    {
        id: 2,
        nctId: "NCT07654321",
        title: "GLP-1 RA Renal Outcomes Registry",
        condition: "Type 2 diabetes mellitus",
        phase: "Phase II",
        status: "Recruiting",
        principalInvestigator: "Dr. Liam Chen",
        startDate: {year: 2024, month: 2, day: 12},
        endDate: {year: 2025, month: 5, day: 30},
        siteDistanceKm: 14.9,
        eligibilitySummary: "T2D adults with eGFR 30-60 on stable metformin"
    },
    {
        id: 3,
        nctId: "NCT09999888",
        title: "CardioHealth Outcomes Study",
        condition: "Hypertension",
        phase: "Phase III",
        status: "Completed",
        principalInvestigator: "Dr. Amina Perera",
        startDate: {year: 2021, month: 5, day: 1},
        endDate: {year: 2023, month: 3, day: 10},
        siteDistanceKm: 52.0,
        eligibilitySummary: "Adults with resistant hypertension"
    }
];

service / on new http:Listener(servicePort) {

    # Get service capabilities
    # + return - Service metadata information
    resource function get services() returns ServiceInfo {
        return {
            name: "Clinical Research Services",
            description: "Provides planning and day-to-day management for clinical trials.",
            capabilities: [
                "Study design consultation",
                "Site coordination",
                "Regulatory submission support",
                "Participant recruitment"
            ]
        };
    }

    # List all clinical trials
    # + return - Array of clinical trials
    resource function get trials() returns Trial[] {
        return trials;
    }

    # Create a new clinical trial
    # + trialCreate - Trial creation payload
    # + return - Created trial or error response
    resource function post trials(@http:Payload TrialCreate trialCreate) returns Trial|http:Created {
        int nextId = getNextTrialId();
        string nctId = trialCreate.nctId ?: string `NCT${nextId.toString().padStart(8, "0")}`;

        Trial newTrial = {
            id: nextId,
            nctId: nctId,
            title: trialCreate.title,
            condition: trialCreate.condition,
            phase: trialCreate.phase,
            status: trialCreate.status,
            principalInvestigator: trialCreate.principalInvestigator,
            startDate: trialCreate.startDate,
            endDate: trialCreate.endDate,
            siteDistanceKm: (),
            eligibilitySummary: ()
        };

        trials.push(newTrial);

        return http:CREATED;
    }

    # Retrieve a single trial by ID
    # + trialId - Trial identifier
    # + return - Trial details or not found error
    resource function get trials/[int trialId]() returns Trial|http:NotFound {
        foreach Trial trial in trials {
            if trial.id == trialId {
                return trial;
            }
        }

        return http:NOT_FOUND;
    }
}

# Get the next available trial ID
# + return - Next trial ID
function getNextTrialId() returns int {
    int maxId = 0;
    foreach Trial trial in trials {
        if trial.id > maxId {
            maxId = trial.id;
        }
    }
    return maxId + 1;
}

public function main() returns error? {
    // Service will start automatically
}