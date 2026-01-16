public class CancelMeeting {
    //Methd used to cancel the first meeting
	@AuraEnabled(continuation = true)
    public static boolean deleteOppertunity(string opportunityID) {
        boolean isDeleted = false;
        //try {
            System.debug('opportunityID>>>>>'+opportunityID);
            	Opportunity opp = [Select Id,StageName from Opportunity where Id =:opportunityID ];
            	List<Meeting_Event__c> listForUpdate = new List<Meeting_Event__c>();
            	List<Meeting_Event__c> firstMeetingRecord = [Select id, Recordtype.Name,Meeting_Status__c,Opportunity_Cancel__c,Opportunity__c from Meeting_Event__c where (Opportunity__c=:opportunityID OR (Opportunity__c= null AND Opportunity__c =null))];
                List<Event> EventRecord = [Select id from Event where WhatiD=:opportunityID];
            	List<Property_Expense__c>     	  pelist  = [Select id from Property_Expense__c where Opportunity__c=:opportunityID];
        		List<Property_Other_Income__c>	  poilist = [Select id from Property_Other_Income__c where Opportunity__c=:opportunityID];
                List<Propety_Units__c>		 	  pulist  = [Select id from Propety_Units__c where Opportunity__c=:opportunityID];
                List<Meeting_Rent_Comparable__c>  mrclist = [Select id from Meeting_Rent_Comparable__c where Opportunity__c=:opportunityID];
                List<Property_Income_Expenses__c> pieList = [Select id from Property_Income_Expenses__c where Opportunity__c=:opportunityID];
                List<Pipeline_Property__c>        ppclist = [Select id from Pipeline_Property__c where Pipeline__c=:opportunityID];
                List<Co_Agent__c>        	      calist = [Select id from Co_Agent__c where Pipeline__c=:opportunityID];
            	List<Monday_Items_Id__c>       	  milist = [Select id from Monday_Items_Id__c where Meeting_Event__c IN:firstMeetingRecord];
            	opp.StageName = 'Meaningful Discussion';
            	System.debug('firstMeetingRecord>>>>>'+firstMeetingRecord);
        		System.debug('EventRecord>>>>>'+EventRecord);
                if (firstMeetingRecord.size() > 0 ) {
                    for(Meeting_Event__c me :firstMeetingRecord){
                        if(me.Meeting_Status__c != '6'){
                            me.Meeting_Status__c = '5';
                        }
                        me.Opportunity_Cancel__c = opportunityID;
                        me.Opportunity__c = null;
                        listForUpdate.add(me);
                    }
                    System.debug('listForUpdate'+listForUpdate);
                    update listForUpdate;
                    if(EventRecord.size() > 0){
                        delete EventRecord;
                    }
                    
                    update opp;
                    if (milist.size() > 0){
                    	delete milist;    
                    }
                    if (pelist.size() > 0){
                    	delete pelist;    
                    }
                    if (poilist.size() > 0){
                    	delete poilist;    
                    }
                    if (pulist.size() > 0){
                    	delete pulist;    
                    }
                    if (mrclist.size() > 0){
                    	delete mrclist;    
                    }
                    if (pieList.size() > 0){
                    	delete pieList;    
                    }
                    if (ppclist.size() > 0){
                    	delete ppclist;    
                    }
                    if (calist.size() > 0){
                    	delete calist;    
                    }
                    
                    
                    isDeleted = true;
                }
        /*} /*catch (DmlException e) {
            system.debug('Error' + e.getMessage());
        }*/
        return isDeleted;
    }
    
    //Method used to reschedule the meething
    @AuraEnabled(continuation = true)
    public static String rescheduleMeeting(date startDate, string duration, string opportunityID,String endDates) {
        boolean isMeetingUpdated = false;
        try {
                Meeting_Event__c updateMeeding = [Select id,IsRescheduled__c,Meeting_Status__c, Start_Date__c, End_Time__c,End_Date__c from Meeting_Event__c where 	Opportunity__c =:opportunityID limit 1];
             	System.debug('duration'+duration);
                System.debug('updateMeeding'+updateMeeding);
                System.debug('startDate'+startDate);
                updateMeeding.Meeting_Status__c = '2';
                updateMeeding.IsRescheduled__c = true;
                updateMeeding.Start_Date__c = startDate;
                updateMeeding.End_Time__c = duration;
            String endDate= endDates+':00';
            
            List<String> splitdatetime = endDates.split('T', 2);
            
            List<String> splitdate = splitdatetime[0].split('-', 2);
            
            List<String> splitdate1 = splitdate[1].split('-', 2);
            
            Integer year = Integer.valueof(splitdate[0]);
            
            Integer month = Integer.valueof(splitdate1[0]);
            
            Integer day = Integer.valueof(splitdate1[1]);
            List<String> splittime = splitdatetime[1].split(':', 2);
            
            Integer hour = Integer.valueof(splittime[0]);
            List<String> splitmin = splittime[1].split(':', 2);
            Integer min = Integer.valueof(splitmin[0]);
            System.debug('min '+min );
            updateMeeding.End_Date__c =DateTime.newInstance(year, month, day, hour, min, 0);
      
            	System.debug('updateMeeding'+updateMeeding);
                update updateMeeding;
                isMeetingUpdated = true;
        } catch (DmlException e) {
            system.debug('Error' + e.getMessage());
            return e.getMessage();
        }
        return 'DONE';//isMeetingUpdated;
    }
    
    //Method used to get the old values for the meeting start and end date
    @AuraEnabled(continuation = true)
    public static List<Meeting_Event__c> getOldMeetingValues(string meetingID) {
        List<Meeting_Event__c> oldValues = [Select id, Start_Date__c, End_Time__c from Meeting_Event__c where Opportunity__c=:meetingID limit 1];
        return oldValues;
    }
    
    @AuraEnabled(continuation = true)
    public static Meeting_Event__c getPipelineValues(string oppId) {
        Meeting_Event__c meValue = [Select id, Director__r.Name,Meeting_Note__c,Meeting_Probability__c,Meeting_Status__c,Meeting_Standing__c from Meeting_Event__c where Opportunity__c=:oppId limit 1];
        System.debug('meValue'+meValue);
        return meValue;
    }

     @AuraEnabled(continuation = true)
    public static Meeting_Event__c statusUpdate(string opportunityID,string status) {
        System.debug(opportunityID+'oppId');
        Meeting_Event__c meValue = [Select id, Director__r.Name,Meeting_Standing__c,Meeting_Probability__c,Meeting_Status__c from Meeting_Event__c where Opportunity__c=:opportunityID AND Meeting_Status__c <> '5' limit 1];
        System.debug(meValue+'meValue');
        System.debug(status+'status');
        if(status == '4'){
            meValue.Meeting_Status__c = '4';
        }
        else{
            meValue.Meeting_Status__c = '2';
            if(status != '')
            meValue.Meeting_Standing__c = status;
        }
        System.debug(meValue+'meValue1');
        update meValue;
        return meValue;
    }

    @AuraEnabled(continuation = true)
    public static Meeting_Event__c getRecordId(string opportunityID) {
        Meeting_Event__c recordId = [Select id from Meeting_Event__c where recordtype.name='Proposal' and Opportunity__c=:opportunityID limit 1];
        return recordId;
    }
    @AuraEnabled(continuation = true)
    public static void saveNote(string opportunityID,string meetingNotes) {
        Meeting_Event__c meValue = [Select id,Meeting_Note__c from Meeting_Event__c where Opportunity__c=:opportunityID AND Meeting_Status__c <> '5' limit 1];
        meValue.Meeting_Note__c = meetingNotes;
        update meValue;
    }
}