import ballerina/log;
import ballerina/time;

public function main() returns error? {
    time:Civil civilTime = time:utcToCivil(time:utcNow());
    string dateStr = string `${civilTime.year}-${civilTime.month}-${civilTime.day}`;

    log:printInfo("Fetching GitHub issue counts", repository = string `${repoOwner}/${repoName}`, date = dateStr);

    int openCount = check fetchIssueCount(repoOwner, repoName, "open");
    int closedCount = check fetchIssueCount(repoOwner, repoName, "closed");
    int totalCount = openCount + closedCount;

    IssueCounts counts = {
        date: dateStr,
        repository: string `${repoOwner}/${repoName}`,
        openCount: openCount,
        closedCount: closedCount,
        totalCount: totalCount
    };

    logIssueCounts(counts);
}
