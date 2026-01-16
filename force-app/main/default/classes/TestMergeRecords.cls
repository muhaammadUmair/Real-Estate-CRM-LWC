@isTest(SeeAllData=true)
public class TestMergeRecords {
    public static testMethod void testschedule(){
        Account acc = new Account();
        acc.Name = 'test';
        insert acc;
        Account acc1 = new Account();
        acc1.Name = 'test1';
        insert acc1;
        List<String> str = new List<String>();
        str.add(acc1.Id);
        MergeRecords.getDuplicatAccounts(1);
        MergeRecords.mergeSelectedRecords(acc.Id, str);
    }
}