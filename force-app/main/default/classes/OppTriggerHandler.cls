public class OppTriggerHandler {
    
   
    public void onAfterUpdate(Map<Id,Opportunity> oppOldMap, Map<Id,Opportunity> oppNewMap){
        OppTriggerOperation.updateCoAgentInMonday();
        /*for(Id oppId : oppNewMap.keySet())
        {
            String mid = '';
            List<Monday_Items_Id__c> mi = new List<Monday_Items_Id__c>();
            mi = [Select Monday_Id__c from Monday_Items_Id__c where Opportunity__c =: oppNewMap.get(oppId).Id AND stagename__c =: oppNewMap.get(oppId).StageName ];
            if(mi.size()>0){
                for(Monday_Items_Id__c m : mi){
                    mid = m.Monday_Id__c;
                }
            }
            if((oppNewMap.get(oppId).StageName ==  oppOldMap.get(oppId).StageName) && (oppNewMap.get(oppId).Sub_stage__c != oppOldMap.get(oppId).Sub_stage__c))
            {
                if(mid != ''){
                    OppTriggerOperation.updateItemInMonday(oppNewMap.get(oppId).Name,oppNewMap.get(oppId).Id,mid,oppNewMap.get(oppId).Sub_stage__c);
                }
            }
            if((oppNewMap.get(oppId).StageName !=  oppOldMap.get(oppId).StageName) && oppNewMap.get(oppId).StageName=='Market Analysis')
            {
                if(mi.size()==0){
                    OppTriggerOperation.CreateItemInMonday(oppNewMap.get(oppId).Name,oppNewMap.get(oppId).Id,oppNewMap.get(oppId).Sub_stage__c,oppNewMap.get(oppId).StageName);    
                }                
            }
            if((oppNewMap.get(oppId).StageName !=  oppOldMap.get(oppId).StageName) && oppNewMap.get(oppId).StageName=='First Meeting'){
                if(mi.size()==0){
                    OppTriggerOperation.CreateItemInMonday(oppNewMap.get(oppId).Name,oppNewMap.get(oppId).Id,oppNewMap.get(oppId).Sub_stage__c,oppNewMap.get(oppId).StageName);
                }
            }
            if(oppOldMap.get(oppId).numbers__c != oppNewMap.get(oppId).numbers__c){
                if(mid != ''){
                    OppTriggerOperation.updateListingProbabilityInMonday(oppNewMap.get(oppId).Id,mid, oppNewMap.get(oppId).numbers__c, oppNewMap.get(oppId).StageName);
                }
            }
            if(oppOldMap.get(oppId).Agent_Name__c != oppNewMap.get(oppId).Agent_Name__c){
               if(mid != ''){
                    OppTriggerOperation.updateAgentInMonday(oppNewMap.get(oppId).Id,mid, oppNewMap.get(oppId).Agent_Name__c, oppNewMap.get(oppId).StageName);
                }
            }
            if(oppOldMap.get(oppId).Co_Agent_Name__c != oppNewMap.get(oppId).Co_Agent_Name__c){
               if(mid != ''){
                    OppTriggerOperation.updateCoAgentInMonday(oppNewMap.get(oppId).Id,mid, oppNewMap.get(oppId).Co_Agent_Name__c, oppNewMap.get(oppId).StageName);
                }
            }
            
        }*/
        
    }
}