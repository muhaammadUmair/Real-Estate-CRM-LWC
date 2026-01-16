global without sharing class PipelinePropertyController {
    global static List<propertyMeetingJson>      	propertiesDetailValue;
    global static List<Property_Expense__c>      	pelist;
    global static List<Property_Other_Income__c> 	poilist;
    global static List<Propety_Units__c> 		 	pulist;
    global static List<Meeting_Rent_Comparable__c>  mrclist;
    global static List<Property_Income_Expenses__c> pieList;
    global static List<Property_Expense__c>      	upelist;
    global static List<Property_Other_Income__c> 	upoilist;
    global static List<Propety_Units__c> 		 	upulist;
    global static List<Meeting_Rent_Comparable__c>  umrclist;
    global static List<Property_Income_Expenses__c> upieList;
    global static List<String>                      documentID;
    global static List<ContentDocumentLink>         linkedId ;
    global static string 							propertyID;
    global static string 							ownerID;
    global static string 							oppID;
    global static Opportunity 						opp;
    global static list<calendarWrapper>             calWrapperList {get;set;}
    global static calendarWrapper                   calWrapper {get;set;}
    global static List<Pipeline_Property__c> ppclist;
    global static List<Pipeline_Property__c> ppclistUpdate;
    global static Map<String,String> documentIDMap;
    //Method used to reschedule the meething
    @AuraEnabled
    public static String rescheduleMeeting(String directorid,String startDate, string endTime, string opportunityID,String endDates) {
        try {
                Meeting_Event__c updateMeeding = [Select id,Director__c,IsRescheduled__c,Meeting_Status__c, Start_Date__c, End_Time__c,End_Date__c from Meeting_Event__c where 	Opportunity__c =:opportunityID limit 1];
                
                if(startDate != null && startDate != ''){
                    if(startDate.contains('Z')){
                        startDate = startDate.remove(':00.000Z');
                    }
                    String startDates = startDate+':00';
                    List<String> splitdatetime = startDates.split('T', 2);
                    List<String> splitdate = splitdatetime[0].split('-', 2);
                    List<String> splitdate1 = splitdate[1].split('-', 2);
                    Integer year = Integer.valueof(splitdate[0]);
                    Integer month = Integer.valueof(splitdate1[0]);
                    Integer day = Integer.valueof(splitdate1[1]);
                    List<String> splittime = splitdatetime[1].split(':', 2);
                    Integer hour = Integer.valueof(splittime[0]);
                    Integer min;
                    if(splittime[1].contains(':')){
                        List<String> splittimee = splittime[1].split(':', 2);
                        min = Integer.valueof(splittimee[0]);
                    }
                    else{
                        min = Integer.valueof(splittime[1]);
                    }
                    
                    updateMeeding.Start_Date__c = DateTime.newInstance(year, month, day, hour, min, 0);//valueof('10/30/2016T03:27:00');
                }
                ////System.debug('endDates'+endDates);
                if(endDates != null && endDates != ''){
                    ////System.debug('endDates'+endDates);
                    String endDate = endDates+':00';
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
                    updateMeeding.End_Date__c =DateTime.newInstance(year, month, day, hour, min, 0);//DateTime.valueof(endDate);
                }
                ////System.debug('updateMeeding.End_Time__c'+updateMeeding.End_Time__c);
                ////System.debug('updateMeeding.End_Date__c'+updateMeeding.End_Date__c);
                ////System.debug('updateMeeding.Start_Date__c'+updateMeeding.Start_Date__c);
                ////System.debug('duration'+endTime);
                updateMeeding.Meeting_Status__c = '2';
                updateMeeding.IsRescheduled__c = true;
                updateMeeding.End_Time__c = endTime;
                updateMeeding.Director__c = directorid;
                update updateMeeding;
        } catch (DmlException e) {
            //System.debug('Error' + e.getMessage());
            return e.getMessage();
        }
        return 'DONE';
    }
    /*@AuraEnabled  
    public static RelatedListResult fetchRecs( String recId, String sObjName, String parentFldNam, String strCriteria ) {  
          
        String strTitle = ' (';           
        List < sObject > listsObjects = new List < sObject >();  
        RelatedListResult obj = new RelatedListResult();  
        String strSOQL = 'SELECT Id FROM ' + sObjName + ' WHERE ' + parentFldNam + ' = \'' + recid + '\'';  
        if ( String.isNotBlank( strCriteria ) )  
            strSOQL += ' ' + strCriteria;  
        strSOQL += ' LIMIT 4';  
        listsObjects = Database.query( strSOQL );    
        Integer intCount = listsObjects.size();  
        if ( intCount > 3 ) {  
              
            List < sObject > tempListsObjects = new List < sObject >();  
            for ( Integer i = 0; i <3; i++ )  
                tempListsObjects.add( listsObjects.get( i ) );  
              
            obj.listsObject = tempListsObjects;  
            strTitle += '3+';  
              
        } else {  
              
            obj.listsObject = listsObjects;  
            strTitle += String.valueOf( intCount );  
              
        }  
        strTitle += ')';        
        obj.strTitle = strTitle;  
        return obj;  
          
    }
    */
        public class RelatedListResult {  
          
        @AuraEnabled  
        public String strTitle;  
        @AuraEnabled  
        public List < sObject > listsObject;  
          
    } 
    
    @auraEnabled
    public static List<sObject> getRecords(string inputTxt, string objName) {
        inputTxt = '\'%'+inputTxt+'%\'';
        String Query = 'Select Id, Name FROM '+objName+' WHERE Name LIKE ' + inputTxt;
        return Database.Query(Query);
    }
    
    @AuraEnabled
    public static List <String> getPicklistValues(sObject obj, String fld) {
         
        List <String> pList = new list <String>();
         
        //Get the object type of the SObject.
        Schema.sObjectType objType = obj.getSObjectType();
 
        //Describe the SObject using its object type.
        Schema.DescribeSObjectResult objDescribe = objType.getDescribe();
 
        //Get a map of fields for the SObject
        Map<String, Schema.SObjectField> fieldMap = objDescribe.fields.getMap();
 
        //Get the list of picklist values for this field.
        List<Schema.PicklistEntry > values = fieldMap.get(fld).getDescribe().getPickListValues();
 
        //Add these values to the selectoption list.
        for (Schema.PicklistEntry a: values) {
            pList.add(a.getValue());
        }
        pList.sort();
        return pList;
    }
    
   /* @AuraEnabled(continuation = true)
    public static Opportunity getOPPData(Id oppID){
        Opportunity opp = [Select Id,Account.Name,StageName,Name,CloseDate,Amount,Owner.Name,Type,Campaign.Name,Probability,Budget_Confirmed__c,
                           Discovery_Completed__c,ROI_Analysis_Completed__c,Loss_Reason__c,Property__r.Name,NextStep,Description,
                           LeadSource,CreatedBy.Name,LastModifiedBy.Name from Opportunity where Id =: oppID limit 1];
        return opp; 
    }
    
    @AuraEnabled(continuation = true)
    public static void updateStageName(Id oppID,String StageName){
        Opportunity opp = [Select Id,StageName from Opportunity where Id =: oppID limit 1];
        if(StageName != null && StageName != ''){
            opp.StageName = StageName;
        }
        update opp;
    }
    
    
    @AuraEnabled(continuation = true)
    public static void updateOpp(
        	Id oppID,
            Id AccountName,
            String StageName,
            String Name,
            String LeadSource,
            String Description,
            String NextStep,
            String Amount,
            String Probability,
            Date CloseDate,
            Id Property,
            String LossReason,
            Boolean ROIAnalysisCompleted,
            Boolean  DiscoveryCompleted,
            Boolean  BudgetConfirmed,
            Id PrimaryCampaignSource,
            String Type1)
    {
        	
        Opportunity opp = [Select Id,AccountId,StageName,Name,CloseDate,Amount,Type,CampaignId,Probability,Budget_Confirmed__c,
                           Discovery_Completed__c,ROI_Analysis_Completed__c,Loss_Reason__c,Property__c,NextStep,Description,
                           LeadSource from Opportunity where Id =: oppID limit 1];
        //opp.AccountId = AccountId;
        opp.Id = oppID;
        //System.debug('AccountName'+AccountName);
        if(AccountName != null){
            opp.AccountId = AccountName;
        }
        if(StageName != null && StageName != ''){
            opp.StageName = StageName;
        } 
        if(Name != null && Name != ''){
            opp.Name = Name;
        } 
        if(CloseDate != null){
            opp.CloseDate = CloseDate;
        } 
        if(Amount != null && Amount != ''){
            opp.Amount = Decimal.valueof(Amount);
        } 
        if(Type1 != null && Type1 != ''){
            opp.Type = Type1;
        } 
        if(PrimaryCampaignSource != null){
            opp.CampaignId = PrimaryCampaignSource;
        } 
        if(Probability != null && Probability != ''){
            opp.Probability = Decimal.valueof(Probability);
        } 
        if(BudgetConfirmed != null){
            opp.Budget_Confirmed__c = BudgetConfirmed;
        } 
        if(DiscoveryCompleted != null){
            opp.Discovery_Completed__c = DiscoveryCompleted;
        } 
        if(ROIAnalysisCompleted != null){
            opp.ROI_Analysis_Completed__c = ROIAnalysisCompleted;
        } 
        if(LossReason != null && LossReason != ''){
            opp.Loss_Reason__c = LossReason; 
        } 
        if(Property != null){
            opp.Property__c = Property;
        } 
        if(NextStep != null && NextStep != ''){
            opp.NextStep = NextStep;
        } 
        if(Description != null && Description != ''){
            opp.Description = Description;
        }
        if(LeadSource != null && LeadSource != ''){
            opp.LeadSource = LeadSource; 
        } 
        //System.debug('??opp??'+opp);        
        update opp; 
    }
    */    
    @AuraEnabled(continuation = true)
    public static void deleteDocument(String cdID){
        ContentDocument cd = [Select Id from ContentDocument where Id =: cdID limit 1];
        delete cd; 
    }
    
    @AuraEnabled
    public static Opportunity getTypeFromOpp(Id recordId){
        return [Select Id, Name From Opportunity where Id =:recordId ];
    }
    
    @AuraEnabled
    public static List<Pipeline_Property__c> getPipelineProperties(Id pipeID){
        return [Select Id, Name From Pipeline_Property__c where Pipeline__c =:pipeID ];
    }
    
    public PipelinePropertyController(){}
    
    @AuraEnabled
    public static Opportunity getPipleline_Prop_Owner(Id pipeID){
       return [Select Id,AccountId,Account.Primary_Phone__c,Property__c,Account.RecordTypeId,Account.BillingCity,Account.BillingStreet,Account.BillingState,Account.BillingPostalCode,Account.BillingCountry from Opportunity where Id =: pipeID ];  	
    }
    
    @AuraEnabled
    public static Contact getName(Id pipeID){
        opp = new Opportunity();
        //System.debug('oppid'+pipeID);
        opp =  [Select Id,AccountId from Opportunity where Id =: pipeID ];
        //System.debug('opp'+opp);
        //System.debug('oppsql'+[Select id,firstname,lastname from Contact where AccountId =: opp.AccountId limit 1]);
        return [Select id,firstname,lastname from Contact where AccountId =: opp.AccountId limit 1];
    }
    @AuraEnabled
    public static String getPrimaryPhone(Id ownerId){
        Owner_Phone__c op = [Select Id,Phone__c from Owner_Phone__c where Owner__c =: ownerId And IsPrimary__c = true AND Phone_Status__c = 'Good' LIMIT 1];
        String Phone = op.Phone__c;
        return Phone;
    }
    @AuraEnabled
    public static User getUserID(String name){
        return [Select Id,IsActive from User where Name =: name AND IsActive <> false];
    }
    
    @AuraEnabled
    public static List<Property__c> getPropertiesDetails(List<String> ProIds){
        return PropertyController.getPropertiesDetails(ProIds);    
    }
    
    @AuraEnabled(continuation = true)
    public static User GetCurrentUser(){
        return [Select id, FirstName, LastName, MobilePhone,Phone,MM_Email__c,Email,LICENSE__c,BIG_Title__c,Profile.Name,Signature_img__c,Signature__c From User Where id =: UserInfo.getUserId() Limit 1];    
    }
    
    @AuraEnabled(continuation = true)
    public static Property__c GetPropertyName(ID pid){
        Property__c pro = new Property__c();
        pro= [Select id, Name From Property__c Where id =: pid Limit 1];
     	//System.debug('pro'+pro);
        return pro;
    }
    
    @AuraEnabled(continuation = true)
    public static User GetUser(String name){
        User us = new User();
        us= [Select id, FirstName,LastName,MobilePhone,Phone,MM_Email__c,Email,LICENSE__c,BIG_Title__c,Signature_img__c,Signature__c From User where Name =: name Limit 1]; 
        return us;
    }
    
    @AuraEnabled(cacheable=true)
    public static List<EmailTemplate > GetEmailTemplates(){
        return [Select id, name, Body, HtmlValue, Subject from EmailTemplate where name IN('1st Appointment Letter - Pre')];
    }
    
    @AuraEnabled(continuation = true)
    public static List<Account> GetOwnerDetail(ID aid){
        List<Account> listAcc = new List<Account>();       
        listAcc = [Select Id, Name,Title_of_Properties_Owned__c,Title_of_Units_Owned__c, RecordType.Name,
                   BillingAddress,BillingCity,BillingStreet,BillingState,BillingPostalCode,BillingCountry,
                   Phone_1_Status__c, Phone_10_Status__c, Phone_2_Status__c, Phone_3_Status__c,
                   Phone_4_Status__c, Phone_5_Status__c, Phone_6_Status__c, Phone_7_Status__c,
                   Phone_8_Status__c, Phone_9_Status__c,Phone10__c, Title_Phone2__c, Phone,
                   Title_Phone3__c, Title_Phone4__c, Phone5__c, Phone6__c, Phone7__c, Phone8__c,
                   Phone9__c, Primary_Phone__c From Account Where ID  =:aid];
        return listAcc;
    }
     
    public class calendarWrapper{
      public DateTime start_date {get;set;}
      public DateTime end_date {get;set;}
      public String text {get;set;}   
      public String type {get;set;}  
      public calendarWrapper(){}
    }
    @AuraEnabled(continuation = true)
    public static Opportunity getStage(Id pipelineID){
        return [Select Id,StageName from Opportunity where Id =: pipelineID limit 1];
    }
    @AuraEnabled(continuation = true)
    public static idsWrapper getID(Id pipelineID,String stageName){
        String recordTypeName = '';
        Opportunity opp = [Select Id,StageName from Opportunity where Id =: pipelineID limit 1];
        Meeting_Event__c 				  me 	    = new Meeting_Event__c();
        List<Property_Expense__c>     	  pelist    = new List<Property_Expense__c>();
        List<Property_Other_Income__c>	  poilist   = new List<Property_Other_Income__c>();
        List<Propety_Units__c>		 	  pulist    = new List<Propety_Units__c>();
        List<Meeting_Rent_Comparable__c>  mrclist   = new List<Meeting_Rent_Comparable__c>();
        List<Property_Income_Expenses__c> pieList   = new List<Property_Income_Expenses__c>();
        List<Pipeline_Property__c>        ppclist   = new List<Pipeline_Property__c>();
        List<Co_Agent__c>        	      calist    = new List<Co_Agent__c>();
        List<ContentDocumentLink>         cdllist   = new List<ContentDocumentLink>();
        Set<Id>                           mrcSetIds = new Set<Id>();
        /*if(stageName == 'Market Analysis'){
            recordTypeName = 'Proposal';
        }
        else{*/
            recordTypeName = 'First Meeting';
        //}
        ////System.debug('recordTypeName'+recordTypeName);
        Id meetingRecord = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get(recordTypeName).getRecordTypeId();
        Id peRecord = Schema.SObjectType.Property_Expense__c.getRecordTypeInfosByName().get(recordTypeName).getRecordTypeId();
        Id poiRecord = Schema.SObjectType.Property_Other_Income__c.getRecordTypeInfosByName().get(recordTypeName).getRecordTypeId();
        Id puRecord = Schema.SObjectType.Propety_Units__c.getRecordTypeInfosByName().get(recordTypeName).getRecordTypeId();
        Id mrcRecord = Schema.SObjectType.Meeting_Rent_Comparable__c.getRecordTypeInfosByName().get(recordTypeName).getRecordTypeId();
        Id pieRecord = Schema.SObjectType.Property_Income_Expenses__c.getRecordTypeInfosByName().get(recordTypeName).getRecordTypeId();
        Id ppcRecord = Schema.SObjectType.Pipeline_Property__c.getRecordTypeInfosByName().get(recordTypeName).getRecordTypeId();
        Id caRecord = Schema.SObjectType.Co_Agent__c.getRecordTypeInfosByName().get(recordTypeName).getRecordTypeId();
        ////System.debug('meetingRecord'+meetingRecord);
        ////System.debug('pipelineID'+pipelineID);
        ////System.debug('peRecord'+peRecord);
        me 		= [Select Id,RecordTypeId,Meeting_Note__c,Meeting_Type__c,Meeting_Probability__c,Meeting_Status__c,Start_Date__c, End_Date__c from Meeting_Event__c where Opportunity__c =: pipelineID /*AND RecordTypeId =: meetingRecord*/ limit 1];
        pelist  = [Select Id,Amount__c,Category__c,Opportunity__c,Pipeline_Property__c,Property__c,Name,Property_Income_Expenses__c,RecordTypeId from Property_Expense__c where Opportunity__c =: pipelineID /*AND RecordTypeId =: peRecord*/];
        poilist = [Select Id,RecordTypeId,Amount__c,Category__c,Opportunity__c,Pipeline_Property__c,Property__c,Property_Income_Expenses__c,Name from Property_Other_Income__c where Opportunity__c =: pipelineID /*AND RecordTypeId =: poiRecord*/];
        pulist  = [Select Id,RecordTypeId,Condition__c,Current_Rent__c,Market_Rent__c,Move_In_Date__c,Property_Unit__c,Opportunity__c,Other_Unit__c,Pipeline_Property__c,Property__c,Square_Footage__c,Status__c,Unit_Type__c,Name from Propety_Units__c where Opportunity__c =: pipelineID /*AND RecordTypeId =: puRecord*/];
        mrclist = [Select Id,RecordTypeId,attachFile__c,Mailing_Address__c,Mailing_City__c,Mailing_Country__c,Mailing_State__c,Mailing_Street__c,Mailing_Zip__c,Number__c,Opportunity__c,Other_Source__c,Other_Unit__c,Pipeline_Property__c,Property__c,Rent__c,Name,Source__c,uniqueId__c,Unit_Type__c from Meeting_Rent_Comparable__c where Opportunity__c =: pipelineID/* AND RecordTypeId =: mrcRecord*/];
        pieList = [Select Id,RecordTypeId,Current_Taxes__c,Income_Expenses_Notes__c,Insurance__c,Landscaping__c,Loan_Balance__c,Off_Site_Mgmt__c,On_Site_Mgmt__c,Opportunity__c,Pest_Control__c,Pipeline_Property__c,Property__c,Name,R_M__c,Time_Period_for_All__c,Utilities__c,Yearly_payment__c from Property_Income_Expenses__c where Opportunity__c =: pipelineID /*AND RecordTypeId =: pieRecord*/];
        ppcList = [Select Id,RecordTypeId,Estimated_Value__c,Fee__c,Property__c,Property__r.Name from Pipeline_Property__c where Pipeline__c =: pipelineID /*AND RecordTypeId =: ppcRecord*/];
        calist  = [Select Id,RecordTypeId,Agent__c from Co_Agent__c where Pipeline__c =: pipelineID AND RecordTypeId =: caRecord];

        for(Meeting_Rent_Comparable__c m:mrclist){
            mrcSetIds.add(m.Id);
        }
        if(mrcSetIds.size() > 0){
            cdllist = [Select Id,ContentDocumentId,ContentDocument.Title,LinkedEntityId from ContentDocumentLink where LinkedEntityId IN:mrcSetIds];
        }
        

        idsWrapper idw = new idsWrapper();
        idw.meetingId = me;
        idw.propertyIncomeExpensesIds = pieList;
        idw.propertyExpenseId = pelist;
        idw.propertyOtherIncomeId = poilist;
        idw.propetyUnitsId = pulist;
        idw.meetingRentComparableId = mrclist;
        idw.pipelineProperty = ppcList;
        idw.pipelineCoAgent = calist;
        idw.pipelineContentDocumentLink = cdllist;
        //System.debug('???????????????????/idw'+idw);
        return idw;
    }
    public class idsWrapper{
        @AuraEnabled
        public Meeting_Event__c meetingId {get;set;}
        @AuraEnabled
        public List<Property_Income_Expenses__c> propertyIncomeExpensesIds {get;set;}
        @AuraEnabled
        public List<Property_Expense__c> propertyExpenseId {get;set;}
        @AuraEnabled
        public List<Property_Other_Income__c> propertyOtherIncomeId {get;set;}
        @AuraEnabled
        public List<Propety_Units__c> propetyUnitsId {get;set;}
        @AuraEnabled
        public List<Meeting_Rent_Comparable__c> meetingRentComparableId {get;set;}
        @AuraEnabled
        public List<Pipeline_Property__c> pipelineProperty {get;set;}
        @AuraEnabled
        public List<Co_Agent__c> pipelineCoAgent {get;set;}
        @AuraEnabled
        public List<ContentDocumentLink> pipelineContentDocumentLink {get;set;}
      
      public idsWrapper(){}
    } 
    
    @AuraEnabled(continuation = true)
    public static /*List<Event>*/String getEvent(String pipelineID){
        calWrapperList = new list<calendarWrapper>();
    	List<Event> eventList = new List<Event>(); 
        eventList = [Select id,director__r.Name,StartDateTime,EndDateTime,WhatId,Description from Event];
        for(Event e : eventList){
            //System.debug('e.WhatId'+e.WhatId);
            //System.debug('e.pipelineID'+pipelineID);
            if(e.WhatId != pipelineID){
              calWrapper = new calendarWrapper();
              calWrapper.start_date = e.StartDateTime;
              calWrapper.end_date = e.EndDateTime; 
              calWrapper.type = 'event';
              calWrapper.text = 'Not Avaliable';  
            }
            else{
              //System.debug('e.WhatId'+e.WhatId);
              //System.debug('e.pipelineID'+pipelineID);  
              calWrapper = new calendarWrapper();
              calWrapper.start_date = e.StartDateTime;
              calWrapper.end_date = e.EndDateTime; 
              calWrapper.type = 'event';
              calWrapper.text = e.Description;  
            }
            calWrapperList.add(calWrapper);
        }
        String events = JSON.serialize( calWrapperList);
        return events;
    }
    @AuraEnabled 
    public static void deleteCoAgent(string ids)
    { 
        System.debug(ids+'ids?????????');
        List<DeleteCoAgent> deleteCoAgentValue = new List<DeleteCoAgent>();
        if(ids != null && ids != ''){
            deleteCoAgentValue = (List<DeleteCoAgent>) System.JSON.deserialize(ids, List<DeleteCoAgent>.class);
        }  
        if(deleteCoAgentValue != null){
            Set<Id> idss = new Set<Id>();
            for(DeleteCoAgent d: deleteCoAgentValue){
                idss.add(d.Id);
            }
            List<Co_Agent__c> calist = [Select id from Co_Agent__c where Id IN: idss ];
            //System.debug(calist+'calist?????????');
            delete calist;
        }
    }
    
    @AuraEnabled 
    public static void deleteproperties(string deletepropertiesids)
    { 
        System.debug('deletepropertiesids'+deletepropertiesids);
        List<DeleteProperties> deletePropertyValue = new List<DeleteProperties>();
        if(deletepropertiesids != null && deletepropertiesids != ''){
            deletePropertyValue = (List<DeleteProperties>) System.JSON.deserialize(deletepropertiesids, List<DeleteProperties>.class);
        }  
        if(deletePropertyValue != null){
            Set<Id> idss = new Set<Id>();
            for(DeleteProperties d: deletePropertyValue){
                idss.add(d.Id);
            }
            List<Pipeline_Property__c> calist = [Select id from Pipeline_Property__c where Id IN: idss ];
            System.debug('calist'+calist);
            delete calist;
            
            /*List<Property_Income_Expenses__c> pieList = new List<Property_Income_Expenses__c>();
            pieList = [Select id from Property_Income_Expenses__c where Property__c IN: idss ];
            System.debug('pieList'+pieList);
            if(pieList.size()>0)
            delete pieList;
            
        	List<Propety_Units__c> pulist  = new List<Propety_Units__c>();
            pulist = [Select id from Propety_Units__c where Property__c IN: idss ];
            System.debug('pulist'+pulist);
            if(pulist.size()>0)
            delete pulist;
            
        	List<Property_Other_Income__c> poilist = new List<Property_Other_Income__c>();
            poilist = [Select id from Property_Other_Income__c where Property__c IN: idss ];
            if(poilist.size()>0)
            delete poilist;
            
        	List<Property_Expense__c> pelist  = new List<Property_Expense__c>();
            pelist = [Select id from Property_Expense__c where Property__c IN: idss ];
            if(pelist.size()>0)
            delete pelist;
            
        	List<Meeting_Rent_Comparable__c> mrclist = new List<Meeting_Rent_Comparable__c>();
            mrclist = [Select id from Meeting_Rent_Comparable__c where Property__c IN: idss ];
            if(mrclist.size()>0)
            delete mrclist;*/
        }
        
    }
    
    @AuraEnabled 
    public static void deleteRent(string deleteRentids)
    { 
        List<deleteRent> deletePropertyValue = new List<deleteRent>();
        if(deleteRentids != null && deleteRentids != ''){
            deletePropertyValue = (List<deleteRent>) System.JSON.deserialize(deleteRentids, List<deleteRent>.class);
        }  
        if(deletePropertyValue != null){
            Set<Id> idss = new Set<Id>();
            for(deleteRent d: deletePropertyValue){
                idss.add(d.Id);
            }
        	List<Meeting_Rent_Comparable__c> mrclist = new List<Meeting_Rent_Comparable__c>();
            mrclist = [Select id from Meeting_Rent_Comparable__c where id IN: idss ];
            if(mrclist.size()>0)
            delete mrclist;
        }
        
    }

    @AuraEnabled 
    public static void deleteUnit(string deleteUnitids)
    { 
        List<deleteUnit> deletePropertyValue = new List<deleteUnit>();
        if(deleteUnitids != null && deleteUnitids != ''){
            deletePropertyValue = (List<deleteUnit>) System.JSON.deserialize(deleteUnitids, List<deleteUnit>.class);
        }  
        if(deletePropertyValue != null){
            Set<Id> idss = new Set<Id>();
            for(deleteUnit d: deletePropertyValue){
                idss.add(d.Id);
            }
            
        	List<Propety_Units__c> pulist  = new List<Propety_Units__c>();
            pulist = [Select id from Propety_Units__c where Id IN: idss ];
            if(pulist.size()>0)
            delete pulist;
            
        }
        
    }

    @AuraEnabled 
    public static void deleteOtherIncome(string deleteOtherIncomeids)
    { 
        List<deleteOtherIncome> deletePropertyValue = new List<deleteOtherIncome>();
        if(deleteOtherIncomeids != null && deleteOtherIncomeids != ''){
            deletePropertyValue = (List<deleteOtherIncome>) System.JSON.deserialize(deleteOtherIncomeids, List<deleteOtherIncome>.class);
        }  
        if(deletePropertyValue != null){
            Set<Id> idss = new Set<Id>();
            for(deleteOtherIncome d: deletePropertyValue){
                idss.add(d.Id);
            }
            
        	List<Property_Other_Income__c> poilist = new List<Property_Other_Income__c>();
            poilist = [Select id from Property_Other_Income__c where Id IN: idss ];
            if(poilist.size()>0)
            delete poilist;
            
        }
        
    }

    @AuraEnabled 
    public static void deleteOtherExpense(string deleteOtherExpenseids)
    { 
        List<deleteOtherExpense> deletePropertyValue = new List<deleteOtherExpense>();
        if(deleteOtherExpenseids != null && deleteOtherExpenseids != ''){
            deletePropertyValue = (List<deleteOtherExpense>) System.JSON.deserialize(deleteOtherExpenseids, List<deleteOtherExpense>.class);
        }  
        if(deletePropertyValue != null){
            Set<Id> idss = new Set<Id>();
            for(deleteOtherExpense d: deletePropertyValue){
                idss.add(d.Id);
            }
            List<Property_Expense__c> pelist  = new List<Property_Expense__c>();
            pelist = [Select id from Property_Expense__c where Id IN: idss ];
            if(pelist.size()>0)
            delete pelist;
        }
        
    }


    @AuraEnabled
    public static String insertMeeting(
        							 string meetingrecordId,
        							 string recordType,
                                     string recordId,
                                     string propertyId,
                                     string ownerId,
                                     string oownerAddress,
                                     string oownerFirstName,
                                     string oownerLastName,
                                     string directorid,
                                     string meetingNotes,
                                     string startDates,
        							 string endTime,
                                     string endDates,
                                     string meetingType,
                                     string meetingProbability,     
                                     string meetingStatus,
        							 string meetingStatus1,
                                     string meetingLocation, 
                                     string meetingAddress, 
                                     string meetingStreet, 
                                     string meetingCity, 
                                     string meetingCountry,
                                     string meetingProvince,
                                     string meetingZip, 
                                     string phone,
                                     string properties,
                                     string propertiesDetail,
        							 string coAgent
         													)
    { 
        //System.debug('properties'+properties); 
        System.debug('propertiesDetail'+propertiesDetail);
        List<Property> propertiesValue = new List<Property>();
        if(properties != null && properties != ''){
            propertiesValue = (List<Property>) System.JSON.deserialize(properties, List<Property>.class);
        }  
        if(propertiesDetail != null && propertiesDetail !=''){
            propertiesDetailValue = (List<propertyMeetingJson>) System.JSON.deserialize(propertiesDetail, List<propertyMeetingJson>.class);      
        }  
        List<CoAgent> coAgentValue = new List<CoAgent>();
        //System.debug('coAgent'+coAgent); 
        if(coAgent != null && coAgent != ''){
            coAgentValue = (List<CoAgent>) System.JSON.deserialize(coAgent, List<CoAgent>.class);
        }
         //System.debug('coAgentValue'+coAgentValue); 
        Meeting_Event__c me = new Meeting_Event__c();         
        me.Agent__c =  UserInfo.getUserId();
        if(directorid != null && directorid != ''){
            me.Director__c = directorid;
        }
        if(startDates != null && startDates != ''){
            if(startDates.contains('Z')){
                startDates = startDates.remove(':00.000Z');
            }
            //System.debug('me.Start_Date__c'+startDates);
            String startDate = startDates+':00';
            List<String> splitdatetime = startDates.split('T', 2);
            List<String> splitdate = splitdatetime[0].split('-', 2);
            List<String> splitdate1 = splitdate[1].split('-', 2);
            Integer year = Integer.valueof(splitdate[0]);
            Integer month = Integer.valueof(splitdate1[0]);
            Integer day = Integer.valueof(splitdate1[1]);
            
            List<String> splittime = splitdatetime[1].split(':', 2);
            Integer hour = Integer.valueof(splittime[0]);
            Integer min = Integer.valueof(splittime[1]);
            
            //System.debug('me.Start_Date__c'+startDates);
            me.Start_Date__c = DateTime.newInstance(year, month, day, hour, min, 0);//valueof('10/30/2016T03:27:00');
            //System.debug('me.Start_Date__c'+me.Start_Date__c);
        }//System.debug('endTime'+endTime);
        if(endTime != null && endTime != ''){
            me.End_Time__c = endTime;
        }
        if(endDates != null && endDates != ''){
            String endDate = endDates+':00';
            
            //System.debug('me.Start_Date__c'+endDates);
            
            List<String> splitdatetime = endDates.split('T', 2);
            //System.debug('splitdatetime'+splitdatetime);
            
            List<String> splitdate = splitdatetime[0].split('-', 2);
            //System.debug('splitdatetime'+splitdatetime);
            
            List<String> splitdate1 = splitdate[1].split('-', 2);
            //System.debug('splitdate1'+splitdate1);
            
            Integer year = Integer.valueof(splitdate[0]);
            //System.debug('year'+year);
            
            Integer month = Integer.valueof(splitdate1[0]);
            //System.debug('month'+month);
            
            Integer day = Integer.valueof(splitdate1[1]);
            //System.debug('day'+day);
            
            List<String> splittime = splitdatetime[1].split(':', 2);
            //System.debug('splittime'+splittime);
            
            Integer hour = Integer.valueof(splittime[0]);
            //System.debug('hour'+hour);
            
            List<String> splitmin = splittime[1].split(':', 2);
            Integer min = Integer.valueof(splitmin[0]);
            //System.debug('min '+min );
            me.End_Date__c =DateTime.newInstance(year, month, day, hour, min, 0);//DateTime.valueof(endDate);
            //System.debug('me.End_Date__c'+me.End_Date__c);
        }
        if(oownerFirstName != null && oownerFirstName != ''){
            me.First_Name__c = oownerFirstName;
        }
        if(oownerLastName != null && oownerLastName != ''){
            me.Last_Name__c = oownerLastName;
        }
        if(meetingAddress != null && meetingAddress != ''){
            me.Mailing_Address__c = meetingAddress;
        }
        if(meetingCity != null && meetingCity != ''){
            me.Mailing_City__c = meetingCity;
        }
        if(meetingCountry != null && meetingCountry != ''){
            me.Mailing_Country__c = meetingCountry;
        }
        if(meetingProvince != null &&  meetingProvince != ''){
            me.Mailing_State__c = meetingProvince;
        }
        if(meetingStreet != null && meetingStreet != ''){
            me.Mailing_Street__c = meetingStreet;
        }
        if(meetingLocation != null && meetingLocation != ''){
            me.Meeting_Location__c = meetingLocation;
        }
        if(meetingNotes != null && meetingNotes!= ''){
            me.Meeting_Note__c =meetingNotes;
        }
        if(meetingProbability != null && meetingProbability != ''){
            me.Meeting_Probability__c = meetingProbability;
        }
        if(meetingStatus != null && meetingStatus != ''){
            me.Meeting_Standing__c = meetingStatus;
        }
        if(meetingType != null && meetingType != ''){
            me.Meeting_Type__c =meetingType;
        }
        if(recordId != null && recordId != ''){
            me.Opportunity__c = recordId;
            oppID =recordId;
        }
        if(ownerId != null && ownerId != ''){
            me.Account__c = ownerId;
            ownerID =ownerId;
        }
        if(phone != null && phone != ''){
            me.Phone__c = phone;
        }
        if(meetingZip != null && meetingZip != ''){
            me.Zip__c =  meetingZip;
        }  
        Id meetingRecord;
        if(recordType != null && recordType != ''){
           meetingRecord = Schema.SObjectType.Meeting_Event__c.getRecordTypeInfosByName().get(recordType).getRecordTypeId(); 
           me.RecordtypeId= meetingRecord; 
        }
        //System.debug(meetingrecordId+'meetingrecordId');
        if(meetingrecordId != null && meetingrecordId != ''){
            me.Id = meetingrecordId;
            update me;
        }
        else{
            me.Meeting_Status__c = '2';
	        insert me;   
        }
        ////System.debug('me'+me);
        ////System.debug('me.id'+me.Id);
        Meeting_Event__c meEvent= [Select Id,RecordTypeId,RecordType.Name from Meeting_Event__c where RecordTypeId =: meetingRecord limit 1];
        insertPoperty(propertiesValue,me.Id,recordType);
        if(meEvent.RecordType.Name != 'First Meeting'){
            insertPropertyDetail(propertiesDetailValue,me.Id,recordType);
        }
        insertCoAgent(coAgentValue,me.Id,recordType);
        return me.Id;
    }
    public static void insertPoperty(List<Property> propertiesValue,String meetingEventId,String recordType){
        Pipeline_Property__c 	   ppc     = new Pipeline_Property__c();
        ppclist = new List<Pipeline_Property__c>();
        ppclistUpdate = new List<Pipeline_Property__c>();
        
        if(propertiesValue != null && propertiesValue.size()>0){
            for(Property pro : propertiesValue){
                ppc = new Pipeline_Property__c();
                if(pro.estimatedValue != null && pro.estimatedValue !='' && pro.id != null && pro.id !=''){
                   ppc.Name = pro.id + ' ' + pro.estimatedValue;
                }
                if(pro.estimatedValue != null && pro.estimatedValue !=''){
                    ppc.Estimated_Value__c = Decimal.valueof(pro.estimatedValue);
                }
                if(pro.feeValue != null && pro.feeValue !=''){
                    ppc.Fee__c = Decimal.valueof(pro.feeValue);
                }
                if(pro.pid != null && pro.pid !=''){
                    //System.debug('pro.id'+pro.id);
                    ppc.Property__c = pro.pid;
                }
                if(ownerID != null && ownerID !=''){
                    ppc.Owner__c = ownerID;
                }
                if(oppID != null && oppID !=''){
                    ppc.Pipeline__c = oppID;
                }
                if( meetingEventId != null &&  meetingEventId != ''){
                	ppc.Meeting_Event__c = meetingEventId;       
                }
                if( pro.uniqueId != null &&  pro.uniqueId != ''){
                	ppc.uniqueId__c = pro.uniqueId;       
                }
                
                if(recordType != null && recordType != ''){
                    Id meetingRecord = Schema.SObjectType.Pipeline_Property__c.getRecordTypeInfosByName().get(recordType).getRecordTypeId(); 
                    ppc.RecordtypeId= meetingRecord; 
                }
                if(pro.recordId != null && pro.recordId != ''){
                    ppc.Id = pro.recordId;
                    ppclistUpdate.add(ppc);
                }
                else{
                  ppclist.add(ppc);  
                }
           		
        	}
            if(ppclist != null && ppclist.size()>0){
                 //System.debug('ppclist'+ppclist);
                 insert ppclist;
            }
            //System.debug('ppclist'+ppclist);
            if(ppclistUpdate != null && ppclistUpdate.size()>0){
                 update ppclistUpdate;
            }
            //System.debug('ppclistUpdate'+ppclistUpdate);
        }
    }
    public static void insertPropertyDetail(List<propertyMeetingJson> propertiesDetailValue,String meetingEventId,String recordType){
        Boolean check = false;
        Property_Expense__c         pe  = new Property_Expense__c();
        Property_Other_Income__c    poi = new Property_Other_Income__c();
        Meeting_Rent_Comparable__c  mrc = new Meeting_Rent_Comparable__c();
        Propety_Units__c            pu  = new Propety_Units__c();
        Property_Income_Expenses__c pie = new Property_Income_Expenses__c();
        String uniqueId = '';
        Id pipelinePropertyId;
        pieList = new List<Property_Income_Expenses__c>();
        pulist  = new List<Propety_Units__c>();
        poilist = new List<Property_Other_Income__c>();
        pelist  = new List<Property_Expense__c>();
        mrclist = new List<Meeting_Rent_Comparable__c>();
        upieList = new List<Property_Income_Expenses__c>();
        upulist  = new List<Propety_Units__c>();
        upoilist = new List<Property_Other_Income__c>();
        upelist  = new List<Property_Expense__c>();
        umrclist = new List<Meeting_Rent_Comparable__c>();
        documentIDMap = new Map<String,String>();
        if(propertiesDetailValue != null && propertiesDetailValue.size()>0){
            for(propertyMeetingJson pmj : propertiesDetailValue){
                uniqueId = pmj.uniqueId;
                if(ppclist != null && ppclist.size()>0){
                    for(Pipeline_Property__c p:ppclist){
                        if(uniqueId == p.uniqueId__c){
                            pipelinePropertyId = p.Id;
                        }
                    }
               }
               if(ppclistUpdate != null && ppclistUpdate.size()>0){
                    for(Pipeline_Property__c p:ppclistUpdate){
                        if(uniqueId == p.uniqueId__c){
                            pipelinePropertyId = p.Id;
                        }
                    }
               }
                
                pie = new Property_Income_Expenses__c();
        		if(pmj.Id != null && pmj.Id != ''){
                    propertyID = pmj.pid;
                }
                if(pmj.CurrentTaxes != null && pmj.CurrentTaxes != ''){
                    pie.Current_Taxes__c = Decimal.valueof(pmj.CurrentTaxes);
                    check = true;
                }
                if(pmj.IncomeExpensesNotes != null && pmj.IncomeExpensesNotes != ''){
                    pie.Income_Expenses_Notes__c = pmj.IncomeExpensesNotes;
                    check = true;
                }
                if(pmj.Insurance != null && pmj.Insurance != ''){
                    pie.Insurance__c =pmj.Insurance;
                    check = true;
                }
                if(pmj.Landscaping != null && pmj.Landscaping != ''){
                    pie.Landscaping__c =pmj.Landscaping;
                    check = true;
                }
                if(pmj.LoanBalance != null && pmj.LoanBalance != ''){
                    pie.Loan_Balance__c =Decimal.valueof(pmj.LoanBalance);
                    check = true;
                }
                if(pmj.OffSiteMgmt != null && pmj.OffSiteMgmt != ''){
                    pie.Off_Site_Mgmt__c =pmj.OffSiteMgmt;
                    check = true;
                }
                if(pmj.OnSiteMgmt != null && pmj.OnSiteMgmt != ''){
                    pie.On_Site_Mgmt__c =pmj.OnSiteMgmt;
                    check = true;
                }
                if(pmj.PestControl != null && pmj.PestControl != ''){
                    pie.Pest_Control__c =pmj.PestControl;
                    check = true;
                }
                if(pmj.RM != null && pmj.RM != ''){
                    pie.R_M__c =pmj.RM;
                    check = true;
                }
                if(pmj.TimePeriodforAll != null && pmj.TimePeriodforAll != ''){
                    pie.Time_Period_for_All__c =pmj.TimePeriodforAll;
                    check = true;
                }
                if(pmj.Utilities != null && pmj.Utilities != ''){
                    pie.Utilities__c = pmj.Utilities;
                    check = true;
                }
                if(pmj.Yearlypayment != null && pmj.Yearlypayment != ''){
                    pie.Yearly_payment__c =Decimal.valueof(pmj.Yearlypayment);
                    check = true;
                }
                if(oppID != null && oppID !=''){
                    pie.Opportunity__c = oppID;
                    check = true;
                }
                if(recordType != null && recordType != ''){
                    Id meetingRecord = Schema.SObjectType.Property_Income_Expenses__c.getRecordTypeInfosByName().get(recordType).getRecordTypeId(); 
                    pie.RecordtypeId= meetingRecord;
                    check = true;
                }
                if(pipelinePropertyId != null){
                    pie.Pipeline_Property__c =pipelinePropertyId;
                }
                if(check == true){
                    if(pmj.Id != null && pmj.Id != ''){
                       pie.Property__c =pmj.Id;  
                    }
                    if( meetingEventId != null &&  meetingEventId != ''){
                		//pie.Meeting_Event__c = meetingEventId;       
                	}
                	if(propertyID != null && propertyID != ''){
                		pie.Property__c = propertyID;
               		}
                    if(pmj.incomeExpensesId != null && pmj.incomeExpensesId != '' ){
                        pie.Id = pmj.incomeExpensesId;
                        upieList.add(pie);
                    }else{
                        pieList.add(pie);
                    }   
                    
                    check = false;
                }
                
                List<propertyMeetingJson.RentList> rents = pmj.RentList;
                documentID = new List<String>();
                if(rents != null && rents.size()>0){
                   for(propertyMeetingJson.RentList rent :rents ){
                        mrc = new Meeting_Rent_Comparable__c();
                        if(rent.othertype != null && rent.othertype !='' ){
                           mrc.Other_Source__c =  rent.othertype;
                        }
                        if(rent.othersource != null && rent.othersource !='' ){
                           mrc.Other_Unit__c =  rent.othertype;
                        }
                        if(rent.source != null && rent.source != ''){
                                mrc.Source__c = rent.source;
                                check = true;
                            }
                            if(rent.Rent != null && rent.Rent != ''){
                                mrc.Rent__c = Decimal.valueof(rent.Rent);
                                check = true;
                            }
                            if(rent.address != null && rent.address != ''){
                                mrc.Mailing_Address__c = rent.address;
                                check = true;
                            }
                            if(rent.street != null && rent.street != ''){
                                mrc.Mailing_Street__c = rent.street;
                                check = true;
                            }
                            if(rent.city != null && rent.city != ''){
                                mrc.Mailing_City__c = rent.city;
                                check = true;
                            }
                            if(rent.state != null && rent.state != ''){
                                mrc.Mailing_State__c = rent.state;
                                check = true;
                            }
                        if(rent.country != null && rent.country != ''){
                                mrc.Mailing_Country__c = rent.country;
                                check = true;
                            }
                        if(rent.zip != null && rent.zip != ''){
                                mrc.Mailing_Zip__c = rent.zip;
                                check = true;
                            }
                            if(rent.uniqueId != null && rent.uniqueId != ''){
                                mrc.uniqueId__c = rent.uniqueId;
                            }
                        if(rent.documentId != null && rent.documentId != ''){
                            if(rent.documentId.contains(',')){
                                List<String> docIdList = new List<String>();
                                docIdList = rent.documentId.split(',');
                                for(String s : docIdList){
                                        documentID.add(s);
                                }
                            }
                            else{
                                documentIDMap.put(rent.uniqueId,rent.documentId);
                                documentID.add(rent.documentId);
                            }
                                
                                check = true;
                            }
                        if(oppID != null && oppID !=''){
                            mrc.Opportunity__c = oppID;
                            check = true;
                        }
                        if(recordType != null && recordType != ''){
                            Id meetingRecord = Schema.SObjectType.Meeting_Rent_Comparable__c.getRecordTypeInfosByName().get(recordType).getRecordTypeId(); 
                            mrc.RecordtypeId= meetingRecord;
                            check = true;
                        }
                        if(rent.type_Z != null && rent.type_Z != ''){
                            mrc.Unit_Type__c = rent.type_Z;
                            check = true;
                        }
                        
                        if(pipelinePropertyId != null){
                            mrc.Pipeline_Property__c =pipelinePropertyId;
                        }
                       if(check == true){
                           if(rent.numberRent != null){
                                mrc.Number__c = rent.numberRent;
                                check = true;
                            } 
                           if( meetingEventId != null &&  meetingEventId != ''){
                				//rc.Meeting_Event__c = meetingEventId;       
                		   }
                           if(propertyID != null && propertyID != ''){
                    			mrc.Property__c = propertyID;
               	 		   }
                            if(rent.rentId != null && rent.rentId != ''){
                                mrc.Id = rent.rentId;
                                umrclist.add(mrc);
                            }else{
                                mrclist.add(mrc);
                            }
                           
                           check = false;
                       }
                   }    
                }
                
                List<propertyMeetingJson.UnitList> units = pmj.UnitList;
                if(units != null && units.size()>0){
                   for(propertyMeetingJson.UnitList unit :units ){
                        pu = new Propety_Units__c();

                        if(unit.type_U != null && unit.type_U != ''){
                            pu.Unit_Type__c = unit.type_U;
                            check = true;
                        }
                        if(unit.othertype != null && unit.othertype !='' ){
                           pu.Other_Unit__c =  unit.othertype;
                        }
                		if(unit.condition != null && unit.condition != ''){
                    		pu.Condition__c = unit.condition;
                            check = true;
               	 		}
                        if(unit.currentRent != null && unit.currentRent != ''){
                    		pu.Current_Rent__c = Decimal.valueof(unit.currentRent);
                            check = true;
               	 		}
                       	if(unit.marketRent != null && unit.marketRent != ''){
                    		pu.Market_Rent__c = Decimal.valueof(unit.marketRent);
                            check = true;
               	 		}
                       	if(unit.moveInDate != null && unit.moveInDate != ''){
                    		pu.Move_In_Date__c = Date.valueof(unit.moveInDate);
                            check = true;
               	 		}
                      	if(unit.squareFootage != null && unit.squareFootage != ''){
                    		pu.Square_Footage__c = Decimal.valueof(unit.squareFootage);
                            check = true;
               	 		}
                       	if(unit.status != null && unit.status != ''){
                    		pu.Status__c = unit.status;
                            check = true;
               	 		}
                        if(oppID != null && oppID !=''){
                           pu.Opportunity__c = oppID;
                           check = true;
                        }
                        if(recordType != null && recordType != ''){
                           Id meetingRecord = Schema.SObjectType.Propety_Units__c.getRecordTypeInfosByName().get(recordType).getRecordTypeId(); 
                           pu.RecordtypeId= meetingRecord;
                           check = true;
                        }
                        if(pipelinePropertyId != null){
                            pu.Pipeline_Property__c =pipelinePropertyId;
                        }
                        if(check == true){
                           if(unit.numberUnity != null){
                                pu.Property_Unit__c = String.valueOf(unit.numberUnity);
                                check = true;
                            } 
                           if( meetingEventId != null &&  meetingEventId != ''){
                				//pu.Meeting_Event__c = meetingEventId;       
                		   }
                           if(propertyID != null && propertyID != ''){
                    			pu.Property__c = propertyID;
               	 		   }
                               if(unit.unitId != null && unit.unitId != ''){
                                    pu.Id = unit.unitId;
                                    upulist.add(pu);
                               }else{
                                    pulist.add(pu);
                               }
                           
                           check = false;
                       }
                   }    
                }
                
                List<propertyMeetingJson.OtherIncome> otherIncomes = pmj.OtherIncome;
                if(otherIncomes != null && otherIncomes.size()>0){
                   for(propertyMeetingJson.OtherIncome otherIncome :otherIncomes ){
                        poi = new Property_Other_Income__c();
                        if(otherIncome.amount != null && otherIncome.amount != ''){
                            check = true;
                            poi.Amount__c =  Decimal.valueof(otherIncome.amount);
                        }
                        if(otherIncome.category != null && otherIncome.category != ''){
                            check = true;
                            poi.Category__c = otherIncome.category;
                        }
                        if(recordType != null && recordType != ''){
                           Id meetingRecord = Schema.SObjectType.Property_Other_Income__c.getRecordTypeInfosByName().get(recordType).getRecordTypeId(); 
                           poi.RecordtypeId= meetingRecord;
                           check = true;
                        }
                        if(oppID != null && oppID !=''){
                           poi.Opportunity__c = oppID;
                           check = true;
                        }
                        if(pipelinePropertyId != null){
                            poi.Pipeline_Property__c =pipelinePropertyId;
                        }
                        if(check == true){
                            if( meetingEventId != null &&  meetingEventId != ''){
                                //poi.Meeting_Event__c = meetingEventId;       
                            }
                            if(propertyID != null && propertyID != ''){
                                poi.Property__c = propertyID;
                            }
                            if(otherIncome.otherincomeId != null && otherIncome.otherincomeId != '' ){
                                poi.Id = otherIncome.otherincomeId;
                                upoilist.add(poi);
                            }
                            else{
                                poilist.add(poi); 
                            }
                              
                            check = false;
                        }
                   }
                }
                
                List<propertyMeetingJson.OtherExpense> otherExpenses = pmj.OtherExpense;
                if(otherExpenses != null && otherExpenses.size()>0){
                   for(propertyMeetingJson.OtherExpense otherExpense :otherExpenses){
                       pe = new Property_Expense__c();
                       if(otherExpense.amount != null && otherExpense.amount != ''){
                           check = true;
                           pe.Amount__c =  Decimal.valueof(otherExpense.amount);
                       }
                       if(otherExpense.category != null && otherExpense.category != ''){
                            check = true;
                            pe.Category__c = otherExpense.category;
                       }
                       if(recordType != null && recordType != ''){
                           Id meetingRecord = Schema.SObjectType.Property_Expense__c.getRecordTypeInfosByName().get(recordType).getRecordTypeId(); 
                           pe.RecordtypeId= meetingRecord;
                           check = true;
                       }
                       if(oppID != null && oppID !=''){
                           pe.Opportunity__c = oppID;
                           check = true;
                       }
                       if(pipelinePropertyId != null){
                        pe.Pipeline_Property__c =pipelinePropertyId;
                       }
                       if(check == true){
                           if( meetingEventId != null &&  meetingEventId != ''){
                                //pe.Meeting_Event__c = meetingEventId;       
                           }
                           if(propertyID != null && propertyID != ''){
                                pe.Property__c = propertyID;
                           }
                           if(otherExpense.otherExpenseId != null && otherExpense.otherExpenseId != '' ){
                                pe.Id = otherExpense.otherExpenseId;
                                upelist.add(pe); 
                            }
                            else{
                                pelist.add(pe);
                            }
                             
                       }
                   } 
                }
                
            }
            
            if(pulist != null && pulist.size()>0){
                //System.debug('mrclist');
                insert pulist; 
            }
            if(upulist != null && upulist.size()>0){
                update upulist; 
            } 
               
            if(mrclist != null && mrclist.size()>0){
                //System.debug('mrclist');
                insert mrclist; 
            }  
            if(umrclist != null && umrclist.size()>0){
                update umrclist; 
            }  
            if(poilist != null && poilist.size()>0){
                //System.debug('poilist'+poilist);
                insert poilist; 
            }
            if(upoilist != null && upoilist.size()>0){
                update upoilist; 
            }
            if(pelist != null && pelist.size()>0){
                //System.debug('pelist'+pelist);
                insert pelist; 
            }
            if(upelist != null && upelist.size()>0){
                update upelist; 
            }
            if(pieList != null && pieList.size()>0){
                //System.debug('pieList'+pieList);
                insert pieList; 
            }
            if(upieList != null && upieList.size()>0){
                update upieList;
            }
            //System.debug('documentID'+documentID);
            linkedId = new List<ContentDocumentLink>();
            ContentDocumentLink cdl;
            /*if(documentID != null && documentID.size()>0){
                for(String dId : documentID ){
                    cdl = new ContentDocumentLink();
					cdl.ContentDocumentId = dId;
					cdl.LinkedEntityId = meetingEventId;
					cdl.ShareType = 'V';
                    linkedId.add(cdl);
                }
            }*/
            if(mrclist != null && mrclist.size()>0){
                for(Meeting_Rent_Comparable__c m : mrclist){
                    String code = documentIDMap.get(m.uniqueId__c);
                    cdl = new ContentDocumentLink();
					cdl.ContentDocumentId = code;
					cdl.LinkedEntityId = m.Id;
					cdl.ShareType = 'V';
                    linkedId.add(cdl);
                }
            }
            //System.debug('linkedId'+linkedId);
            if(linkedId != null && linkedId.size()>0){
                insert linkedId;
            }	
        }   
    }

    @AuraEnabled
    public static void insertFile(string LinkedEntityId,string ContentDocumentId)
    {
        List<ContentDocumentLink> cdlList = [Select id from ContentDocumentLink where LinkedEntityId =: LinkedEntityId ];
        if(cdlList.size() > 0){
            delete cdlList;
        }
        ContentDocumentLink cdl = new ContentDocumentLink();
        cdl.ContentDocumentId = ContentDocumentId;
        cdl.LinkedEntityId = LinkedEntityId;
        cdl.ShareType = 'V';
        insert cdl;
    }


    public static void insertCoAgent(List<CoAgent> coAgentValue,String meetingEventId,String recordType){
        //System.debug(coAgentValue+'coAgentValue?????????');
        Co_Agent__c 	  ca     = new Co_Agent__c();
        List<Co_Agent__c> calist = new List<Co_Agent__c>();
        List<Co_Agent__c> calistUpdate = new List<Co_Agent__c>();
        if(coAgentValue != null && coAgentValue.size()>0){
            for(CoAgent caa : coAgentValue){
                ca = new Co_Agent__c();
                if(caa.id != null && caa.id !=''){
                   ca.Name = caa.id;
                }
                if(caa.id != null && caa.id !=''){
                    ca.Agent__c = caa.id;
                }
                if(oppID != null && oppID !=''){
                    ca.Pipeline__c = oppID;
                }
                if( meetingEventId != null &&  meetingEventId != ''){
                	ca.Meeting_Event__c = meetingEventId;       
                }
                if(recordType != null && recordType != ''){
                    Id meetingRecord = Schema.SObjectType.Co_Agent__c.getRecordTypeInfosByName().get(recordType).getRecordTypeId(); 
                    ca.RecordtypeId= meetingRecord; 
                }
                if(caa.recordId != null && caa.recordId != ''){
                    ca.Id = caa.recordId;
                    calistUpdate.add(ca);
                }
                else{
                     //System.debug('calist'+ca);
                     calist.add(ca);  
                }
           		
        	}
            if(calist != null && calist.size()>0){
                 //System.debug('calist'+calist);
                 insert calist;
            }
        }
        
    }
    public class Property{
        public String         property;
        public String         estimatedValue;
        public String         feeValue;
        public String         id;
        public String         pid;
		public String         recordId;
        public String         uniqueId;
        public List<UnitList> unitList;
    
        
    }
    public class CoAgent{
        public String         id;
		public String         recordId;
        public String         rId;
    }
    public class DeleteCoAgent{
        public String         id;
    }
	public class DeleteProperties{
        public String         id;
    }  
    public class deleteRent{
        public String         id;
    }  
    public class deleteUnit{
        public String         id;
    }  
    public class deleteOtherIncome{
        public String         id;
    }  
    public class deleteOtherExpense{
        public String         id;
    }   
     
    public class Agent {
    }
    public class UnitList {
    }
   
}