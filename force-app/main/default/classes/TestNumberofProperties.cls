@isTest
public class TestNumberofProperties {
    // Dummy CRON expression: midnight on March 15.
    // Because this is a test, job executes
    // immediately after Test.stopTest().
    public static String CRON_EXP = '0 0 0 15 3 ? 2023';
    static testmethod void testScheduledJob() {
        // Create some out of date Opportunity records
        List<Account> opptys = new List<Account>();
        Date closeDate = Date.today().addDays(-7);
        for (Integer i=0; i<10; i++) {
            Account o = new Account(
                Name = 'Opportunity ' + i
            );
            opptys.add(o);
        }
        insert opptys;
        Test.startTest();
        // Schedule the test job
        String jobId = System.schedule('ScheduledApexTest',
            CRON_EXP, 
            new NumberofProperties());         
        Test.stopTest();
    }
}