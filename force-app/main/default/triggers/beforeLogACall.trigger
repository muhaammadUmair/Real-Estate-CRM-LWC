trigger beforeLogACall on Log_A_Call__c (before insert, before update, After insert,before delete) {
    if(trigger.isbefore && (Trigger.Isinsert || Trigger.Isupdate)){
        integer totalMeaningful = 0;
        for(Log_A_Call__c l : Trigger.New){
            l.Name = l.Outcome__c;
            if(l.Outcome__c == 'Meaningful Discussion'){
                totalMeaningful += 1; 
            }
        }
        Decimal Multipler;
        User us = new User();
        List<Pipeline_Report__c> pr = new List<Pipeline_Report__c>(); 
        List<Pipeline_Report__c> prlist = new List<Pipeline_Report__c>();
    	integer totalRows = Trigger.New.Size();
    	System.debug('totalRows'+totalRows);
        
        pr = [Select id,Meaningful_Discussion__c,Frequency__c,Listings_Escrow_Goal__c,Escrow_Closing_Goal__c,Meaningful_Discussion_Proposal_Goal__c,
                      Proposals_Listing_Goal__c,Avg_Net_Fee_Closing_Goal__c,Calls_Meaningful_Discussion_Goal__c,Day_of_Year__c,
                      Projected_Income__c,Attempted_Calls__c,Dollars_per_Dial__c,Logged_Calls__c,Expected_Income__c from Pipeline_Report__c where OwnerId =: UserInfo.getUserId()]; 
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
            if(p.Logged_Calls__c != null){
                p.Logged_Calls__c += totalRows;
                if(p.Logged_Calls__c != null && p.Expected_Income__c != null){
                    Decimal a = p.Attempted_Calls__c + p.Logged_Calls__c;
                    p.Total_Dials__c = a;
                    p.Projected_Income__c = a*p.Dollars_per_Dial__c;
                    /*p.Expected_Income__c = CalculateWorkingDays.getExpectedIncome(p.Day_of_Year__c,p.Frequency__c,a,p.Listings_Escrow_Goal__c,p.Escrow_Closing_Goal__c,p.Meaningful_Discussion_Proposal_Goal__c,p.Proposals_Listing_Goal__c,p.Avg_Net_Fee_Closing_Goal__c,p.Calls_Meaningful_Discussion_Goal__c);
                    a = a*Multipler;
                    p.Dollars_per_Dial__c = p.Expected_Income__c/a;
                    p.Projected_Income__c = p.Dollars_per_Dial__c*p.Logged_Calls__c;*/
                }
                
                if(p.Meaningful_Discussion__c != null){
                    p.Meaningful_Discussion__c += totalMeaningful;
                }
                else{
                    p.Meaningful_Discussion__c = 1;
                }
            }
            else{
                p.Logged_Calls__c = 1;
                if(p.Logged_Calls__c != null && p.Expected_Income__c != null){Decimal a = p.Attempted_Calls__c + p.Logged_Calls__c;p.Total_Dials__c = a;p.Projected_Income__c = a*p.Dollars_per_Dial__c;
                    /*p.Expected_Income__c = CalculateWorkingDays.getExpectedIncome(p.Day_of_Year__c,p.Frequency__c,a,p.Listings_Escrow_Goal__c,p.Escrow_Closing_Goal__c,p.Meaningful_Discussion_Proposal_Goal__c,p.Proposals_Listing_Goal__c,p.Avg_Net_Fee_Closing_Goal__c,p.Calls_Meaningful_Discussion_Goal__c);a = a*260;p.Dollars_per_Dial__c = p.Expected_Income__c/a;p.Projected_Income__c = p.Dollars_per_Dial__c*p.Logged_Calls__c;*/
                }
            }
            System.debug('totalppp'+p);
        }

        Pipeline_Report__c tempP;
        for(Pipeline_Report__c p: pr){
            tempP = new Pipeline_Report__c();
            tempP.Logged_Calls__c = p.Logged_Calls__c;
            tempP.Total_Dials__c = p.Total_Dials__c;
            tempP.Meaningful_Discussion__c = p.Meaningful_Discussion__c;
            tempP.Projected_Income__c = p.Projected_Income__c;
            tempP.id = p.id;
            System.debug('temppr'+tempP);
            prlist.add(tempP);
            
        }
        
        if(prlist != null){
            update prlist;
        }
    }
    Set<Id> TaskIds = new Set<Id>();
    Letter_Email__c le = new Letter_Email__c();
    list<Letter_Email__c> lelist = new list<Letter_Email__c>();
    if(trigger.isAfter && Trigger.Isinsert)
    {
                  
         /****************************************************************************************************************************/
         try{
             Task task = new task();
             List<Task> ListOftasks = new List<task>();
             List<Owner_Status__c> oStatusList = new List<Owner_Status__c>();
             Owner_Status__c oStatus = new Owner_Status__c();
             Account own = new Account();
             List<Account> accList = new List<Account>();
             User us = new User();
             us = [Select id,Name, SmallPhotoUrl, FullPhotoUrl From User Where id =: UserInfo.getUserId() Limit 1];
             Set<Id> ids = new Set<Id>();
             for(Log_A_Call__c t: Trigger.New){
                 System.debug('t.Outcome__c'+t.Outcome__c);
                 System.debug('t.Owner__c'+t.Owner__c);
                 ids.add(t.Owner__c);
			 }
             List<Account> acc = [Select id,Spanish_Speaker_Founder__c from Account where id IN: ids];
             for(Log_A_Call__c t: Trigger.New){
                 System.debug('t.Outcome__c'+t.Outcome__c);
                 System.debug('t.Owner__c'+t.Owner__c);
                 if(t.Outcome__c == 'Meaningful Discussion' || t.Outcome__c =='Follow Up' || t.Outcome__c == 'Left Message'){  
                       // create task for the agent
                     system.debug(t.Outcome__c + ' t.Outcome__c???');
                             
                     if(t.Follow_Up_Date__c !=null){
                           system.debug(t.Follow_Up_Date__c + ' t.Follow_Up_Date__c???');
                           task.subject = t.Outcome__c;
                           task.ActivityDate = t.Follow_Up_Date__c;
                           task.Priority = 'Normal';
                           task.WhatId = t.Owner__c;
                           task.Status = 'Open';
                           task.Type = 'Call';
                             if(t.Comments__c!=null){
                               task.Description = t.Comments__c;
                                 
                             }
                           ListOftasks.add(task);
                           task = new task();
                       }  
                 }
                 if(t.Owner__c != null && t.Outcome__c != 'Open' && t.Outcome__c != 'Unreachable w/ Provided Info'){
                     oStatus = new Owner_Status__c();
                     oStatus.Status__c = t.Outcome__c;
                     oStatus.Log_A_Call__c = t.id;
                     oStatus.Property__c = t.Property__c;
                     oStatus.Last_Contact_Date__c = Date.Today();
                     oStatus.Owner__c = t.Owner__c ;
                     oStatus.Potential_Motivation_to_Sell__c = t.Potential_Motivation_to_Sell__c;
                     oStatus.Buyer_Location__c = t.Buyer_Location__c;
                     oStatus.Looking_for__c = t.Looking_for__c;
                     own = new Account();
                     own.Id = t.Owner__c;
                     own.Is_Contacted__c = true;
                     if(t.Spanish_Speaker__c == true){
                         own.Languages__c = 'Spanish';
                         for(Account a : acc){
                             if(a.id == t.Owner__c){
                                 if(a.Spanish_Speaker_Founder__c == null || a.Spanish_Speaker_Founder__c == ''){
                                     own.Spanish_Speaker_Founder__c = us.Id;
                                 }
                             }
                         }
                         
                     }
                     else{
                         own.Languages__c = 'English';
                     }
                     Date de = system.today();
                     String d = String.valueOf(de.format()); 
                     //de = Date.valueOf(d);
                     own.Last_Contact_String__c = d;
             		 own.LastModifiedUser__c = us.Id;       
                     if(t.DISC__c == 'Conscientious'){
                        own.Conscientious__c = t.Conscientious__c + 1;
                     }else if(t.DISC__c == 'Steadiness'){
                        own.Steadiness__c = t.Steadiness__c + 1;
                     }else if(t.DISC__c == 'Dominance'){
                        own.Dominance__c = t.Dominance__c + 1;
                     }else if(t.DISC__c == 'Influence'){
                        own.Influence__c = t.Influence__c + 1;
                     }
                     
                     accList.add(own);
                     oStatus.Owner_ID__c  = t.Owner__c + '-'+ UserInfo.getUserId();
                     oStatus.Created_By__c = t.CreatedById;
                     oStatusList.add(oStatus);
                     System.debug('oStatusList'+oStatusList);
                 }
                 /*else if(t.Owner__c != null && t.Outcome__c == 'Unreachable w/ Provided Info'){
                     own = new Account();
                     own.Id = t.Owner__c;
                     if(t.Spanish_Speaker__c == true){
                         own.Languages__c = 'Spanish';
                         for(Account a : acc){
                             if(a.id == t.Owner__c){
                                 if(a.Spanish_Speaker_Founder__c == null || a.Spanish_Speaker_Founder__c == ''){
                                     own.Spanish_Speaker_Founder__c = us.Id;
                                 }
                             }
                         }
                     }
                     else{
                         own.Languages__c = 'English';
                     }
                     own.Is_Contacted__c = false;
                     accList.add(own);
                     
                 }*/
                 else if(t.Owner__c != null && t.Outcome__c == 'Open'){
                     own = new Account();
                     own.Id = t.Owner__c;
                     if(t.Spanish_Speaker__c == true){
                         own.Languages__c = 'Spanish';
                         System.debug('a'+acc);
                         for(Account a : acc){
                             if(a.id == t.Owner__c){
                                 System.debug('a.id'+a.id);
                                 System.debug('t.Owner__c'+t.Owner__c);
                                 System.debug('a.Spanish_Speaker_Founder__c'+a.Spanish_Speaker_Founder__c);
                                 if(a.Spanish_Speaker_Founder__c == null || a.Spanish_Speaker_Founder__c == ''){
                                     own.Spanish_Speaker_Founder__c = us.Id;
                                 }
                             }
                         }
                     }
                     else{
                         own.Languages__c = 'English';
                     }
                     System.debug('a.own'+own);
                     accList.add(own);
                     
                 }
			 }    
             system.debug('Trigger oStatusList ' + oStatusList);
             if(accList.size() > 0){
                 update accList;
             }
             if(oStatusList.size() > 0){
                 upsert oStatusList Owner_ID__c;
             }
             if(ListOftasks.size() > 0){
                 insert ListOftasks;
             }
          }catch(Exception e){ system.debug(e.getmessage() + ' <<<>>>> Exception <<<>>>');}  
          /****************************************************************************************************************************/
         
         try
         {       
             Opportunity Opp = new Opportunity();
             List<Opportunity> OppList = new List<Opportunity>();
             
             Set<Id> PropertyIds = new Set<Id>();
             Set<Id> AccountIds = new Set<Id>();
    
             for(Log_A_Call__c t: Trigger.New){
                 PropertyIds.add(t.Property__c);
                 AccountIds.add(t.Owner__c);
             }
             List<Property__c> Properties = [Select id, Name, Title_Owner__c,Title_Parcel_Number__c , Renomy_Owner__c from Property__c where id IN: PropertyIds];
             List<Account> Owners = [Select id,Last_Contact_Date__c,status__c, Last_Contact_By__c from Account where id IN: AccountIds];
             
             for(Log_A_Call__c t: Trigger.New){
                 string RelatedTo = t.Property__c;
                 
                 if(t.Outcome__c == 'Meaningful Discussion' ){
                     
                     if(Properties.size () <= 0){
                         t.addError('Property is required for Meaningful Discussion.');
                         return;
                         
                     }
                     for(Property__c P: Properties){
                         if(P.Id == RelatedTo){
                             String Parcel_Number = ''; 
                             if(P.Title_Parcel_Number__c!=null){
                                 Parcel_Number  = P.Title_Parcel_Number__c;
                             }    
                             Opp.Name = P.Name + ' ' + Parcel_Number ;
                             Opp.Property__c = RelatedTo;
                             if(P.Title_Owner__c!=null){
                                 Opp.AccountID = P.Title_Owner__c;
                                 
                             }else if(P.Renomy_Owner__c !=null){
                                 Opp.AccountID = P.Renomy_Owner__c;
                                 //AccountIds.add(P.Renomy_Owner__c);
                             }
                             
                         }
                     }
                     Opp.StageName = 'Meaningful Discussion';
                     Opp.CloseDate = system.today() + 30;
                     Opp.AccountID = t.Owner__c;
                     Opp.Property__c = RelatedTo; 
                     
                     OppList.add(Opp);
                     Opp = new Opportunity();
                 }
             }
         
             if(OppList.size() > 0){
                 insert OppList;
             }
             
             /****************************************************************************************************************************/
         
             List<Property__c> UpdateProperties = new List<Property__c>();
             List<Account> UpdateOwners = new List<Account>();
             system.debug(AccountIds + ' AccountIds ???');
             
             for(Log_A_Call__c t: Trigger.New){
                 // Update Property Status
                /* if(t.Outcome__c == 'Unreachable w/ Provided Info'){
                     if(t.Property__c != null){
                         for(Property__c P: Properties){
                             if(P.Id == t.Property__c){
                                 P.Status__c = t.Outcome__c;
                                 if(P.Status__c != 'Unreachable w/ Provided Info'){
                                     P.Last_Contact_Date__c = system.today();
                                     P.Last_Contact_by__c = UserInfo.getuserid();
                                 }
                                 
                                 UpdateProperties.add(P); 
                             }
                         }
                     }
                     
                     // Update Owner Status
                     if(t.Owner__c != null){
                         for(Account Acc: Owners){
                             if(t.Owner__c == Acc.Id){
                                 Acc.Status__c = t.Outcome__c;
                                 if(Acc.Status__c != 'Unreachable w/ Provided Info'){
                                     Acc.Last_Contact_Date__c = system.today();
                                     Acc.Last_Contact_by__c = UserInfo.getuserid();
                                 }
                                 
                                 UpdateOwners.add(Acc);  
                             }
                         }
                     }    
                 }*/
                 
             }
              System.debug('UpdateProperties'+UpdateProperties);
               System.debug('UpdateOwners'+UpdateOwners);
             if(UpdateProperties.size() > 0){
                 update UpdateProperties;
             }
             if(UpdateOwners.size() > 0){
                 update UpdateOwners;
             } 
        }catch(Exception e){ system.debug(e.getmessage() + ' <<<>>>> Exception <<<>>>');}  
       /****************************************************************************************************************************/
       
        integer totalMeaningful = 0;   
        for(Log_A_Call__c lac: Trigger.New){
            if(lac.Outcome__c == 'Meaningful Discussion'){
                totalMeaningful += 1; 
            }
            le = new Letter_Email__c();
            //if(lac.Send__c == 'Yes'){
                if(lac.Senior_Director__c != null){
                    le.Senior_Director__c = lac.Senior_Director__c;
                }
                if(lac.Address__c != null && lac.Address__c != '')
                {
                    le.Address__c = lac.Address__c;
                }
                if(lac.City__c != null && lac.City__c != '')
                {
                    le.City__c = lac.City__c;
                }
                if(lac.Letter_Body__c != null && lac.Letter_Body__c != '')
                {
                    le.Letter_Body__c = lac.Letter_Body__c;
                }
                if(lac.Mailing_Name__c != null && lac.Mailing_Name__c != '')
                {
                    le.Mailing_Name__c = lac.Mailing_Name__c;
                }
                if(lac.Send_Date__c != null)
                {
                    le.Send_Date__c = lac.Send_Date__c;
                }
                if(lac.State__c != null && lac.State__c != '')
                {
                    le.State__c = lac.State__c;
                }
                if(lac.Zip__c != null && lac.Zip__c != '')
                {
                    le.Zip__c = lac.Zip__c;
                }
                if(lac.letter_html__c != null && lac.letter_html__c != ''){
                    le.letter_url__c = lac.letter_html__c;
                }
                if(lac.CreatedById != null)
                {
                    le.Agent__c = lac.CreatedById;
                }
                if(lac.id != null)
                {
                    le.Log_A_Call__c = lac.id;
                }
                if(lac.Owner__c != null)
                {
                    le.Owners__c = lac.Owner__c;
                }
                if(lac.Property__c != null)
                {
                    le.Property__c = lac.Property__c;
                }
                if(lac.Add_Ons__c!= null && lac.Add_Ons__c!= '')
                {
                    le.ADD_ONS__c = lac.Add_Ons__c;
                }
                System.debug('lac.Letter_Body__c'+lac.Letter_Body__c);
                if(lac.Letter_Body__c != null && lac.Letter_Body__c != ''){
                    System.debug('le'+le);
                    lelist.add(le);
                }
            //}

        }
        if(lelist != null){
            System.debug('lelist'+lelist);
            insert lelist;
        }    
        
        /*User us = new User();
        List<Pipeline_Report__c> pr = new List<Pipeline_Report__c>(); 
        List<Pipeline_Report__c> prlist = new List<Pipeline_Report__c>();
    	integer totalRows = Trigger.New.Size();
    	System.debug('totalRows'+totalRows);
        
        pr = [Select id,Logged_Calls__c,Meaningful_Discussion__c from Pipeline_Report__c where CreatedById =: UserInfo.getUserId()]; 
        System.debug('totalppprrrr'+pr);
        for(Pipeline_Report__c p: pr){
            if(p.Logged_Calls__c != null){
                p.Logged_Calls__c += totalRows;
                if(p.Meaningful_Discussion__c != null){
                    p.Meaningful_Discussion__c += totalMeaningful;
                }
                else{
                    p.Logged_Calls__c = 1;
                }
            }
            else{
                p.Logged_Calls__c = 1;
            }
            System.debug('totalppp'+p);
        }

        Pipeline_Report__c tempP;
        for(Pipeline_Report__c p: pr){
            tempP = new Pipeline_Report__c();
            tempP.Logged_Calls__c = p.Logged_Calls__c;
            tempP.Meaningful_Discussion__c = p.Meaningful_Discussion__c;
            tempP.id = p.id;
            System.debug('temppr'+tempP);
            prlist.add(tempP);
            
        }
        
        if(prlist != null){
            update prlist;
        }*/
        
    }
     if(trigger.isbefore && Trigger.Isdelete)
    {
        Set<ID> logid = new Set<ID>();
        for(Log_A_Call__c lac: Trigger.Old){
            logid.add(lac.Id);
        }    
        List<Owner_Status__c> os = [Select id from Owner_Status__c where Log_A_Call__c IN: logid];
        delete os;
    }
    
}