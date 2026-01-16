trigger AccountTrigger on Account (before insert, before update, after update) {
                
    if(trigger.isbefore && (Trigger.Isinsert || Trigger.Isupdate))
    {
        if(checkRecursive.runOnce()){
            Set<Id> OwnerIds = new Set<Id>();
            //Boolean isUnreachAble1 = true;
             
            for(Account Acc: Trigger.New){
                OwnerIds.add(Acc.Id);
                // Mark Unreachable If All Phone Marked as Bad
                /*isUnreachAble = true;
                if(acc.Phone != null && acc.Phone != '' && acc.Phone_1_Status__c != 'Bad'){ isUnreachAble = false;}
                if(acc.Title_Phone2__c != null && acc.Title_Phone2__c != '' && acc.Phone_2_Status__c != 'Bad'){ isUnreachAble = false;}
                if(acc.Title_Phone3__c != null && acc.Title_Phone3__c != '' && acc.Phone_3_Status__c != 'Bad'){ isUnreachAble = false;}
                if(acc.Title_Phone4__c!= null && acc.Title_Phone4__c!= '' && acc.Phone_4_Status__c != 'Bad'){ isUnreachAble = false;}
                if(acc.Phone5__c!= null && acc.Phone5__c!= '' && acc.Phone_5_Status__c != 'Bad'){ isUnreachAble = false;}
                if(acc.Phone6__c!= null && acc.Phone6__c!= '' && acc.Phone_6_Status__c != 'Bad'){ isUnreachAble = false;}
                if(acc.Phone7__c!= null && acc.Phone7__c!= '' && acc.Phone_7_Status__c != 'Bad'){ isUnreachAble = false;}
                if(acc.Phone8__c!= null && acc.Phone8__c!= '' && acc.Phone_8_Status__c != 'Bad'){ isUnreachAble = false;}
                if(acc.Phone9__c!= null && acc.Phone9__c!= '' && acc.Phone_9_Status__c != 'Bad'){ isUnreachAble = false;}
                if(acc.Phone10__c!= null && acc.Phone10__c!= '' && acc.Phone_10_Status__c != 'Bad'){ isUnreachAble = false;}
                acc.Is_All_Bad__c = isUnreachAble;
                if(!isUnreachAble && acc.Status__c == 'Unreachable w/ Provided Info'){
                    //acc.Status__c = 'Open';
                }
                /*else if(isUnreachAble && acc.Status__c != 'Unreachable w/ Provided Info'){
                    acc.Status__c = 'Unreachable w/ Provided Info';
                }*/
            }
            try{
                Map<ID, Integer> pCount = new Map<ID, Integer>();
                Map<ID, decimal> nuCount = new Map<ID, decimal>();
                List<Property__c> ProAgg = [Select Id, Title_Number_of_Units__c , Title_Owner__c
                                                from Property__c 
                                                where Title_Owner__c IN: OwnerIds limit 100];
                for(Property__c p: ProAgg){
                    if(pCount.get(p.Title_Owner__c) != null){
                        pCount.put(p.Title_Owner__c, pCount.get(p.Title_Owner__c) +1); 
                    }else{
                        pCount.put(p.Title_Owner__c, 1);
                    }
                    if(p.Title_Number_of_Units__c != null){
                        if(nuCount.get(p.Title_Owner__c) != null){
                            nuCount.put(p.Title_Owner__c, nuCount.get(p.Title_Owner__c) + p.Title_Number_of_Units__c ); 
                        }else{
                            nuCount.put(p.Title_Owner__c, p.Title_Number_of_Units__c);
                        }
                        
                    }
                    
                }
                system.debug(pCount + ' pCount ???');
                system.debug(nuCount + ' nuCount ???');
                for(Account a: Trigger.New){
                    a.Title_of_Properties_Owned__c = (pCount.get(a.ID) != null ? pCount.get(a.ID) : 0 );
                    a.Title_of_Units_Owned__c  = (nuCount.get(a.ID) != null ? nuCount.get(a.ID) : 0 );
                }
            }catch(Exception e){}
           
        }
    } 
    if(trigger.isAfter && (Trigger.Isupdate)){
        Set<Id> CurrentProSet = New Set<Id>();
        Set<Id> ownerId = new Set<Id>();
        List<Account> updateAccounts = new List<Account>();
        Account ac = new Account();
        for(Account Acc: Trigger.New){
            if(Acc.Current_Updating_Property__c != null){
                ac = new Account();
                ac.Id = Acc.Id;
                ac.Current_Updating_Property__c = null;
                CurrentProSet.add(Acc.Current_Updating_Property__c);
                updateAccounts.add(ac);
                
            }
            
        }
        system.debug('updateAccounts ?? ' + updateAccounts);
        if(updateAccounts.size() > 0){
            update updateAccounts;
        }
        system.debug('CurrentProSet Size Line 120 ' + CurrentProSet.size());
        if(CurrentProSet.Size() > 0){
            List<Property_Owner__c> isAllBad = [Select Id, Property__c, Property__r.Is_All_Owner_Bad__c From Property_Owner__c 
            Where Owners__r.Is_All_Bad__c = false And Property__c IN :CurrentProSet ];
            List<Property__c> pList = new List<Property__c>();
            Set<Id> pMap = new Set<Id>();
            // If Any Property Need To Mark Not Bad
            Property__c prop = new Property__c();
            
            if(isAllBad.Size() > 0){
               for(Property_Owner__c po: isAllBad){
                   if(po.Property__r.Is_All_Owner_Bad__c == true){
                       pMap.add(po.Property__c);
                   }
                   
               }
               for(Id pID: pMap){
                   prop = new Property__c();
                   prop.Id = pID;
                   prop.Is_All_Owner_Bad__c = false;
                   pList.add(prop);
               
               }
               // Mark Properties Bad If they Are Currently Updating
            }else{
                
                for(Id proID: CurrentProSet){
                   prop = new Property__c();
                   prop.Id = proID;
                   prop.Is_All_Owner_Bad__c = true;
                   pList.add(prop);
               
               }
            }
            system.debug('pList 93 ' + pList);
            if(pList.Size() > 0){
                update pList;
            }
            
        }
    }
    if(trigger.isbefore && (Trigger.Isupdate)){
        set<id> accountId                   = new set<id>();
        set<String> receipients             = new set<String>();
        List<id> modifiedUserId             = new List<id>();
        List<owner_Phone__c> ownerPh        = new List<Owner_Phone__c>();
        Messaging.CustomNotification cn     = new Messaging.CustomNotification();

        
        List<Id> openAcc = new List<Id>();
        Set<Account> OwnerIds = new Set<Account>();
             
            for(Account Acc: Trigger.New){
                OwnerIds.add(Acc);
            }
            try{
               AggregateResult[] groupedResults =[Select Owner__c , Count(ID) c from owner_phone__c where Owner__c IN: OwnerIds group by owner__c,Phone_Status__c having Phone_Status__c <> 'bad'];
               System.debug('groupedResults'+groupedResults);
                for(Account acc1 : OwnerIds)  {
                   Boolean isUnreachable = true;
                   for(AggregateResult ar : groupedResults){
                       if( ar.get('Owner__c') == acc1.Id){
                           isUnreachable = false;
                           OwnerIds.remove(acc1);
                       }  
                   }
                   if(isUnreachable){
                       acc1.status__c = 'Unreachable w/ Provided Info';
                   }else{
                       acc1.status__c = 'Open';
                       acc1.Display_Phone__c = 'New';
                   }
               }  
            }catch(Exception e){}
        
        /********************************************************************************************/
        for(Account acc: Trigger.new){
            
            for(Account oldAcc: Trigger.Old){ 
            /*system.debug('oldacc??? : '+ oldAcc.Status__c);
            system.debug('acc??? : '+ acc.Status__c);
                 system.debug('acc??? : '+ acc.Researched__c);*/
                if(acc.Researched__c == True &&  acc.Status__c == 'Open' && oldacc.Status__c == 'Unreachable w/ Provided Info'){
                    accountId.add(acc.Id);
                    modifiedUserId.add(acc.LastModifiedById);
                }
            }
        }
    system.debug('accoID??? : '+ accountId);
    system.debug('lastmod??? : '+ modifiedUserId);
    
    if(accountId.size() > 0){
        CustomNotificationType notificationType = 
            [SELECT Id, DeveloperName 
             FROM CustomNotificationType 
             WHERE DeveloperName='Status_Change'];
    
    system.debug('custom notification??? : '+ notificationType.id);
    String OwnerName = '';
    for(Owner_Phone__c op: [select id,
                                   name, 
                                   owner__r.id,owner__r.Name, Phone__c,
                                   LastModifiedById 
                            from Owner_phone__c
                           where Owner__r.id in: accountId AND Phone_Status__c = 'Bad' order by createdDate DESC]) 
    {
        if(op.LastModifiedById != Null) {
            receipients.add(op.LastModifiedById);
            system.debug('receipt notification??? : '+ receipients);
            system.debug('receipt notification??? : '+ receipients.size());
            
            //Create a Custom Notification
            OwnerName = op.owner__r.Name;
            cn.setTitle('NEW PHONE NUMBERS AVAILABLE - ' + OwnerName );
            cn.setBody(OwnerName + ' has been manually researched and new phone numbers are available.');
            cn.setNotificationTypeId(notificationType.Id);
            cn.setTargetId(op.owner__r.id);
            
            try{
                cn.send(receipients);
            }catch(Exception e) {
                    System.debug('Problem sending notification: ' + e.getMessage());
            }
            
          }        
         } 
    }}  
}