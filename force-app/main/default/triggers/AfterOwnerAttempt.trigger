trigger AfterOwnerAttempt on Owner_Attempt__c (After insert,before update) {
    Decimal Multipler;
    User us = new User();
    List<Pipeline_Report__c> pr = new List<Pipeline_Report__c>(); 
    List<Pipeline_Report__c> prlist = new List<Pipeline_Report__c>();
    //us = [Select id,Name, SmallPhotoUrl, FullPhotoUrl From User Where id =: UserInfo.getUserId() Limit 1];
    //pr = [Select id,CreatedById from Pipeline_Report__c]; 
    //if(pr.CreatedById != null && pr.CreatedById != '')
    integer totalRows = Trigger.New.Size();
    System.debug('totalRows'+totalRows);
    try{
        pr = [Select id,Frequency__c,Listings_Escrow_Goal__c,Escrow_Closing_Goal__c,Meaningful_Discussion_Proposal_Goal__c,
              Proposals_Listing_Goal__c,Avg_Net_Fee_Closing_Goal__c,Calls_Meaningful_Discussion_Goal__c,Day_of_Year__c,
              Projected_Income__c,Attempted_Calls__c,Dollars_per_Dial__c,Logged_Calls__c,Expected_Income__c,Total_Dials__c
              from Pipeline_Report__c where OwnerId =: UserInfo.getUserId()]; 
        System.debug('totalppprrrr'+pr);
        for(Pipeline_Report__c p: pr){
            if(p.Frequency__c == 'Daily'){
                Multipler = 260;
            }
            if(p.Frequency__c == 'Weekly'){
                Multipler = 260;
                Multipler = Multipler/5;
            }
            if(p.Frequency__c == 'Monthly'){
                Multipler = 260;
                Multipler = Multipler/21.66;
            }
            if(p.Frequency__c == 'Yearly'){
                Multipler = 260;
                Multipler = Multipler/260;
            }
            if(p.Attempted_Calls__c != null){
                p.Attempted_Calls__c += totalRows;
                if(p.Logged_Calls__c != null && p.Expected_Income__c != null){
                    Decimal a = p.Attempted_Calls__c + p.Logged_Calls__c;
                    p.Total_Dials__c = a;
                    p.Projected_Income__c = a*p.Dollars_per_Dial__c;
                    /*p.Expected_Income__c = CalculateWorkingDays.getExpectedIncome(p.Day_of_Year__c,p.Frequency__c,a,p.Listings_Escrow_Goal__c,p.Escrow_Closing_Goal__c,p.Meaningful_Discussion_Proposal_Goal__c,p.Proposals_Listing_Goal__c,p.Avg_Net_Fee_Closing_Goal__c,p.Calls_Meaningful_Discussion_Goal__c);
                    a = a*Multipler;
                    p.Dollars_per_Dial__c = p.Expected_Income__c/a;*/
                }
            }
            else{
                p.Attempted_Calls__c = 1;
                if(p.Logged_Calls__c != null && p.Expected_Income__c != null){Decimal a = p.Attempted_Calls__c + p.Logged_Calls__c;p.Total_Dials__c = a;p.Projected_Income__c = a*p.Dollars_per_Dial__c;
                    /*p.Expected_Income__c = CalculateWorkingDays.getExpectedIncome(p.Day_of_Year__c,p.Frequency__c,a,p.Listings_Escrow_Goal__c,p.Escrow_Closing_Goal__c,p.Meaningful_Discussion_Proposal_Goal__c,p.Proposals_Listing_Goal__c,p.Avg_Net_Fee_Closing_Goal__c,p.Calls_Meaningful_Discussion_Goal__c);a = a*Multipler;p.Dollars_per_Dial__c = p.Expected_Income__c/a;
                    System.debug('p.Dollars_per_Dial__c'+p.Dollars_per_Dial__c);*/
                }
            }
            System.debug('totalppp'+p);
        }        
    }
    catch(Exception e){
        /*Pipeline_Report__c temp = new Pipeline_Report__c();
temp.Attempted_Calls__c = totalRows;
temp.frequency__c = 'Daily';
pr.add(temp);
temp = new Pipeline_Report__c();
temp.Attempted_Calls__c = totalRows;
temp.frequency__c = 'Weekly';
pr.add(temp);
temp = new Pipeline_Report__c();
temp.Attempted_Calls__c = totalRows;
temp.frequency__c = 'Monthly';
pr.add(temp);
temp = new Pipeline_Report__c();
temp.Attempted_Calls__c = totalRows;
temp.frequency__c = 'Yearly';
pr.add(temp);
*/
        
    }
    Pipeline_Report__c tempP;
    for(Pipeline_Report__c p: pr){
        tempP = new Pipeline_Report__c();
        tempP.Attempted_Calls__c = p.Attempted_Calls__c;
        tempP.Total_Dials__c = p.Total_Dials__c;
        tempP.Projected_Income__c = p.Projected_Income__c;
        tempP.id = p.id;
        System.debug('temppr'+tempP);
        prlist.add(tempP);
        
    }
    
    if(prlist != null){
        update prlist;
    }
}