public class LeadScoringHandler {

    public static void calculateScore(List<Lead> leads) {
        
        for (Lead ld : leads) {
            Integer score = 0;

            // +30 if Annual Revenue > 100,000
            if (ld.AnnualRevenue != null && ld.AnnualRevenue > 100000) {
                score += 30;
            }

            // +20 if Employees > 100
            if (ld.NumberOfEmployees != null && ld.NumberOfEmployees > 100) {
                score += 20;
            }

            // +20 if Industry is Technology
            if (ld.Industry == 'Technology') {
                score += 20;
            }

            // +15 if Lead Source is Web
            if (ld.LeadSource == 'Web') {
                score += 15;
            }

            // +15 if Rating is Hot
            if (ld.Rating == 'Hot') {
                score += 15;
            }

            // Write score to field
            ld.Lead_Score__c = score;

            // Write category based on score
            if (score >= 70) {
                ld.Score_Category__c = 'Hot';
            } else if (score >= 40) {
                ld.Score_Category__c = 'Warm';
            } else {
                ld.Score_Category__c = 'Cold';
            }
        }
    }
}