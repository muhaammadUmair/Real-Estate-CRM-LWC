public without sharing class MergeRecords {

    @AuraEnabled(Continuation=true)
    public Static List< List<Account>> getDuplicatAccounts(integer pageNo){
        pageNo = pageNo* 10;
        List<AggregateResult> listOfAddress = [Select COUNT(id), BillingStreet From Account Group By BillingStreet having COUNT(id) > 1  limit 10 Offset :pageNo];
        Integer counter = 0;
        List<String> addStringList = new List<String>();
        for (AggregateResult ar : listOfAddress)  {
            //System.debug('Count ID' + ar.get('expr0'));
            counter += Integer.valueOf(ar.get('expr0')) ;
            addStringList.add(String.valueOf(ar.get('BillingStreet')) );
            //System.debug('BillingStreet ' + ar.get('BillingStreet'));
            if(counter > 5000){
                break;
            }
        }
        Map<String, List<Account>> accMap = new Map<String, List<Account>>();
        List<Account> accMapList = new List<Account>();
        List<List<Account>> accListOfList = new List<List<Account>>();
        if(addStringList.size()>0){
            List<Account> accList = [Select Id, Name, BillingStreet, BillingCity, BillingState, BillingCountry, Title_of_Units_Owned__c, Title_of_Properties_Owned__c From Account
                                        Where BillingStreet In :addStringList 
                                    ];    
            for(account temp: accList){
                if(accMap.containsKey(temp.BillingStreet)){
                    accMapList = accMap.get(temp.BillingStreet);
                }else{
                    accMapList = new List<Account>();
                }
                accMapList.add(temp);
                accMap.put(temp.BillingStreet,accMapList);
                
            }
            if(accMap.size() > 0){
                for(String us : accMap.keySet() ){
                    accMapList = (List<Account>)accMap.get(us);
                    system.debug('accMapList.size() ' + accMapList.size());
                    if(accMapList.size()>1){
                    	accListOfList.add(accMap.get(us) );    
                    }
                    
                }
            }
        }
            
        return accListOfList;
        //system.debug('accMap '+ accMap);
    
    }

    @AuraEnabled(Continuation=true)
    public static string mergeSelectedRecords(String parentRecordID,List<String> childRecordsID){
        //if(childRecordsID.size() < 2)
        {
            List<Account> childList = new List<Account>();
            Account master = new Account();
            master.id = parentRecordID;
            Account tempAcc = new Account();
            for(String acc: childRecordsID){
                tempAcc = new Account();
                tempAcc.id = acc;
                childList.add(tempAcc);
            }
            merge master childList;
        }
        return 'Success';
    }
    public MergeRecords() {

    }
}