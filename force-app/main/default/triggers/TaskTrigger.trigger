trigger TaskTrigger on Task (After insert) {
    
    Set<Id> TaskIds = new Set<Id>();
    if(trigger.isAfter && Trigger.Isinsert)
    {
         Opportunity Opp = new Opportunity();
         List<Opportunity> OppList = new List<Opportunity>();
         
         Set<Id> PropertyIds = new Set<Id>();
         Set<Id> AccountIds = new Set<Id>();

         for(Task t: Trigger.New){
             string RelatedTo = t.WhatId;
             if(RelatedTo.startsWith('a01'))
             {
                 PropertyIds.add(RelatedTo);
             }
             if(RelatedTo.startsWith('001')){
                 AccountIds.add(RelatedTo);
             }
         }
         List<Property__c> Properties = [Select id, Name, Title_Owner__c,Title_Parcel_Number__c , Renomy_Owner__c from Property__c where id IN: PropertyIds];
         for(Task t: Trigger.New){
             string RelatedTo = t.WhatId;
             
             if(t.subject == 'Meaningful Discussion' && (RelatedTo.startsWith('001') || RelatedTo.startsWith('a01'))){
                 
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
                 Opp.StageName = 'Meaningful Contact';
                 Opp.CloseDate = system.today() + 15;
                 if(RelatedTo.startsWith('001'))
                 {
                     Opp.AccountID = RelatedTo;
                 }else if(RelatedTo.startsWith('a01'))
                 {
                    Opp.Property__c = RelatedTo; 
                 }
                 
                 OppList.add(Opp);
                 Opp = new Opportunity();
             }
         }
         
         if(OppList.size() > 0){
             insert OppList;
         }
         List<Property__c> UpdateProperties = new List<Property__c>();
         List<Account> UpdateOwners = new List<Account>();
         List<Account> Owners = new List<Account>();
         system.debug(AccountIds + ' AccountIds ???');
         
         for(Task t: Trigger.New){
             string RelatedTo = t.WhatId;
                 
                if(RelatedTo.startsWith('a01')){
                    for(Property__c P: Properties){
                         P.status__c = t.subject;
                         P.Last_Contact_Date__c = system.today();
                         UpdateProperties.add(P); 
                          if(P.Title_Owner__c!=null){
                             Opp.AccountID = P.Title_Owner__c;
                             AccountIds.add(P.Title_Owner__c);
                         }else if(P.Renomy_Owner__c !=null){
                             Opp.AccountID = P.Renomy_Owner__c;
                             AccountIds.add(P.Renomy_Owner__c);
                         }  
                         
                     }
                 
              }
         }     
           if(AccountIds.size() > 0){
             Owners  = [Select id,Last_Contact_Date__c,status__c, Last_Contact_By__c from Account where id IN: AccountIds];
           }
           for(Task t: Trigger.New){
               string RelatedTo = t.WhatId;
               for(Account Acc: Owners){
                     Acc.status__c = t.subject;
                     Acc.Last_Contact_Date__c = system.today();
                     Acc.Last_Contact_by__c = UserInfo.getuserid();
                     UpdateOwners.add(Acc);   
                 }
                    
           } 
         if(UpdateProperties.size() > 0){
             update UpdateProperties;
         }
         if(UpdateOwners.size() > 0){
             update UpdateOwners;
         }       
    }
}