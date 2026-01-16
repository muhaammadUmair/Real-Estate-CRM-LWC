@isTest
public class TestPropertySearchSchedular{
    public static testMethod void testschedule() {

        Test.StartTest();
        PropertySearch_Schedular sh1 = new PropertySearch_Schedular();

        String sch = '0 0 23 * * ?'; system.schedule('Test Territory Check', sch, sh1); 
        Test.stopTest(); 
    }
}