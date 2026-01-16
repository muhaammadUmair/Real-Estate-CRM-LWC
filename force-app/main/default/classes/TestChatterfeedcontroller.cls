@isTest(SeeAllData=true)
public class TestChatterfeedcontroller {
public static testMethod void testschedule() {
        Account acc =  new Account();
        acc.name = 'test';
        insert acc;
        Property__c pro = new Property__c();
        pro.name ='test';
        Pro.Title_Owner__c = Acc.Id;
        insert pro;
        String us = UserInfo.getUserId();
        PageReference pageRef = Page.ParamentPDF;
        test.setCurrentPageReference(pageRef);
        pageRef.getParameters().put('letterid','abc');
        Chatterfeedcontroller urlP = new Chatterfeedcontroller();
        
    }
}