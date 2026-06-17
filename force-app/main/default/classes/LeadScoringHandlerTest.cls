@isTest
public class LeadScoringHandlerTest {

    @isTest
    static void testHotLead() {
        Lead ld = new Lead(
            FirstName = 'Test',
            LastName = 'Hot Lead',
            Company = 'Tech Corp',
            Industry = 'Technology',
            LeadSource = 'Web',
            AnnualRevenue = 200000,
            NumberOfEmployees = 500,
            Rating = 'Hot'
        );

        Test.startTest();
        insert ld;
        Test.stopTest();

        Lead result = [SELECT Lead_Score__c, Score_Category__c FROM Lead WHERE Id = :ld.Id];
        System.assertEquals(100, result.Lead_Score__c, 'Score should be 100');
        System.assertEquals('Hot', result.Score_Category__c, 'Category should be Hot');
    }

    @isTest
    static void testWarmLead() {
        Lead ld = new Lead(
            FirstName = 'Test',
            LastName = 'Warm Lead',
            Company = 'Some Corp',
            Industry = 'Technology',
            LeadSource = 'Web',
            AnnualRevenue = 50000,
            NumberOfEmployees = 50
        );

        Test.startTest();
        insert ld;
        Test.stopTest();

        Lead result = [SELECT Lead_Score__c, Score_Category__c FROM Lead WHERE Id = :ld.Id];
        System.assertEquals(35, result.Lead_Score__c, 'Score should be 35');
        System.assertEquals('Cold', result.Score_Category__c, 'Category should be Cold');
    }

    @isTest
    static void testColdLead() {
        Lead ld = new Lead(
            FirstName = 'Test',
            LastName = 'Cold Lead',
            Company = 'Random Corp'
        );

        Test.startTest();
        insert ld;
        Test.stopTest();

        Lead result = [SELECT Lead_Score__c, Score_Category__c FROM Lead WHERE Id = :ld.Id];
        System.assertEquals(0, result.Lead_Score__c, 'Score should be 0');
        System.assertEquals('Cold', result.Score_Category__c, 'Category should be Cold');
    }

    @isTest
    static void testBulkLeads() {
        List<Lead> leads = new List<Lead>();
        for (Integer i = 0; i < 200; i++) {
            leads.add(new Lead(
                FirstName = 'Bulk',
                LastName = 'Lead ' + i,
                Company = 'Corp ' + i,
                Industry = 'Technology',
                LeadSource = 'Web'
            ));
        }

        Test.startTest();
        insert leads;
        Test.stopTest();

        List<Lead> results = [SELECT Lead_Score__c FROM Lead WHERE FirstName = 'Bulk'];
        System.assertEquals(200, results.size(), 'All 200 leads should be inserted');
    }
}