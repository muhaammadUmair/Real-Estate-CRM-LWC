@isTest
public class TestTaskTrigger{
    public static testMethod void testschedule() {
        Test.StartTest();
        Pipeline_Report__c pr= new Pipeline_Report__c();
        pr.Name = 'test';
        pr.Attempted_Calls__c = 1;
        pr.Logged_Calls__c = 1;
        pr.Letters_Sent__c = 1;
        pr.Expected_Income__c = 1;
        pr.frequency__c =  'Weekly';
        pr.Meaningful_Discussion__c = 1;
        pr.Listings_Escrow_Goal__c = 1;
        pr.Escrow_Closing_Goal__c = 1;
        pr.Meaningful_Discussion_Proposal_Goal__c = 1;
        pr.Proposals_Listing_Goal__c = 1;
        pr.Avg_Net_Fee_Closing_Goal__c = 1;
        pr.Calls_Meaningful_Discussion_Goal__c = 1;
        pr.Day_of_Year__c = 1;
        pr.Projected_Income__c = 1;
        pr.Attempted_Calls__c = 1;
        pr.Dollars_per_Dial__c = 1;
        pr.Logged_Calls__c = 1;
        pr.Expected_Income__c = 1;
        insert pr; 
        
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        insert Acc;
        
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'Test Name';
        Insert P;
        
        Acc.Current_Updating_Property__c = P.Id;
        update acc;
        
        Log_A_Call__c t = new Log_A_Call__c();
        t.Property__c= P.Id;
        t.Outcome__c = 'Meaningful Discussion';
        t.Follow_Up_Date__c = system.today() + 5;
        t.owner__c = Acc.Id;
        t.Send__c ='yes';
        insert t;
        
        Log_A_Call__c tt = new Log_A_Call__c();
        tt.Property__c= P.Id;
        //tt.Outcome__c = 'Unreachable w/ Provided Info';
        tt.Follow_Up_Date__c = system.today() + 5;
        tt.owner__c = Acc.Id;
        insert tt;
        
        Owner_Attempt__c oa = new Owner_Attempt__c();
        oa.Name = 'test';
        insert oa;
        
        Opportunity op = new Opportunity();
        op.Name = 'test';
        op.Sub_Status__c = 'Completed';
        op.StageName = 'First Meeting';
        op.CloseDate = System.today();
        insert op;
        
        pr.frequency__c = 'Daily';
        pr.Attempted_Calls_Goal__c = 1;
        pr.Avg_Net_Fee_Closing_Goal__c = 1;
        pr.Calls_Meaningful_Discussion_Goal__c = 1;
        pr.Letters_Sent_Goal__c = 1;
        pr.Listings_Escrow_Goal__c = 1;
        pr.Logged_Calls_Goal__c = 1;
        pr.Meaningful_Discussion_Proposal_Goal__c = 1;
        pr.Proposals_Listing_Goal__c = 1;
        pr.Total_Dials_Goal__c = 1;
        update pr;
        
        Task ttt =  new Task();
        ttt.subject = 'Meaningful Discussion';
        insert ttt;
    }
    public static testMethod void testschedule1() {
        Test.StartTest();
        Pipeline_Report__c pr= new Pipeline_Report__c();
        pr.Name = 'test';
        pr.Attempted_Calls__c = 1;
        pr.Logged_Calls__c = 1;
        pr.Letters_Sent__c = 1;
        pr.Expected_Income__c = 1;
        pr.frequency__c =  'Weekly';
        pr.Meaningful_Discussion__c = 1;
        pr.Listings_Escrow_Goal__c = 1;
        pr.Escrow_Closing_Goal__c = 1;
        pr.Meaningful_Discussion_Proposal_Goal__c = 1;
        pr.Proposals_Listing_Goal__c = 1;
        pr.Avg_Net_Fee_Closing_Goal__c = 1;
        pr.Calls_Meaningful_Discussion_Goal__c = 1;
        pr.Day_of_Year__c = 1;
        pr.Projected_Income__c = 1;
        pr.Attempted_Calls__c = 1;
        pr.Dollars_per_Dial__c = 1;
        pr.Logged_Calls__c = 1;
        pr.Expected_Income__c = 1;
        insert pr; 
        
        pr.frequency__c = 'Weekly';
        pr.Attempted_Calls_Goal__c = 1;
        pr.Avg_Net_Fee_Closing_Goal__c = 1;
        pr.Calls_Meaningful_Discussion_Goal__c = 1;
        pr.Letters_Sent_Goal__c = 1;
        pr.Listings_Escrow_Goal__c = 1;
        pr.Logged_Calls_Goal__c = 1;
        pr.Meaningful_Discussion_Proposal_Goal__c = 1;
        pr.Proposals_Listing_Goal__c = 1;
        pr.Total_Dials_Goal__c = 1;
        update pr;
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        insert Acc;
        
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'Test Name';
        Insert P;
        
        Acc.Current_Updating_Property__c = P.Id;
        update acc;
        
        Log_A_Call__c t = new Log_A_Call__c();
        t.Property__c= P.Id;
        t.Outcome__c = 'Meaningful Discussion';
        t.Follow_Up_Date__c = system.today() + 5;
        t.owner__c = Acc.Id;
        t.Send__c ='yes';
        t.Spanish_Speaker__c = true;
        insert t;
        
        Log_A_Call__c tt = new Log_A_Call__c();
        tt.Property__c= P.Id;
        //tt.Outcome__c = 'Unreachable w/ Provided Info';
        tt.Follow_Up_Date__c = system.today() + 5;
        tt.owner__c = Acc.Id;
        t.Spanish_Speaker__c = true;
        insert tt;
        
        Owner_Attempt__c oa = new Owner_Attempt__c();
        oa.Name = 'test';
        insert oa;
        
        Opportunity op = new Opportunity();
        op.Name = 'test';
        op.Sub_Status__c = 'Completed';
        op.StageName = 'Market Analysis';
        op.CloseDate = System.today();
        insert op;
        op.StageName = 'First Meeting';
        //op.Sub_stage__c = 'Incoming';
        update op;
    }
}