trigger IncrementGoal on Pipeline_Report__c (After Update) {
    List<Pipeline_Report__c> prUpdateList = new List<Pipeline_Report__c>(); 
    List<Pipeline_Report__c> pipelineReportList = new List<Pipeline_Report__c>(); 
    /*Pipeline_Report__c prWeekly      = new Pipeline_Report__c(); 
    Pipeline_Report__c prMonthly     = new Pipeline_Report__c(); 
    Pipeline_Report__c prYearly      = new Pipeline_Report__c();*/
     pipelineReportList  = [Select id,frequency__c,Attempted_Calls_Goal__c,Avg_Net_Fee_Closing_Goal__c,Calls_Meaningful_Discussion_Goal__c,
                           Letters_Sent_Goal__c,Listings_Escrow_Goal__c,Logged_Calls_Goal__c,Meaningful_Discussion_Proposal_Goal__c,
                           Proposals_Listing_Goal__c,Total_Dials_Goal__c,Dollars_per_Dial__c,Projected_Income__c,YTD_Income__c,
                           Expected_Income__c,Dollars_per_Dial_Goal__c,Escrow_Closing_Goal__c,Calls_Meaningful_Discussion_Summary__c,
                           Meaningful_Discussion_Proposal_Summary__c,First_Meetings_Proposal_Summary__c,Proposals_Listing_Summary__c,
                           Total_Dials__c,Listings_Escrow_Summary__c,Escrow_Closing_Summary__c,Total_Dials_Per_Selected__c
                           from Pipeline_Report__c where frequency__c <>'Daily' AND OwnerId =: UserInfo.getUserId()];
    if(trigger.isAfter && (Trigger.Isupdate)){
        Boolean check;
        Decimal WeekDays    = 5;//CalculateWorkingDays.getWeekDays();
        Decimal MonthDays   = 21.66;//CalculateWorkingDays.getMonthDays();
        Decimal YearDays    = 260;//CalculateWorkingDays.getYearDays();
        Decimal Multipler   = 0;
       
         System.debug('pr'+pipelineReportList);
         for(Pipeline_Report__c l : Trigger.New){
             System.debug('trigger'+l.frequency__c);
             if(l.frequency__c ==  'Daily'){
                 System.debug('prlist'+pipelineReportList);
                 for(Pipeline_Report__c pr : pipelineReportList){
                     System.debug('pr??'+ pr);
                     if(pr.frequency__c == 'Weekly'){ 
                          Multipler = 5;
                     }
                     else if(pr.frequency__c == 'Monthly'){ 
                         Multipler =21.66;
                     }
                     else if(pr.frequency__c == 'Yearly'){ 
                         Multipler =260;
                     }
                     	 pr.Total_Dials_Per_Selected__c            = l.Total_Dials_Per_Selected__c            * Multipler;
                     //if(pr.Attempted_Calls_Goal__c ==1)
                         pr.Attempted_Calls_Goal__c                = l.Attempted_Calls_Goal__c                * Multipler;
                     //if(pr.Avg_Net_Fee_Closing_Goal__c  ==1)
                         pr.Avg_Net_Fee_Closing_Goal__c            = l.Avg_Net_Fee_Closing_Goal__c            * Multipler;
                     //if(pr.Calls_Meaningful_Discussion_Goal__c ==1)
                         pr.Calls_Meaningful_Discussion_Goal__c    = l.Calls_Meaningful_Discussion_Goal__c    * Multipler;
                     //if(pr.Letters_Sent_Goal__c ==1)
                         pr.Letters_Sent_Goal__c                   = l.Letters_Sent_Goal__c                   * Multipler;
                     //if(pr.Listings_Escrow_Goal__c ==1)
                         pr.Listings_Escrow_Goal__c                = l.Listings_Escrow_Goal__c                * Multipler;
                     //if(pr.Logged_Calls_Goal__c ==1)
                         pr.Logged_Calls_Goal__c                   = l.Logged_Calls_Goal__c                   * Multipler;
                     //if(pr.Meaningful_Discussion_Proposal_Goal__c ==1)
                         pr.Meaningful_Discussion_Proposal_Goal__c = l.Meaningful_Discussion_Proposal_Goal__c * Multipler;
                     //if(pr.Proposals_Listing_Goal__c ==1)
                         pr.Proposals_Listing_Goal__c              = l.Proposals_Listing_Goal__c              * Multipler;
                     //if(pr.Total_Dials_Goal__c ==1)
                         pr.Total_Dials_Goal__c                    = l.Total_Dials_Goal__c;                    //* Multipler;
                     //if(pr.Dollars_per_Dial__c ==1)
                         pr.Dollars_per_Dial__c                    = l.Dollars_per_Dial__c;                    // * Multipler; 
                     //if(pr.Projected_Income__c ==1)
                     System.debug('l.Total_Dials__c'+l.Total_Dials__c);
                     if(l.Total_Dials__c != null){
                         pr.Projected_Income__c                    = l.Dollars_per_Dial__c * l.Total_Dials__c; 
                         System.debug('pr.Projected_Income__c'+pr.Projected_Income__c);
                     }
                     else{
                         pr.Projected_Income__c                    = l.Projected_Income__c; 
                         System.debug('l.pr.Projected_Income__cTotal_Dials__c'+pr.Projected_Income__c);
                     }
                                           // * Multipler;
                     //if(pr.YTD_Income__c  ==1)
                         //pr.YTD_Income__c                          = l.YTD_Income__c                          * Multipler;
                     //if(pr.Expected_Income__c ==1)
                         pr.Expected_Income__c                     = l.Expected_Income__c                     * Multipler; 
                     //if(pr.Dollars_per_Dial_Goal__c ==1)
                         //pr.Dollars_per_Dial_Goal__c               = l.Dollars_per_Dial_Goal__c               * Multipler;
                     //if(pr.Escrow_Closing_Goal__c ==1)
                         pr.Escrow_Closing_Goal__c                 = l.Escrow_Closing_Goal__c                   * Multipler;
                         pr.Calls_Meaningful_Discussion_Summary__c = ((l.Logged_Calls_Goal__c+l.Attempted_Calls_Goal__c) * Multipler)/l.Calls_Meaningful_Discussion_Goal__c;
						 pr.Meaningful_Discussion_Proposal_Summary__c = pr.Calls_Meaningful_Discussion_Summary__c/l.Meaningful_Discussion_Proposal_Goal__c;
                         pr.First_Meetings_Proposal_Summary__c = pr.Meaningful_Discussion_Proposal_Summary__c/l.First_Meetings_Proposal_Goal__c;
                         pr.Meaningful_Discussion_Proposal_Summary__c = pr.Meaningful_Discussion_Proposal_Summary__c.round(System.RoundingMode.CEILING);    
                     	 pr.First_Meetings_Proposal_Summary__c = pr.First_Meetings_Proposal_Summary__c.round(System.RoundingMode.CEILING);   
                         pr.Proposals_Listing_Summary__c = pr.First_Meetings_Proposal_Summary__c/l.Proposals_Listing_Goal__c;
                         pr.Listings_Escrow_Summary__c = pr.Proposals_Listing_Summary__c/l.Listings_Escrow_Goal__c;
                         pr.Escrow_Closing_Summary__c = pr.Listings_Escrow_Summary__c/l.Escrow_Closing_Goal__c;
                         pr.Years_Projected_Income__c = l.Years_Projected_Income__c;
                      prUpdateList.add(pr);           
                 }
             }  
             update prUpdateList;    
        }
       
    }
    public Boolean isDecimal(Decimal a){
        Boolean b = false;
        String s = String.valueOf(a); // assuming you meant to use d here
        String afterDecimal = s.substringAfter('.');
        System.debug('afterDecimal'+afterDecimal);
        if(afterDecimal != null && afterDecimal != ''){
           String decimalValue = afterDecimal.substring(0, 1);
            System.debug('decimalValue'+decimalValue);
            Decimal aa = Decimal.valueOf(decimalValue);
            if(aa >5){
              b = true;  
            } 
        }
        
        return b;
    }
}