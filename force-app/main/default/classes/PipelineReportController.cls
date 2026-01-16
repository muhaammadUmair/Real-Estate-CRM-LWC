public class PipelineReportController {
	@AuraEnabled
    public static List<Pipeline_Report__c> getPipelineReport(){
       return [Select Id,frequency__c,Active_Listings__c,Attempted_Calls__c,Attempted_Calls_Goal__c,Avg_Net_Fee_Closing_Goal__c,
               Avg_Net_Fee_Closing_Historical__c,Calls_Meaningful_Discussion_Goal__c,Calls_Meaningful_Discussion_Historical__c,
               Dollars_per_Dial__c,Dollars_per_Dial_Goal__c,Escrow_Closing_Goal__c,Escrow_Closing_Historical__c,Expected_Income__c,
               First_Meetings_Complete__c,First_Meetings_Scheduled__c,In_Escrow__c,Letters_Sent__c,	Letters_Sent_Goal__c,
               Listings_Escrow_Goal__c,Listings_Escrow_Historical__c,Logged_Calls__c,Logged_Calls_Goal__c,Meaningful_Discussion__c,
               Meaningful_Discussion_Proposal_Goal__c,Meaningful_Discussion_Proposal_Historica__c,Non_Contingent__c,Projected_Income__c,
               Proposals_Presented__c,Proposals_Scheduled__c,Proposals_Listing_Goal__c,Proposals_Listing_Historical__c,Total_Dials_Goal__c,
               YTD_Income__c,First_Meetings_Proposal_Summary__c,Meaningful_Discussion_Proposal_Summary__c,Calls_Meaningful_Discussion_Summary__c,
               Total_Dials_Per_Selected__c,Total_Dials__c,Years_Projected_Income__c from Pipeline_Report__c Where OwnerId =: UserInfo.getUserId()];  	
    }
    @AuraEnabled
    public static List<Pipeline_Report__c> getProjectedIncome(){
       return [Select Id,Projected_Income__c from Pipeline_Report__c Where OwnerId =: UserInfo.getUserId() AND frequency__c = 'Daily'];  	
    }
    @AuraEnabled
    public static List<Pipeline_Report__c> getId(){
        try{
            return [Select Id,frequency__c,Attempted_Calls_Goal__c,Avg_Net_Fee_Closing_Goal__c,Calls_Meaningful_Discussion_Goal__c,
                    Logged_Calls_Goal__c,Letters_Sent_Goal__c,Proposals_Listing_Goal__c,Listings_Escrow_Goal__c,Escrow_Closing_Goal__c,
                    Meaningful_Discussion_Proposal_Goal__c,Dollars_per_Dial_Goal__c,Expected_Income__c,Total_Dials_Goal__c,
                    First_Meetings_Proposal_Goal__c,First_Meetings_Proposal_Summary__c,Proposals_Listing_Summary__c,Listings_Escrow_Summary__c,
                    Meaningful_Discussion_Proposal_Summary__c,Calls_Meaningful_Discussion_Summary__c,Escrow_Closing_Summary__c,Total_Dials__c,
                    Projected_Income__c from Pipeline_Report__c Where OwnerId =: UserInfo.getUserId()];
        }
        catch(Exception e){
            return null;
        }
        
    }
    @AuraEnabled
    public static Decimal getActualFee(){
        Decimal actualFee = 0.0;
        List<Pipeline_Property__c> ppc = new List<Pipeline_Property__c>();
        ppc = [Select id,Fee__c from Pipeline_Property__c where OwnerId =: UserInfo.getUserId()];
        for(Pipeline_Property__c pp: ppc)
        {
            actualFee += pp.Fee__c;
        }
        return actualFee;
    }
}