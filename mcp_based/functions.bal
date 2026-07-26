import ballerinax/github;
import ballerina/log;

function fetchIssueCount(string owner, string repo, "open"|"closed"|"all" state) returns int|error {
    int pageNum = 1;
    int totalCount = 0;
    while true {
        github:Issue[] issues = check githubClient->/repos/[owner]/[repo]/issues(
            state = state,
            perPage = 100,
            page = pageNum
        );
        int batchSize = issues.length();
        totalCount += batchSize;
        if batchSize < 100 {
            break;
        }
        pageNum += 1;
    }
    return totalCount;
}

function logIssueCounts(IssueCounts counts) {
    log:printInfo("Daily GitHub Issue Count Report",
        date = counts.date,
        repository = counts.repository,
        openIssues = counts.openCount,
        closedIssues = counts.closedCount,
        totalIssues = counts.totalCount
    );
}
