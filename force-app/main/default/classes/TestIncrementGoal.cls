@isTest
public class TestIncrementGoal {
public static testMethod void testschedule() {
        Test.StartTest();
    	Pipeline_Report__c prc= new Pipeline_Report__c();
        prc.Name = 'test';
        prc.Attempted_Calls__c = 1;
        prc.Logged_Calls__c = 1;
        prc.Letters_Sent__c = 1;
        prc.Expected_Income__c = 1;
        prc.frequency__c =  'Weekly';
        prc.YTD_Income__c = 1;
        prc.Dollars_per_Dial_Goal__c = 1;
        prc.Projected_Income__c = 1;
        insert prc;                         
        
        Pipeline_Report__c prc1= new Pipeline_Report__c();
        prc1.Name = 'test';
        prc1.Attempted_Calls__c = 1;
        prc1.Logged_Calls__c = 1;
        prc1.Letters_Sent__c = 1;
        prc1.Expected_Income__c = 1;
        prc1.frequency__c =  'Monthly';
        prc1.YTD_Income__c = 1;
        prc1.Dollars_per_Dial_Goal__c = 1;
    	prc1.Projected_Income__c = 1;
        insert prc1;
    
        Pipeline_Report__c prc2= new Pipeline_Report__c();
        prc2.Name = 'test';
        prc2.Attempted_Calls__c = 1;
        prc2.Logged_Calls__c = 1;
        prc2.Letters_Sent__c = 1;
        prc2.Expected_Income__c = 1;
        prc2.frequency__c =  'Yearly';
        prc2.YTD_Income__c = 1;
        prc2.Dollars_per_Dial_Goal__c = 1;
        prc2.Projected_Income__c = 1;
        insert prc2;
    
        Pipeline_Report__c pr= new Pipeline_Report__c();
        pr.Name = 'test';
        pr.Attempted_Calls__c = 1;
        pr.Logged_Calls__c = 1;
        pr.Letters_Sent__c = 1;
        pr.Expected_Income__c = 1;
        pr.frequency__c =  'Weekly';
        pr.YTD_Income__c = 1;
        pr.Dollars_per_Dial_Goal__c = 1;
        pr.Projected_Income__c = 1;
        insert pr;
        
        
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
        pr.YTD_Income__c = 1;
        pr.Dollars_per_Dial_Goal__c = 1;
        pr.Projected_Income__c = 1;
        pr.Calls_Meaningful_Discussion_Summary__c = 1;
    	pr.Meaningful_Discussion_Proposal_Summary__c = 1;
    	pr.First_Meetings_Proposal_Summary__c = 1;
    	pr.Proposals_Listing_Summary__c = 1;
    	pr.Listings_Escrow_Summary__c = 1;
    	pr.Years_Projected_Income__c = 1;
    	pr.Escrow_Closing_Summary__c = 1;
    	pr.Escrow_Closing_Goal__c = 1;
        pr.First_Meetings_Proposal_Goal__c =1;
        pr.Logged_Calls_Goal__c =1;
        pr.Attempted_Calls_Goal__c =1;
        pr.Total_Dials_Per_Selected__c = 1;
        update pr;
    }
    
}