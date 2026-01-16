global class AccountPropertyFutureClass {

  @future 
  public static void UpdateOwners(List<Id> PropertyIds) {
       try{
           List<Property__c> AllProperties = [Select id, Title_Owner__c,Title_Owner__r.status__c,Is_All_Owner_Bad__c, Title_Owner__r.Approval_Required__c  from Property__c where id IN:PropertyIds];
           List<Account> Accounts = new List<Account>();
           Set<Id> AccountIds = new Set<Id>();
           
           Boolean RunApprovalProcess = false;
           List<Property__c> Properties = new List<Property__c>();
           for(Property__c P: AllProperties ){
               if(P.Title_Owner__r.Approval_Required__c  == True){
                   RunApprovalProcess = True;
                   AccountIds.add(P.Title_Owner__c);
                   Properties.add(P);
               }
               if(P.Is_All_Owner_Bad__c && P.Title_Owner__r.status__c == 'Open'){
                   Accounts .add(New Account(Id = P.Title_Owner__c, Status__c = 'Unreachable w/ Provided Info'  ));
                   RunApprovalProcess = True;
                   AccountIds.add(P.Title_Owner__c);
               }
               if(!P.Is_All_Owner_Bad__c && P.Title_Owner__r.status__c == 'Unreachable w/ Provided Info'){
                   system.debug('Property Line 24 ' + P);
           
                   Accounts .add(New Account(Id = P.Title_Owner__c, Status__c = 'Open' ));
               }
               
               
           }
           system.debug('Accounts Line 31 ' + Accounts);
           if(Accounts.size() > 0){
                update Accounts;
            } 
        
           if(RunApprovalProcess == True){
               try{
                    List<Property_Owner__c> updatePW = new List<Property_Owner__c>();
                    
                    List<Property_Owner__c> PropertyOwners = [Select Id, Owners__c, Property__c, Property__r.Is_All_Owner_Bad__c From Property_Owner__c 
                    Where Owners__c IN: AccountIds ];
                    
                   System.debug('AccountIds'+AccountIds);
                    for(Property_Owner__c PW: PropertyOwners ){
                        for(Property__c P: Properties){if(P.Title_Owner__c == PW.Owners__c && P.id == PW.Property__c){PW.Run_Approval_Process__c = True;updatePW.add(PW);
                            }
                        }
                    }
                    
                    if(updatePW .size() > 0){
                        update updatePW ;
                    }
               }catch(Exception e){}
           }
       }catch(Exception e){}
  }
}