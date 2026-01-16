trigger MondayWebhookTrigger on Monday_Webhook__c (after insert) {
    MeetingEventTriggerHandler handler = new MeetingEventTriggerHandler();
    if(trigger.isAfter && (Trigger.Isinsert)){
        Set<String> mondayids = new Set<String>();
        String boardId;
        String columnId;
        String value;
         
        for(Monday_Webhook__c me: Trigger.New){
            mondayids.add(me.MondayId__c);
            boardId = me.boardId__c;
            columnId = me.columnId__c;
            value = me.value__c;
        }
        Monday_Items_Id__c mid =[Select Id,Meeting_Event__c,Pipeline_Property__c,Monday_Id__c from Monday_Items_Id__c where Monday_Id__c IN: mondayids];

        if(boardId == '963224402')
        {
            Meeting_Event__c me = [Select Id,Director__c,Meeting_Status__c,Meeting_Type__c,Meeting_Probability__c from Meeting_Event__c where Id =: mid.Meeting_Event__c];

            if(columnId == 'status_15'){
                User Ids = [Select Id from User where Name =: value];
                me.Director__c = Ids.Id;
            }
            /*else if(columnId == 'status_16'){
                //me.Meeting_Type__c = value;
               
            }
            else if(columnId == 'status'){
                //me.Meeting_Type__c = value;
               
            }
            else if(columnId == 'status_12'){
                //me.Meeting_Type__c = value;
               
            }*/
            else if(columnId == 'testing'){
                me.Meeting_Status__c = value;
               
            }
            else if(columnId == 'status_1'){
                me.Meeting_Type__c = value;
               
            }
            else if(columnId == 'text'){
                User Ids = [Select Id from User where Name =: value];
                me.Agent__c = Ids.Id;
               
            }
            /*else if(columnId == 'text3'){
                //me.Meeting_Type__c = value;
               
            }
            else if(columnId == 'date'){
                //me.Meeting_Type__c = value;
               
            }*/
            else if(columnId == 'numbers'){
                me.Meeting_Probability__c = value;
               
            }
            /*else{
                //me.Meeting_Probability__c = value;
            }*/

            update me;
        }
        else if(boardId == '1947956543')
        {
            Pipeline_Property__c pipelineProperty = [Select Id,Meeting_Event__c from Pipeline_Property__c where Id =: mid.Pipeline_Property__c];
            Meeting_Event__c me = [Select Id,Agent__r.Name,Director__r.Name from Meeting_Event__c where Id =: pipelineProperty.Meeting_Event__c];

            if(columnId == 'status70'){
                User Ids = [Select Id from User where Name =: value];
                me.Director__c = Ids.Id;
            }
            else if(columnId == 'text7'){
                User Ids = [Select Id from User where Name =: value];
                me.Agent__c = Ids.Id;
               
            }
            /*else if(columnId == 'agent'){
                //me.Meeting_Type__c = value;
               
            }*/
            else if(columnId == 'file9'){
              
                fileUrlUploadUtility.saveFile(pipelineProperty.Id,value);  
               
            }
            /*else{
                //me.Meeting_Probability__c = value;
            
            }*/

            update me;
        }
        else{

        }

        List<Monday_Webhook__c> mw =[Select id from Monday_Webhook__c];
		delete mw;
    }
    
}