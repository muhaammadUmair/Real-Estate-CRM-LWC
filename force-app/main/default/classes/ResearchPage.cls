public class ResearchPage {
    
    @AuraEnabled(continuation = true)
    public static List<Property__c> getResearchedAcc() {

        return [select Title_Owner__c,Title_Owner__r.name,Title_Owner__r.Researched__c,Title_Owner__r.Owner_Full_Address__c,FullAddressTitle__c,Market__c,Neighborhood__c from Property__c where Title_Owner__r.Status__c = 'Unreachable w/ Provided Info' limit 100];
    }
    @AuraEnabled(continuation = true)
    public static void changeOwnerStatus(ID aid){
        Account acc = new Account();
        acc.id = aid;
        acc.Status__c = 'Open';
        update acc;

        Owner_Status__c oStatus = new Owner_Status__c();
        oStatus.Status__c = 'Researched';
        //oStatus.Log_A_Call__c = t.id;
        //oStatus.Property__c = t.Property__c;
        oStatus.Last_Contact_Date__c = Date.Today();
        oStatus.Owner__c = acc.id;
        insert oStatus;
    }
    @AuraEnabled(continuation = true)
    public static List<Owner_Phone__c> getPhone(ID aid){
        List<Owner_Phone__c> listPhone = new List<Owner_Phone__c>();
        listPhone = [Select Id, Name,Phone__c,Phone_Status__c,Owner__c,IsPrimary__c,ISPublic__c,External_ID__c,Notes__c,Phone_Type__c,Attempt_Date__c
                     From Owner_Phone__c Where Owner__c  =:aid And (Phone_Status__c = 'Bad' OR 	CreatedById =: UserInfo.getUserId()) ];//AND (Origin__c = 'Individual' )];//AND 	CreatedById =: UserInfo.getUserId())];
        return listPhone;
    }
    @AuraEnabled(continuation = true)
    public static List<Owner_Email__c> getEmails(ID aid){
        List<Owner_Email__c> listEmail = new List<Owner_Email__c>();
        listEmail = [Select Id, Name,Email__c,Owner__c,IsPrimary__c,ISPublic__c,Notes__c,Email_Type__c
                     From Owner_Email__c Where Owner__c  =:aid AND (Origin__c = 'Individual' )];//AND CreatedById =: UserInfo.getUserId())];
        return listEmail;
    }

    @AuraEnabled(continuation = true)
    public static List<Note__c> getNotes(ID aid, Id ProID){
        List<Note__c> listNotes = new List<Note__c>();
        listNotes = [Select Id, Name,Content__c,Property__c	,Property_Owner__c,url__c
                     From Note__c Where Property_Owner__c  =:aid AND (Property__c =: ProID )];//AND CreatedById =: UserInfo.getUserId())];
        return listNotes;
    }

    @AuraEnabled(continuation=true)
    public static list<Property__c> GetFilteredPhones(Boolean isSent,String pageNo){
        Integer pNo = 0;
            if(pageNo != null && pageNo != ''){
                pNo = Integer.valueof(pageNo.trim());
                pNo = pNo * 100;
                system.debug('pNo'+pNo);
            }
        list<Property__c> pro = new list<Property__c>();
        if(isSent == true){
            pro=[Select Title_Owner__c,Title_Owner__r.name,FullAddressTitle__c,Market__c,Neighborhood__c,Title_Owner__r.Researched__c, Title_Owner__r.Owner_Full_Address__c
            from Property__c where Title_Owner__r.Status__c = 'Open' 
            AND Title_Owner__r.Researched__c = :isSent  limit 100 Offset : pNo];
            Map<String, Property__c> uOwnerMap = new Map<String, Property__c>();
            Property__c tempPro = new Property__c();
            if(pro.size() > 0){
                for(Property__c p: pro){
                    uOwnerMap.put( String.ValueOf(p.Title_Owner__r) , p);
                }
                pro = new List<Property__c>();
                for(String us : uOwnerMap.keySet() ){
                    pro.add( uOwnerMap.get(us) );
                }
            }
        }
        else if(isSent == false){
            pro=[Select Title_Owner__c,Title_Owner__r.name,FullAddressTitle__c,Market__c,Neighborhood__c,Title_Owner__r.Researched__c, Title_Owner__r.Owner_Full_Address__c
            from Property__c where Title_Owner__r.Status__c = 'Unreachable w/ Provided Info' 
            AND Title_Owner__r.Researched__c = :isSent  limit 100 Offset : pNo];
            Map<String, Property__c> uOwnerMap = new Map<String, Property__c>();
            Property__c tempPro = new Property__c();
            if(pro.size() > 0){
                for(Property__c p: pro){
                    uOwnerMap.put( String.ValueOf(p.Title_Owner__r) , p);
                }
                pro = new List<Property__c>();
                for(String us : uOwnerMap.keySet() ){
                    pro.add( uOwnerMap.get(us) );
                }
            }
        }
        system.debug('pro'+pro);
        return pro;
    }
    @AuraEnabled(continuation = true)
    public static Account ChangeSent(Id leid){
        Account acc = new Account();
        acc= [Select id,Researched__c from Account where id =: leid]; 
        if(acc.Researched__c == true){
            acc.Researched__c = false;
        }
        else if(acc.Researched__c == false){
            acc.Researched__c = true;
        }
        update acc;
        return acc;
        
    } 


}