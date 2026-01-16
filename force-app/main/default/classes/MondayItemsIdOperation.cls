public class MondayItemsIdOperation {

    public static void updateInMondayNew(Id meetingEventId,Id pipelinePropertyId,String mondayId,String stageName,boolean isUpdate){

        OpportunityService.WrapMondayParam wrapMondayParam = new OpportunityService.WrapMondayParam();
        String coagentString = '';
        String coagent = '';
        String sdatetime = '';

        if(stageName == 'First Meeting')
        {
            Meeting_Event__c me = [Select Id,RecordType.Name,Agent__r.Name,Director__r.Name,Start_Date__c,Meeting_Probability__c,Meeting_Type__c,Meeting_Status__c,Attendance__c from Meeting_Event__c where Id =: meetingEventId];
            Decimal meetingProbability = 0;
            List<Co_Agent__c> ca = [Select Id,Name,Agent__r.Name from Co_Agent__c where Meeting_Event__c =: me.Id];
            if(ca.size()>0){
                for(Co_Agent__c c : ca){
                    coagentString = coagentString + c.Agent__r.Name  + ', '; 
                } 
                
                if(coagentString != null)
                {
                    coagent = coagentString.Substring(0,coagentString.length()-2);
                }
            }
            if(me.Start_Date__c != null)
            {
             sdatetime = String.valueOf(me.Start_Date__c);
            }
            if(me.Meeting_Probability__c != null)
            {
                meetingProbability = Decimal.valueOf( me.Meeting_Probability__c.substring(0,me.Meeting_Probability__c.length()-1));
            }
    
            wrapMondayParam.meetingEventId = me.Id;
            wrapMondayParam.mondayId = mondayId;
            wrapMondayParam.stageName = stageName;
            wrapMondayParam.director = me.Director__r.Name;
            wrapMondayParam.agent = me.Agent__r.Name;
            wrapMondayParam.coAgent = coagent;
            wrapMondayParam.probability = meetingProbability;
            wrapMondayParam.meetingType = me.Meeting_Type__c;
            wrapMondayParam.meetingStatus = me.Meeting_Status__c;
            wrapMondayParam.Status = 'Working on it';
            wrapMondayParam.meetingDate = sdatetime;
            wrapMondayParam.meetingAttendance = me.Attendance__c;
        }
        else 
        {
            Pipeline_Property__c pipelineProperty = [Select Id,Meeting_Event__c,Estimated_Value__c from Pipeline_Property__c where Id =: pipelinePropertyId];
            Meeting_Event__c me = [Select Id,RecordType.Name,Agent__r.Name,Director__r.Name,Start_Date__c,Meeting_Type__c,Meeting_Standing__c,
                                    Priority_Status__c,First_Name__c,Last_Name__c,Mailing_Address__c,
                                    Mailing_City__c,Mailing_State__c,Zip__c,Phone__c,Meeting_Note__c 
                                    from Meeting_Event__c where Id =: pipelineProperty.Meeting_Event__c];
            List<Co_Agent__c> ca = [Select Id,Name,Agent__r.Name from Co_Agent__c where Meeting_Event__c =: pipelineProperty.Meeting_Event__c];
            if(ca.size()>0){
                for(Co_Agent__c c : ca){
                    coagentString = coagentString + c.Agent__r.Name  + ', '; 
                } 
                
                
                if(coagentString != null)
                {
                    coagent = coagentString.Substring(0,coagentString.length()-2);
                }
            }
            if(me.Start_Date__c != null)
            {
             sdatetime = String.valueOf(me.Start_Date__c);
            }
            
            wrapMondayParam.meetingEventId = me.Id;
            wrapMondayParam.mondayId = mondayId;
            wrapMondayParam.stageName = stageName;
            wrapMondayParam.director = me.Director__r.Name;
            wrapMondayParam.agent = me.Agent__r.Name;
            wrapMondayParam.coAgent = coagent;
            wrapMondayParam.meetingType = me.Meeting_Type__c;
            wrapMondayParam.meetingStatus = me.Meeting_Standing__c;
            wrapMondayParam.meetingDate = sdatetime;

            wrapMondayParam.priorityStatus = me.Priority_Status__c;
            wrapMondayParam.firstName = me.First_Name__c;
            wrapMondayParam.lastName = me.Last_Name__c;
            wrapMondayParam.mailingAddress = me.Mailing_Address__c;
            wrapMondayParam.mailingCity = me.Mailing_City__c;
            wrapMondayParam.mailingState = me.Mailing_State__c;
            wrapMondayParam.zip = me.Zip__c;
            wrapMondayParam.phone = me.Phone__c;
            wrapMondayParam.meetingNote = me.Meeting_Note__c;
            wrapMondayParam.estimatedValue = pipelineProperty.Estimated_Value__c;
        }
    	
        updateItemInMondayNew(JSON.serialize(wrapMondayParam));  
    }

    @future (callout=true)  
    public static void updateItemInMondayNew(String mondayParam) {
        String response = OpportunityService.updateItemInMondayNew(mondayParam);
        
    }
}