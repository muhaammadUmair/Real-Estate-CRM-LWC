@isTest(SeeAllData=true)
public class TestUrlParameter {
    public static testMethod void testschedule() {
        Account acc =  new Account();
        acc.name = 'test';
        insert acc;
        Property__c pro = new Property__c();
        pro.name ='test';
        Pro.Title_Owner__c = Acc.Id;
        insert pro;
        String us = UserInfo.getUserId();
        Letter_Email__c le = new Letter_Email__c();
        le.Letter_Body__c = '(Date)(Client Name)(Address)(City, State ZIP)Dear (Mailing Name),I just wanted to check in and see how things are going with (property address) and if the property is performing as expected.(Agent Name)(Director Name)(Agent Phone)(Director Phone)(Agent Email)(Director Email)';
        le.Name = 'test';
        le.Send_Date__c = system.Today();
        le.Address__c ='test';
        le.City__c ='test';
        le.Mailing_Name__c = 'test';
        le.Agent__c = us;
        le.Property__c = pro.id;
        le.Senior_Director__c = us;
        insert le;
        //Test.setCurrentPageReference(new PageReference('Page.ParamentPDF'));
        //ApexPages.currentPage().getParameters().put('letterid',le.id);
        //System.currentPageReference().getParameters().put('letterid', le.id);
        PageReference pageRef = Page.ParamentPDF;
        test.setCurrentPageReference(pageRef);
        pageRef.getParameters().put('letterid',le.id);
        urlParameter urlP = new urlParameter();
        
    }
     public static testMethod void testschedule1() {
        Account acc =  new Account();
        acc.name = 'test';
        insert acc;
        Property__c pro = new Property__c();
        pro.name ='test';
       
        insert pro;
        String us = UserInfo.getUserId();
        Letter_Preview__c le = new Letter_Preview__c();
        le.letter_html__c = '(Date)(Client Name)(Address)(City, State ZIP)Dear (Mailing Name),I just wanted to check in and see how things are going with (property address) and if the property is performing as expected.(Agent Name)(Director Name)(Agent Phone)(Director Phone)(Agent Email)(Director Email)';
        le.Name = 'test';
        le.External_ID__c = 'test';
        insert le;
        //Test.setCurrentPageReference(new PageReference('Page.ParamentPDF'));
        //ApexPages.currentPage().getParameters().put('letterid',le.id);
        //System.currentPageReference().getParameters().put('letterid', le.id);
        PageReference pageRef = Page.ParamentPDF;
        test.setCurrentPageReference(pageRef);
        pageRef.getParameters().put('letter',le.id);
        urlParameter urlP = new urlParameter();
        
    }
}