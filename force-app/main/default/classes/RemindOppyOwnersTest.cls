@isTest(SeeAllData=true)
private class RemindOppyOwnersTest {
    
    public static String CRON_EXP = '0 0 0 15 3 ? 2022';
    static testmethod void testScheduledJob() {
        // Create some out of date Opportunity records
        List<Property__c> opptys = new List<Property__c>();
        for (Integer i=0; i<10; i++) {
            Property__c prop = new Property__c(
                Name = 'Opportunity ' + i
                //LastModifiedDate = closeDate
            );
            opptys.add(prop);
        }
        insert opptys;
        
        // Get the IDs of the opportunities we just inserted
        Map<Id, Property__c> opptyMap = new Map<Id, Property__c>(opptys);
        List<Id> opptyIds = new List<Id>(opptyMap.keySet());
        Test.startTest();
        // Schedule the test job
        String jobId = System.schedule('ScheduledApexTest',
            CRON_EXP, 
            new RerunGBDOnProperties());         
        Test.stopTest();    
    }
}