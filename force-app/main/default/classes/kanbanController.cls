global class kanbanController {
    
    @AuraEnabled(continuation = true)
    global static kanbanWrap getKanbanWrap(String objName, String[] objFields, String kanbanField) {
        List<String> lstPickvals=new List<String>();
        Map<String, Decimal> StageMap = new Map<String, Decimal>();
        List<MapViewModel> OwnermapList = new List<MapViewModel>();
        for (Schema.PicklistEntry a : Schema.getGlobalDescribe().get(objName).getDescribe().fields.getMap().get(kanbanField).getDescribe().getPickListValues())
            lstPickvals.add(a.getValue());
        //system.debug(lstPickvals);
        
        String query = 'SELECT Id, ';
        for(String s:objFields){
            query += s+' ,';
        }
        query = query.removeEnd(',');
        query += ' FROM ' + objName + ' Where Is_Revert__c <> true AND createdbyId =\''+UserInfo.getUserId()+'\' Order By CreatedDate ';
        system.debug('qq  ' + query);
        List<Sobject> records = Database.query(query); 
        
        Set<Id> RecordIds = new Set<Id>();
        StageMap.put('Listed', 2000 ) ; 
        for(Sobject s: records){
            RecordIds.add(s.id);
        }
        system.debug('RecordIds ???' + RecordIds);
        List<Opportunity> Opportunties = [Select id,AccountId, Amount, StageName,Property__c,Property__r.Name,Property__r.Title_Geolocation__Latitude__s,Property__r.Title_Geolocation__Longitude__s,
                                          Property__r.Reonomy_GeoLocation__Latitude__s,Property__r.Reonomy_GeoLocation__Longitude__s from Opportunity where id IN: RecordIds]; 
        
        Decimal SumofClosedAmount = 0.0;
        Decimal SumofListedAmount = 0.0;
        Decimal SumofFirstMeetingAmount = 0.0;
        Decimal SumofINESCROWAmount = 0.0;
        Decimal SumofMeaningfulContactAmount = 0.0;
        Decimal SumofMarketAnalysisAmount = 0.0;
        
        list<ContentVersion> cv = [SELECT Id,Title,FirstPublishLocationId,ContentDocumentId  FROM ContentVersion WHERE FirstPublishLocationId IN: RecordIds];
        Map<Id,list<ContentVersion>> cvMap = new Map<Id,list<ContentVersion>>();
        list<ContentVersion> cvList = new list<ContentVersion>();
        for(Sobject s: records){
            for(ContentVersion c:cv){
                if(c.FirstPublishLocationId == s.id){
                    cvList.add(c);
                }                
            }
            if(cvList.size() > 0){
                cvMap.put(s.Id,cvList);
            }
            cvList = new list<ContentVersion>();
        }  
        
        WrapperMeetingInfo wmi = new WrapperMeetingInfo();
        List<WrapperMeetingInfo> wmiList = new List<WrapperMeetingInfo>();
        list<Meeting_Event__c> me = [Select Id,RecordType.Name,Director__c,Director__r.SmallPhotoUrl,Director__r.Name,Meeting_Probability__c,
                                    Meeting_Standing__c,( select Id,Net_Fee__c From Pipeline_Properties__r),Meeting_Status__c,Meeting_Type__c,
                                    Meeting_Note__c,Opportunity__c,Start_Date__c,End_Time__c,Meeting_Start_Date__c,Meeting_Start_Time__c, 
                                    (select Id,Agent__c,Agent__r.SmallPhotoUrl,Agent__r.Name From Co_Agents__r),CreatedById,CreatedBy.Name,CreatedBy.SmallPhotoUrl FROM Meeting_Event__c WHERE Opportunity__c IN: RecordIds AND Meeting_Status__c <> '5' order by Meeting_Status__c,Meeting_Start_Date__c];
        for(Meeting_Event__c m :me){
            wmi = new WrapperMeetingInfo();
            wmi.Id = m.Id;
            wmi.RecordTypeName = String.valueOf(m.RecordType.Name);
            wmi.DirectorName = m.Director__r.Name;
            wmi.DirectorSmallPhotoUrl = m.Director__r.SmallPhotoUrl;
            wmi.Director = m.Director__c;
            wmi.MeetingProbability = m.Meeting_Probability__c;
            wmi.MeetingType = m.Meeting_Type__c;
            wmi.MeetingNote = m.Meeting_Note__c;
            wmi.Opportunity = m.Opportunity__c;
            wmi.StartDate = m.Meeting_Start_Date__c;
            wmi.CreatedById = m.CreatedById;
            wmi.CreatedByName = m.CreatedBy.Name;
            wmi.CreatedBySmallPhotoUrl = m.CreatedBy.SmallPhotoUrl;
            wmi.EndTime = m.End_Time__c;
            if(m.Meeting_Status__c == '2' || m.Meeting_Status__c == '3' ){
                wmi.MeetingStatus = m.Meeting_Status__c;
                wmi.MeetingStanding = m.Meeting_Standing__c; 
            }
            else if(m.Meeting_Status__c == '4' ){
                wmi.MeetingStatus = 'Completed';
               wmi.MeetingStanding = ''; 
            }
            else if(m.Meeting_Status__c == '6' ){
                wmi.MeetingStatus = 'Did Not Happen';
               wmi.MeetingStanding = ''; 
            }
            else if(m.Meeting_Status__c == '1' ){
                wmi.MeetingStatus = 'Date Passed - Need to Complete';
               wmi.MeetingStanding = ''; 
            }
            else{
                wmi.MeetingStatus = m.Meeting_Status__c;
                wmi.MeetingStanding = ''; 
            }
            
            String a = String.valueOf(m.Start_Date__c);
            String b = '';
            List<String> splitdatetime = a.split('T', 2);
            List<String> splitdatetime1 = splitdatetime[0].split(' ', 2);
            List<String> splitdate     = splitdatetime1[1].split(':', 2);
            List<String> splitdate1    = splitdate[1].split(':', 2);
            if(Integer.Valueof(splitdate[0]) > 12){
                Integer c = Integer.Valueof(splitdate[0]) - 12;
                splitdate[0] = String.valueOf(c);
                b = 'PM';
            }
            else{
                if(Integer.Valueof(splitdate[0]) == 12){
                    b = 'PM'; 
                }else{
                    b = 'AM';
                }
                if(Integer.Valueof(splitdate[0]) == 00){
                    splitdate[0] = '12';
                }
            }

            a = splitdate[0] + ':' +splitdate1[0] +' '+b;
            wmi.Timing = a;


            /*String a = m.Meeting_Start_Time__c;
            List<String> splitdatetime = a.split(' ', 2);
            List<String> splitdate     = splitdatetime[0].split(':', 2);
            List<String> splitdate1    = splitdate[1].split(':', 2);
            a = splitdate[0] + ':' +splitdate1[0] +' '+splitdatetime[1];
            wmi.Timing = a;*/

            for(Pipeline_Property__c plp : m.Pipeline_Properties__r){
                if(plp.Net_Fee__c != null && plp.Net_Fee__c != 0)
                {
                    System.debug('ActualNet_Fee__c>>>>>>>' + plp.Net_Fee__c);
                    wmi.NetFee1PLP =  String.valueOf(plp.Net_Fee__c);
                }
                else{
                    System.debug('ZeroNet_Fee__c>>>>>>>' + plp.Net_Fee__c);
                    wmi.NetFee1PLP =  '0';
                }
                
                break;
            }
            if(m.Co_Agents__r != null && m.Co_Agents__r.size() >0){
                wmi.coAgent = m.Co_Agents__r;
                wmi.agentCont = String.valueof(m.Co_Agents__r.size())+' '+'Agent(s)';
                wmi.cogentExist = true;
            }
            else{
                wmi.cogentExist = false;
            }
            wmi.remainingTagShow = false;
            wmiList.add(wmi);
        }
        Map<Id,list<WrapperMeetingInfo>> meMap = new Map<Id,list<WrapperMeetingInfo>>();
        list<WrapperMeetingInfo> meList = new list<WrapperMeetingInfo>();
        /*for(Sobject s: records){
            for(WrapperMeetingInfo c:wmiList){
                if(c.Opportunity == s.id){
                    meList.add(c);
                }                
            }
            if(meList.size() > 0){
                meMap.put(s.Id,meList);
            }
            meList = new list<WrapperMeetingInfo>();
        } */ 
        for(WrapperMeetingInfo c:wmiList){
            for(Sobject s: records){
                
                if(c.Opportunity == s.id){
                    system.debug(c.Opportunity+'c.Opportunity');
                    system.debug(s.id+'s.id');
                    meList.add(c);
                    meMap.put(s.Id,meList);
                    system.debug(meMap+'meMap');
                }                
            }
            meList = new list<WrapperMeetingInfo>();
        } 
        system.debug(meMap+'meMapo');
        Set<Id> accountIds = new Set<Id>();
        for(Opportunity Opp: Opportunties){
            if(Opp.Amount == null){
                Opp.Amount = 0.0;
            }
            if(Opp.StageName == 'Closed'){
                SumofClosedAmount += Opp.Amount;  
            }            
            else if(Opp.StageName == 'First Meeting'){
                SumofFirstMeetingAmount += Opp.Amount;
            }
            else if(Opp.StageName == 'IN ESCROW'){
                SumofINESCROWAmount += Opp.Amount;   
            }
            else if(Opp.StageName == 'Listed'){
                SumofListedAmount += Opp.Amount;
            }
            else if(Opp.StageName == 'Meaningful Discussion'){
                SumofMeaningfulContactAmount += Opp.Amount;
            }
            else if(Opp.StageName == 'Market Analysis'){
                SumofMarketAnalysisAmount += Opp.Amount;  
            } 
            accountIds.add(Opp.AccountId);
        }
        list<Owner_Status__c> os = [Select ID,last_contacted__c, Last_Contact_Date__c, Log_A_Call__c, Owner__c, Owner_ID__c, Property__c, Status__c,Buyer_Location__c, Potential_Motivation_to_Sell__c,Looking_for__c From Owner_Status__c where Owner__c IN: accountIds Order By Last_Contact_Date__c];
        //system.debug('lastcontactedOrderOS>>>' + os);
        
        Map<Id,list<Owner_Status__c>> osMap = new Map<Id,list<Owner_Status__c>>();
        list<Owner_Status__c> osList = new list<Owner_Status__c>();
        for(Opportunity Opp: Opportunties){
            for(Owner_Status__c o:os){
                if(o.Owner__c == Opp.AccountId){
                    osList.add(o);
                }                
            }
            if(osList.size() > 0){
                //system.debug('lastcontactedOrder>>>' + osList);
                osMap.put(Opp.AccountId,osList);
                //system.debug('lastcontactedOrderMap>>>' + osMap);
            }
            osList = new list<Owner_Status__c>();
        }
        StageMap.put('Meaningful Discussion', SumofMeaningfulContactAmount ) ;        
        StageMap.put('First Meeting', SumofFirstMeetingAmount ) ;      
        StageMap.put('Market Analysis', SumofMarketAnalysisAmount ) ;        
        StageMap.put('Listed', SumofListedAmount ) ;
        StageMap.put('Closed', SumofClosedAmount ) ;
        StageMap.put('IN ESCROW', SumofINESCROWAmount ) ;       
        
        
        //system.debug('StageMap ???' + StageMap);
        OwnermapList = RecentContactsMapAuraService.getPropertiesLocationforOpp(Opportunties); 
        return new kanbanWrap(records, lstPickvals, StageMap,OwnermapList,cvMap,meMap,osMap);
    }

    @AuraEnabled(continuation = true)
    global static Meeting_Event__c saveCoAgent(string coAgent,String meetingId) {  
        
        List<CoAgent> coAgentValue = new List<CoAgent>(); 
        if(coAgent != null && coAgent != ''){
            coAgentValue = (List<CoAgent>) System.JSON.deserialize(coAgent, List<CoAgent>.class);
        }
        Co_Agent__c 	  ca     = new Co_Agent__c();
        List<Co_Agent__c> calist = new List<Co_Agent__c>();
        if(coAgentValue != null && coAgentValue.size()>0){
            for(CoAgent caa : coAgentValue){
                ca = new Co_Agent__c();
                if(caa.coAgent != null && caa.coAgent !=''){
                    ca.Agent__c = caa.coAgent;
                }
                if( caa.meetingEventId != null &&  caa.meetingEventId != ''){
                	ca.Meeting_Event__c = caa.meetingEventId;       
                }
                calist.add(ca);  
           		
        	}
            if(calist != null && calist.size()>0){
                 insert calist;
                 Meeting_Event__c me = [Select Id,(select Id,Agent__c,Agent__r.SmallPhotoUrl,Agent__r.Name From Co_Agents__r)
                                     FROM Meeting_Event__c WHERE Id =: meetingId ];
                return me;
            }
            return null;
        }
        return null;
    }
    public class CoAgent{
        public String         coAgent;
        public String         meetingEventId;
    }
    @AuraEnabled(continuation = true)
    global static String getUpdateStage(Id recId, String kanbanField, String kanbanNewValue) {
        SObject o1 = recId.getSObjectType().newSObject(recId);
        o1.put(kanbanField,kanbanNewValue);
        update o1;
        return 'Success';
    }
    
    @AuraEnabled(continuation = true)
    global static Opportunity getDataforCalendar(Id recordOPPId) {
        Opportunity opp = new Opportunity();
        opp = [Select id,Account.Name,StageName from Opportunity where id=:recordOPPId];
        return opp;
    }

    @AuraEnabled(continuation = true)
    global static Boolean firstMeetingCreated(Id recId) {
        Boolean check = false;
        List<Meeting_Event__c> meList = new List<Meeting_Event__c>();
        meList = [Select id,Meeting_Status__c,Opportunity__c from Meeting_Event__c where Meeting_Status__c <> '5'];
        //system.debug('meList'+meList);
        for(Meeting_Event__c me :meList){
            //system.debug('me.Opportunity__c'+me.Opportunity__c);
            //system.debug('recId'+recId);
            if(me.Opportunity__c == recId ){
                ///if(me.Meeting_Status__c == '5' || me.Meeting_Status__c == null || me.Meeting_Status__c ==''){
                    //system.debug('check'+check);
                    check = true;
                //}
                
            }
        }
        return check;
    }
    
    @AuraEnabled(continuation = true)
    global static Boolean checkDatePassed(Id recId) {
        Boolean check = false;
        List<Meeting_Event__c> meList = new List<Meeting_Event__c>();
        meList = [Select id,Meeting_Status__c,Opportunity__c from Meeting_Event__c];
        for(Meeting_Event__c me :meList){
            if(me.Meeting_Status__c == '1' ){
                check = true;
            }
        }
        return check;
    }

    @AuraEnabled(continuation = true)
    global static List<Pipeline_Property__c> getOppPipelineProperty(Id oppId) {

        List<Pipeline_Property__c> ppList = new List<Pipeline_Property__c>();
        ppList = [Select Id,Pipeline__c,Property__c, Property__r.Name,Property__r.Title_Owner__c,Net_Fee__c from Pipeline_Property__c Where Pipeline__c =: oppId];
        // for(Meeting_Event__c me :meList){
        //     if(me.Meeting_Status__c == '1' ){
        //         check = true;
        //     }
        // }
        system.debug('pipelineProperty>>>>>' + ppList);
        return ppList;
    }


    @AuraEnabled(continuation = true)
    global static Boolean cancelMeeting(Id recId){
        Boolean isCancel = CancelMeeting.deleteOppertunity(recId);
        return isCancel;
    }
    
    @AuraEnabled(continuation = true)
    global static Boolean revertMeeting(Id recId){
        boolean isReverted = false;
        try{
            Opportunity opp = [Select Id,Is_Revert__c,Property__c from Opportunity where Id =:recId ];
            
            opp.Is_Revert__c = true;
            opp.Property__c = null;
            update opp;
            //system.debug('REverted>>>>>>');
            isReverted = true;
        }catch(Exception e){
            //system.debug('Error--'+e.getMessage());
        }
        return isReverted;
    }
    
    
    global class kanbanWrap{
        @AuraEnabled
        global List<sObject> records {get;set;}
        @AuraEnabled
        global List<String> pickVals {get;set;}
        @AuraEnabled
        global Map<String, Decimal> OppStageMap {get;set;}
        @AuraEnabled
        global Map<Id,list<ContentVersion>> cvMap {get;set;}
        @AuraEnabled
        global Map<Id,list<WrapperMeetingInfo>> meMap {get;set;}
        @AuraEnabled 
        global List<MapViewModel> OwnermapList    {get;set;}
        @AuraEnabled
        global Map<Id,list<Owner_Status__c>> osMap {get;set;}
        
        public kanbanWrap(List<sObject> recs, List<String> pVals, Map<String, Decimal> StageMap,List<MapViewModel> OwnermapList,Map<Id,list<ContentVersion>> cvMap,Map<Id,list<WrapperMeetingInfo>> meMap,Map<Id,list<Owner_Status__c>> osMap){
            this.records = recs;
            this.pickVals = pVals;
            this.OppStageMap = StageMap;
            this.OwnermapList = OwnermapList;
            this.cvMap = cvMap;
            this.meMap = meMap;
            this.osMap = osMap;
        }
    }
    public Class WrapperMeetingInfo{ 
        @AuraEnabled public String RecordTypeName {get;set;}
        @AuraEnabled public String DirectorName {get;set;}
        @AuraEnabled public String MeetingProbability {get;set;} 
        @AuraEnabled public String MeetingStatus {get;set;}
        @AuraEnabled public String MeetingType {get;set;} 
        @AuraEnabled public String MeetingNote {get;set;}
        @AuraEnabled public String Opportunity {get;set;}
        @AuraEnabled public String StartDate {get;set;} 
        @AuraEnabled public String Timing {get;set;}
        @AuraEnabled public String EndTime {get;set;}
        @AuraEnabled public String MeetingStanding {get;set;}
        @AuraEnabled public String NetFee1PLP {get;set;}
        @AuraEnabled public List<Co_Agent__c> coAgent {get;set;}
        @AuraEnabled public String DirectorSmallPhotoUrl {get;set;}
        @AuraEnabled public String Director {get;set;}
        @AuraEnabled public String CreatedById {get;set;}
        @AuraEnabled public String CreatedByName {get;set;}
        @AuraEnabled public String CreatedBySmallPhotoUrl {get;set;}
        @AuraEnabled public String agentCont {get;set;}
        @AuraEnabled public Boolean cogentExist {get;set;}
        @AuraEnabled public Boolean remainingTagShow {get;set;}
        @AuraEnabled public String Id {get;set;}
        
        public WrapperMeetingInfo(){}
        /*public WrapperMeetingInfo( String RecordTypeName,String MeetingStanding,String DirectorName,String MeetingProbability,String MeetingStatus,
                                   String MeetingType,String MeetingNote,String Opportunity,String StartDate,String Timing,String EndTime,
                                   List<Co_Agent__c> coAgent,String DirectorSmallPhotoUrl,String Director,String CreatedById,String CreatedByName,
                                   String CreatedBySmallPhotoUrl,String agentCont,Boolean cogentExist,Boolean remainingTagShow,String Id){
            RecordTypeName = RecordTypeName; 
            DirectorName = DirectorName;
            MeetingProbability = MeetingProbability; 
            MeetingType = MeetingType; 
            MeetingNote = MeetingNote;  
            MeetingStatus = MeetingStatus;
            StartDate = StartDate; 
            Timing = Timing;
            EndTime = EndTime; 
            Opportunity = Opportunity;
            MeetingStanding = MeetingStanding;
            NetFee1PLP = NetFee1PLP;
            coAgent = coAgent;
            DirectorSmallPhotoUrl = DirectorSmallPhotoUrl;
            Director = Director;
            CreatedById = CreatedById;
            CreatedByName = CreatedByName;
            CreatedBySmallPhotoUrl = CreatedBySmallPhotoUrl;
            agentCont = agentCont;
            cogentExist = cogentExist;
            remainingTagShow =remainingTagShow;
            Id = Id;
        }*/
    }
}