public class MasterPropertySearchPageController{
    
    public static boolean isOnwerAttemptInclude = false;
    public static boolean isAttempt = false;
    public static boolean isOnwerStatusInclude = false;
    public static List<Integer> perPageRecordsCount = new List<Integer>();
    public static Integer recordCounts = 0;
     public static String formatphonenumber(String cphone) {
        String fphone = cphone.replaceAll('\\\\D','');
        
        if (fphone.length() == 10) {
        fphone = formatphonenum(fphone);
        return fphone;
        }
        else {
        return cphone;
        }
        
        }
     static String formatphonenum (String s) {
            s = '(' + s.substring(0, 3) + ') ' + s.substring(3, 6) + '-' + s.substring(6);
            return s;
        }
    @AuraEnabled 
    public  static List<Owner> OwnersList {get;set;} 
    @AuraEnabled 
    public  static List<Ownercsv> OwnercsvList {get;set;} 
    @AuraEnabled 
    public  static List<MapViewModel> OwnermapList {get;set;} 
    @AuraEnabled 
    public  static OwnerContainer OwnerContainerList  {get;set;} 
    @AuraEnabled
    public  static List<Property__c> AllProperties {get;set;}
         
    public static string CurrentUserID  {get;set;}
    @AuraEnabled 
    public static List<Save_Searches__c> SearchList {get;set;}
        
    public MasterPropertySearchPageController(){
        CurrentUserID  = UserInfo.getUserId();
        Id profileId= userinfo.getProfileId();
		String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
        ObjleList = new List<LetterEmail>();
        
    }
    @AuraEnabled(continuation = true)
    public static String GetCurrentUserProfile(){
        Id profileId= userinfo.getProfileId();
		String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
        return profileName;
    }
    @AuraEnabled(continuation = true)
    public static User GetCurrentUser(){
        return [Select id, FirstName, LastName, MobilePhone,Phone,MM_Email__c,Email,LICENSE__c,BIG_Title__c,Profile.Name,Signature_img__c,Signature__c From User Where id =: UserInfo.getUserId() Limit 1];   
    }
    @AuraEnabled(continuation = true)
    public static List<Note__c> GetNotesByPropertyID(Id pid){
        List<Note__c> notes = new List<Note__c>();
        for(Note__c n : [Select ID, Name, Content__c from Note__c where Property_Owner__c =: pid]){
            System.debug('n????'+n);
            if(n.Content__c != null && n.Content__c != '')
            { 
                n.Content__c = n.Content__c.stripHtmlTags();
            }
            //n.url__c='https://bigrealestate.lightning.force.com/lightning/r/Note__c/'+n.id+'/view';notes.add(n);
            Id profileId= userinfo.getProfileId();
            String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
            if (profileName == 'Partner Community User') {
                n.url__c='https://bigrealestate.force.com/homepage/s/detail/' + n.id;
            }
            else{
                //n.url__c='/lightning/r/Note__c/'+n.id+'/view';
                //n.url__c='https://bigrealestate.force.com/homepage/s/detail/' + n.id;notes.add(n);
                n.url__c='/' + n.id;}
            notes.add(n);
        }
        return notes;
    }
    @AuraEnabled(continuation = true)
    public static Boolean isOwnerCreated(){
        List<AsyncApexJob> jobs = [Select ID from AsyncApexJob where ApexClass.Name='ReonomyPropertyDetialsController' And JobType='Future' and Status = 'Queued' ];
        Boolean isJob = false;
        if(jobs.size() > 0){isJob = true;
        }
        return !isJob;
    }
    /*@AuraEnabled
    public static List<Property> GetPropertiesByOwnerIDAura(Id oid){
        system.debug(oid+'???????oid');
        return GetPropertiesByOwnerID(oid);
    }*/
    @AuraEnabled(continuation = true)
    public static List<Property> GetPropertiesByOwnerID(Id oid){
        List<Property> pro = new List<Property>();
        Property p = new Property();
        for(Property__c n : [Select ID, Name, Title_Parcel_Number__c from Property__c where Title_Owner__c =: oid Limit 100]){
            p = new Property();
        
            p.ID = n.ID;
            p.pName = n.Name;
            p.pAddress = '';
            p.parcal = n.Title_Parcel_Number__c;
            pro.add(p);
        }
        return pro;
    }
    public class Property{
        @AuraEnabled public string ID {get;set;}
        @AuraEnabled public string pName {get;set;}
        @AuraEnabled public String pAddress       {get;set;}
        @AuraEnabled public String parcal       {get;set;}
        
    }
    @AuraEnabled(continuation = true)
    public static Task GetSaveLogACall(ID ownerID, ID propertyID, String subject, String comment){
        Id sampleid = '0011k00000heDuBAAU'; System.debug('object is '+ sampleid.getsobjecttype());
        Task t = new Task();
        t.Subject = subject;
        t.Description = comment;
        t.Owner__c = ownerID;
        t.WhatId = propertyID;
        t.Type = 'Call';
        insert t;
        return t;
    }
     @AuraEnabled(continuation = true)
    public static String GetObjectName(ID objid){
        String objectName = String.valueof(objid.getsobjecttype());
        return objectName;
    }
    
    /*@AuraEnabled(continuation = true)
    public static List<	Opportunity> GetOpp(){
        List<Opportunity> task = new List<Opportunity>();
        List<Opportunity> tasks = [Select ID, AccountId, StageName, CreatedDate From Opportunity limit 100] ;
        for(Opportunity P: tasks)
        {
            P.AccountId = P.AccountId;
            P.StageName = P.StageName;
        }
        System.debug('tasks'+tasks);
        return tasks;    
    }
    
    @AuraEnabled(continuation = true)
    public static Opportunity InsertOpp(){
        Opportunity task = new Opportunity();
        task.Name = 'Test';
        task.AccountId = '0011k00000k2Rx2AAE';
        task.CloseDate = System.today();
        task.StageName = 'First Meeting';
        insert task;
        System.debug('tasks'+task);
        return task;    
    }
    
    @AuraEnabled(continuation = true)
    public static Opportunity UpdateOpp(){
        Opportunity task = new Opportunity();
        Opportunity tasks = [Select ID, AccountId, StageName, CreatedDate From Opportunity where Id = '0061k000008xaiIAAQ'] ;
        tasks.Name = 'Testing';
        tasks.AccountId = '0011k00000kdAzLAAU';
        tasks.StageName = 'Proposal';
        update tasks;
        System.debug('tasks'+tasks);
        return tasks;    
    }*/
    
    @AuraEnabled(continuation = true)
    public static List<Log_A_Call__c> GetLogACallByPropertyOwner(Id pid, Id oid){
		if(oid == null){
            return null;
        }
        List<Log_A_Call__c> task = new List<Log_A_Call__c>();
        List<Log_A_Call__c> tasks = [Select ID, Outcome__c, Comments__c, CreatedDate, createddate__c From Log_A_Call__c Where Owner__c =: oid /*AND Outcome__c != 'Meaningful Discussion'*/  order by CreatedDate desc Limit 10] ;
        for(Log_A_Call__c P: tasks)
        {
            Id profileId= userinfo.getProfileId();
			String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
            if (profileName == 'Partner Community User') {
                P.url__c='https://bigrealestate.force.com/homepage/s/detail/' + P.id;
            }
            else{
                //P.url__c='/lightning/r/Log_A_Call__c/'+P.id+'/view';
                //P.url__c='https://bigrealestate.force.com/homepage/s/detail/' + P.id;
                P.url__c='/' + P.id;
            }
            //P.url__c='https://bigrealestate.lightning.force.com/lightning/r/Log_A_Call__c/'+P.id+'/view';
            //P.url__c='https://bigrealestate--developerp.lightning.force.com/lightning/r/Log_A_Call__c/'+P.id+'/view';
            
            P.Outcome__c = P.Outcome__c;
            P.Comments__c = P.Comments__c;
            String dat = String.valueof(P.CreatedDate);
            List<String> splitdat = dat.split(' ',2);
            P.createddate__c = splitdat[0];task.add(P);
        }
        System.debug('tasks'+tasks);
        return task;          
    }
    @AuraEnabled(continuation = true)
    public static List<Log_A_Call__c> GetLogACallByPropertyOwners(Id pid, Id oid){
        if(oid == null){
            return null;
        }
      
        List<Log_A_Call__c> task = new List<Log_A_Call__c>();
        List<Log_A_Call__c> tasks = [Select ID, Outcome__c, Comments__c, CreatedDate, createddate__c From Log_A_Call__c Where Owner__c =: oid AND Outcome__c = 'Meaningful Discussion'  order by CreatedDate desc Limit 10] ;
        for(Log_A_Call__c P: tasks)
        {
            Id profileId= userinfo.getProfileId();
			String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
            if (profileName == 'Partner Community User') {
                P.url__c='https://bigrealestate.force.com/homepage/s/detail/' + P.id;
            }
            else{
                //P.url__c='/lightning/r/Log_A_Call__c/'+P.id+'/view';
                //P.url__c='https://bigrealestate.force.com/homepage/s/detail/' + P.id;
                P.url__c='/' + P.id;
            }
           
            //P.url__c='https://bigrealestate.lightning.force.com/lightning/r/Log_A_Call__c/'+P.id+'/view';
            
            P.Outcome__c = P.Outcome__c;
            P.Comments__c = P.Comments__c;
            String dat = String.valueof(P.CreatedDate);
            List<String> splitdat = dat.split(' ',2);
            P.createddate__c = splitdat[0];task.add(P);
        }
        System.debug('tasks'+task);
        return task;
        
        
    }
    @AuraEnabled
    Public static List<LetterEmail> ObjleList {get; set;}        
    @AuraEnabled(continuation = true)
    public static List<LetterEmail> GetLettersByPropertyOwner(Id pid, Id oid){
        list<Letter_Email__c> le = new list<Letter_Email__c>();
        LetterEmail  ObjLE = new LetterEmail();
        ObjleList = new List<LetterEmail>();
        try{
            le= [Select id, Name,Send_Date__c,ADD_ONS__c,Agent__c, Agent__r.Name, Property__r.Name, Owner_Name__c, Property_Name__c, 
            Senior_Director__c, Senior_Director__r.Name, Is_Sent__c 
             from Letter_Email__c where Property__c =:pid AND Owners__c =:oid Order by Send_Date__c desc limit 5]; 
            system.debug(le + ' <><>le<><>');
            for(Letter_Email__c obj: le){
                ObjLE.Ltid = obj.Id; 
                ObjLE.Name = obj.Name; 
                /*if(obj.ADD_ONS__c!=null){ 
                    ObjLE.ADDONS = obj.ADD_ONS__c;
                }
                else{
                    ObjLE.ADDONS = '';
                }*/
                if(obj.Agent__c!=null){ObjLE.AgentId   = obj.Agent__c;ObjLE.AgentName = obj.Agent__r.Name;
                }
                else{
                    ObjLE.AgentId   = '';
                    ObjLE.AgentName = '';
                }
                if(obj.Property__r.Name!=null){
                    ObjLE.PropertyName = obj.Property__r.Name;
                }
                else{ObjLE.PropertyName = '';
                }    
                if(obj.Senior_Director__c!=null){ObjLE.SeniorDirectorId = obj.Senior_Director__c;ObjLE.SeniorDirectorName = obj.Senior_Director__r.Name;
                    
                }
                else{ 
                    ObjLE.SeniorDirectorId = '';
                    ObjLE.SeniorDirectorName = '';
                }
                if(obj.Is_Sent__c == True){ObjLE.IsSent = 'Yes';
                }else{
                    ObjLE.IsSent = 'No';                
                }    
                if(obj.Owner_Name__c!=null){
                    ObjLE.OwnerName = obj.Owner_Name__c;
                }else{
                    ObjLE.OwnerName = '';               
                }
                if(obj.Send_Date__c!=null){
                    ObjLE.SendDate = obj.Send_Date__c;
                }
                system.debug(ObjLE + ' <><>ObjLE<><>');
                ObjleList.add(ObjLE);
                ObjLE = new LetterEmail();
                
            }
            system.debug(ObjleList + ' <><>ObjleList<><>');
            
            return ObjleList;
        }catch(Exception e){}
        return null;    
    }
    public class LetterEmail{    
        @AuraEnabled public string Ltid       {get; set;}
        @AuraEnabled public string Name      {get; set;}
        @AuraEnabled public string ADDONS    {get; set;}
        @AuraEnabled public string AgentId   {get; set;}
        @AuraEnabled public string AgentName {get; set;}
        @AuraEnabled public string PropertyName         {get; set;}
        @AuraEnabled public string SeniorDirectorId     {get; set;}
        @AuraEnabled public string SeniorDirectorName   {get; set;}
        @AuraEnabled public string IsSent       {get; set;}
        @AuraEnabled public string OwnerName    {get; set;}
        @AuraEnabled public Date SendDate     {get; set;}
        public LetterEmail(){}
        public LetterEmail(
            string LId, 
            String LName,
            String ADDONS, 
            string AgtId, 
            String Agname, 
            String Pname, 
            string SDID, 
            String SDName, 
            String isent, 
            string owname, 
            Date SDate)
        {
            Ltid = LId;
            Name = LName;
            ADDONS = ADDONS;
            AgentId   = AgtId;
            AgentName = Agname;
            PropertyName = Pname;
            SeniorDirectorId = SDID;
            SeniorDirectorName = SDName;
            IsSent = isent;
            OwnerName = owname;
            SendDate = SDate;
        }           
    }
    @AuraEnabled(continuation = true)
    public static OwnerContainer/*List<Owner>*/ GetSearchforOwners(WrapperPropInfo propInfo)
    {
        System.debug('propInfotesting by ahad'+propInfo);
        OwnersList = new List<Owner>();
        OwnercsvList = new List<Ownercsv>();
        OwnerContainerList = new OwnerContainer();
        propInfo.Status =  propInfo.Status.replace('&#124;','|');
        List<String> ListofStatus =  propInfo.Status.split(',');        
        for(string s: ListofStatus ){
            if(s == 'Open'){
                propInfo.Status = 'Open';
            	GetSearchforOwner(propInfo);
            }else if(s == 'Left Message'){propInfo.Status = 'Left Message'; GetSearchforOwner(propInfo);
            }
            else if(s == 'Follow up'){propInfo.Status = 'Follow up'; GetSearchforOwner(propInfo);                
            }
            else if(s == 'Meaningful Discussion'){propInfo.Status = 'Meaningful Discussion'; GetSearchforOwner(propInfo);
            }
            else if(s == 'Unreachable'){propInfo.Status = 'Unreachable w/ Provided Info'; GetSearchforOwner(propInfo);
            }
        }
        return OwnerContainerList;     
    }
    List<Property__c> propertyList = new List<Property__c>();
    public static List<Property__c> GetCSVInfos(WrapperPropInfo propInfo)
    {
        System.debug('propInfo'+propInfo);
        AllProperties = new List<Property__c>();
        propInfo.Status =  propInfo.Status.replace('&#124;','|');
        List<String> ListofStatus =  propInfo.Status.split(',');        
        for(string s: ListofStatus ){
            if(s == 'Open'){
                propInfo.Status = 'Open';
            	GetCSVInfo(propInfo);
            }else if(s == 'Left Message'){propInfo.Status = 'Left Message'; GetCSVInfo(propInfo);
            }
            else if(s == 'Follow up'){propInfo.Status = 'Follow up'; GetCSVInfo(propInfo);                
            }
            else if(s == 'Meaningful Discussion'){propInfo.Status = 'Meaningful Discussion'; GetCSVInfo(propInfo);
            }
            else if(s == 'Unreachable'){propInfo.Status = 'Unreachable w/ Provided Info'; GetCSVInfo(propInfo);
            }
            
        }
        return AllProperties;     
    }
    
    @AuraEnabled(continuation = true)
    public static Integer GetSearchforOwnersCounts(WrapperPropInfo propInfo)
    {
        //OwnersList = new List<Owner>();
        //OwnercsvList = new List<Ownercsv>();
        recordCounts = 0;
        propInfo.Status =  propInfo.Status.replace('&#124;','|');
        System.debug('????Status????'+propInfo.Status);
        List<String> ListofStatus =  propInfo.Status.split(',');
        System.debug('????ListofStatus????'+propInfo.Status);        
        for(string s: ListofStatus ){
            if(s == 'Open'){
                propInfo.Status = 'Open';
            	recordCounts += GetSearchforOwnerCounts(propInfo);
            }
            else if(s == 'Left Message'){propInfo.Status = 'Left Message'; recordCounts += GetSearchforOwnerCounts(propInfo);
            }
            else if(s == 'Follow up'){propInfo.Status ='Follow up'; recordCounts += GetSearchforOwnerCounts(propInfo);                
            }
            else if(s == 'Meaningful Discussion'){propInfo.Status = 'Meaningful Discussion'; recordCounts += GetSearchforOwnerCounts(propInfo);
            }
            else if(s == 'Unreachable'){propInfo.Status = 'Unreachable w/ Provided Info'; recordCounts += GetSearchforOwnerCounts(propInfo);
            }
            
        }
        return recordCounts;     
    }
    @AuraEnabled(continuation = true)
    public static Map<String,Integer> GetSearchforStatusCounts(WrapperPropInfo propInfo)
    {
        Map<String,Integer> statusCount = new Map<String,Integer>();
        recordCounts = 0;
        propInfo.Status =  propInfo.Status.replace('&#124;','|');
        List<String> ListofStatus =  propInfo.Status.split(',');
        Integer i= 0;
        for(i = 0;i<5;i++){
            if(i == 0){
                propInfo.Status = 'Open';
            	recordCounts = GetSearchforOwnerCounts(propInfo);
            	statusCount.put('Open',recordCounts);
            }
            else if(i == 1){propInfo.Status = 'Left Message'; recordCounts = GetSearchforOwnerCounts(propInfo);
                                         statusCount.put('LeftMessage',recordCounts);
            }
            else if(i == 2){propInfo.Status = 'Follow up';  recordCounts = GetSearchforOwnerCounts(propInfo);                
            						  statusCount.put('Followup',recordCounts);
                                     }
            else if(i == 3){propInfo.Status = 'Meaningful Discussion';  recordCounts = GetSearchforOwnerCounts(propInfo);
            									  statusCount.put('MeaningfulDiscussion',recordCounts);
                                                 }
            else if(i == 4){propInfo.Status = 'Unreachable w/ Provided Info';  recordCounts = GetSearchforOwnerCounts(propInfo);
                statusCount.put('Unreachable',recordCounts);
            }
        }        
        /*for(string s: ListofStatus ){
            System.debug('???????????????S?????????????????'+s);
            if(s == 'Open'){
                propInfo.Status = 'Open';
            	recordCounts = GetSearchforOwnerCounts(propInfo);
            	statusCount.put(s,recordCounts);
            }
            else if(s == 'Left Message'){propInfo.Status = 'Left Message'; recordCounts = GetSearchforOwnerCounts(propInfo);
                                         statusCount.put('LeftMessage',recordCounts);
            }
            else if(s == 'Follow up'){propInfo.Status = 'Follow up';  recordCounts = GetSearchforOwnerCounts(propInfo);                
            						  statusCount.put('Followup',recordCounts);
                                     }
            else if(s == 'Meaningful Discussion'){propInfo.Status = 'Meaningful Discussion';  recordCounts = GetSearchforOwnerCounts(propInfo);
            									  statusCount.put('MeaningfulDiscussion',recordCounts);
                                                 }
        }*/
        return statusCount;     
    }
    
    public static List<Property__c> GetCSVInfo(WrapperPropInfo propInfo)
    {
        isOnwerAttemptInclude = false;
        isOnwerStatusInclude = false;
        List<Owner_Status__c> oStatusList = new List<Owner_Status__c>();
        List<Owner_Attempt__c> oAttemptsList = new List<Owner_Attempt__c>();
        List<Sale__c> oSalesList = new List<Sale__c>();
        Set<String> propsSalesId = new Set<String>();
        Set<String> ownersId = new Set<String>();
        Set<String> ownersAttemptId = new Set<String>();
        List<Property__c> Props = new List<Property__c>();
        if((propInfo.AttemptedDate != null && propInfo.AttemptedDate != '') ||  (propInfo.AttemptedDateTo != null && propInfo.AttemptedDateTo != ''))
        {
            oAttemptsList = getOwnerAttemptDetail(propInfo.AttemptedDate,propInfo.AttemptedDateTo);
            system.debug('oAttemptsList ' + oAttemptsList );
            if(oAttemptsList.size() > 0)
            {
                isAttempt = true;
                for(Owner_Attempt__c oAttempt: oAttemptsList)
                {
                    ownersAttemptId.add(oAttempt.Owner__c);
                }
            }
        }
        if((propInfo.DateAcquired != null && propInfo.DateAcquired != '') ||  (propInfo.DateAcquiredTo != null && propInfo.DateAcquiredTo != ''))
        {
            oSalesList = getPropertySaleDetail(propInfo.DateAcquired,propInfo.DateAcquiredTo);
            system.debug('oSalesList ' + oSalesList );
            if(oSalesList.size() > 0)
            {
                for(Sale__c oSale: oSalesList)
                {
                    propsSalesId.add(oSale.Property__c);
                }
            }
        }
        
        if(propInfo.Status != 'Unreachable w/ Provided Info'){
            oStatusList = getOwnerStatusDetailByStatu(propInfo.Status, propInfo.sorfFieldName, propInfo.sortType, propInfo.LastContactDate, propInfo.LastContactDateTo,propInfo.BuyerLocation,propInfo.PotentialMotivation,propInfo.Lookingfor);
            system.debug('oStatusList2 ' + oStatusList );
            if(oStatusList.size() > 0){
                for(Owner_Status__c oStatus: oStatusList){
                    ownersId.add(oStatus.Owner__c);
                }
            }
            Props = /*FindProperties*/DoPropertySearchOnly( propInfo,ownersId,ownersAttemptId,propsSalesId);
            
        }
        else{
            if(isAttempt){
                system.debug('isAttempt ' + isAttempt );Props = /*FindProperties*/DoPropertySearchOnly( propInfo,null,ownersAttemptId,propsSalesId);
            }else{Props = /*FindProperties*/DoPropertySearchOnly( propInfo, null,null,propsSalesId);
            }
            
        }
        Set<ID> ownerIDs = new Set<ID>();
        Set<ID> propIDs = new Set<ID>();
        AllProperties = new List<Property__c> ();
         
        System.debug('????O????wnerContainerList'+OwnerContainerList);
        
        Owner Powner = new Owner();
        Ownercsv Pownercsv = new Ownercsv();
        if(Props != null){
            for(Property__c P: Props){
                ownerIDs.add(p.Title_Owner__c);
                propIDs.add(P.id);
                //OwnProMap.put(P.Title_Owner__c, P.Id);
                //OwnProNameMap.put(P.Title_Owner__c, P.Name);
                AllProperties.add(P);
            }
        }
        if(oAttemptsList.size() == 0){
            oAttemptsList = [Select ID, Attempted_Date__c,Owner__c From Owner_Attempt__c where User__c =: UserInfo.getUserId()];
                    
        }
        Id profileId= userinfo.getProfileId();
		String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
        
        return AllProperties;
    }
    
    public static OwnerContainer/*List<Owner>*/ GetSearchforOwner(WrapperPropInfo propInfo)
    {
        isOnwerAttemptInclude = false;
        isOnwerStatusInclude = false;
        List<Owner_Status__c> oStatusList = new List<Owner_Status__c>();
        List<Owner_Attempt__c> oAttemptsList = new List<Owner_Attempt__c>();
        Set<String> ownersId = new Set<String>();
        Set<String> ownersAttemptId = new Set<String>();
        List<Sale__c> oSalesList = new List<Sale__c>();
        Set<String> propsSalesId = new Set<String>();
        List<Property__c> Props = new List<Property__c>();
        if((propInfo.AttemptedDate != null && propInfo.AttemptedDate != '') ||  (propInfo.AttemptedDateTo != null && propInfo.AttemptedDateTo != '')){oAttemptsList = getOwnerAttemptDetail(propInfo.AttemptedDate,propInfo.AttemptedDateTo);
            system.debug('oAttemptsList ' + oAttemptsList );
            if(oAttemptsList.size() > 0){isAttempt = true;for(Owner_Attempt__c oAttempt: oAttemptsList){ownersAttemptId.add(oAttempt.Owner__c);
                }
            }
        
        }
        if((propInfo.DateAcquired != null && propInfo.DateAcquired != '') ||  (propInfo.DateAcquiredTo != null && propInfo.DateAcquiredTo != ''))
        {
            oSalesList = getPropertySaleDetail(propInfo.DateAcquired,propInfo.DateAcquiredTo);
            system.debug('oSalesList ' + oSalesList );
            if(oSalesList.size() > 0)
            {
                for(Sale__c oSale: oSalesList)
                {
                    propsSalesId.add(oSale.Property__c);
                }
            }
        }
        if(propInfo.Status != 'Unreachable w/ Provided Info'){
            oStatusList = getOwnerStatusDetailByStatu(propInfo.Status, propInfo.sorfFieldName, propInfo.sortType, propInfo.LastContactDate, propInfo.LastContactDateTo,propInfo.BuyerLocation,propInfo.PotentialMotivation,propInfo.Lookingfor);
            system.debug('oStatusList2 ' + oStatusList );
            if(oStatusList.size() > 0){
                for(Owner_Status__c oStatus: oStatusList){
                    ownersId.add(oStatus.Owner__c);
                }
            }
            Props = /*FindProperties*/DoPropertySearchOnly(propInfo,ownersId,ownersAttemptId,propsSalesId);
            
        }
        else{
            if(isAttempt){
                system.debug('isAttempt ' + isAttempt );Props = /*FindProperties*/DoPropertySearchOnly( propInfo,null,ownersAttemptId,propsSalesId);
            }else{Props = /*FindProperties*/DoPropertySearchOnly( propInfo, null,null,propsSalesId);
            }
            
        }
        system.debug(Props + ' Props ??<>');
        Set<ID> ownerIDs = new Set<ID>();
        Set<ID> propIDs = new Set<ID>();
        List<Property__c> AllProperties = new List<Property__c> ();
         
        System.debug('????O????wnerContainerList'+OwnerContainerList);
        
        Owner Powner = new Owner();
        Ownercsv Pownercsv = new Ownercsv();
        if(Props != null){
            for(Property__c P: Props){
                ownerIDs.add(p.Title_Owner__c);
                propIDs.add(P.id);
                //OwnProMap.put(P.Title_Owner__c, P.Id);
                //OwnProNameMap.put(P.Title_Owner__c, P.Name);
                AllProperties.add(P);
            }
        }
        
        if(propInfo.Status == ''){
            //lastContactedDateList = getLastLogACallByUser(ownerIDs);
        }
        if(oAttemptsList.size() == 0){
            oAttemptsList = [Select ID, Attempted_Date__c,Owner__c From Owner_Attempt__c where User__c =: UserInfo.getUserId()];
                    
        }
        Id profileId= userinfo.getProfileId();
		String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
        if(AllProperties != null){
            decimal index = 0;
            for(Property__c P: AllProperties){
                Powner = new Owner();
                Pownercsv = new Ownercsv();
				Pownercsv.a00_PropertyID  = P.Id;                
                Pownercsv.a01_OwnerID  = P.Title_Owner__c;
                Pownercsv.a02_Owner_Name = P.Title_Owner__r.Name;
                Pownercsv.a04_Property_Address_Number = P.Title_Address_Number__c;
                Pownercsv.a05_Property_Street_Prefix = (P.Title_Street_Prefix__c != null? P.Title_Street_Prefix__c: '');
                Pownercsv.a06_Property_Street = P.Title_Street__c;
                Pownercsv.a07_Property_City = P.Title_City__c;
                Pownercsv.a08_Property_State = P.Title_State__c;
                Pownercsv.a09_Property_Zip = P.Title_Zip_Code__c;
                Pownercsv.a10_Owner_Street = P.Title_Owner__r.BillingStreet/*+' '+P.Title_Owner__r.BillingCity+','+P.Title_Owner__r.BillingState+' '+P.Title_Owner__r.BillingPostalCode*/;
                Pownercsv.a11_Owner_City = P.Title_Owner__r.BillingCity;
                Pownercsv.a12_Owner_State = P.Title_Owner__r.BillingState;
                Pownercsv.a13_Owner_Zip = P.Title_Owner__r.BillingPostalCode; 
                //Pownercsv.PropertyID = P.Id;
                //Pownercsv.OwnerID = P.Title_Owner__c;
                OwnercsvList.add(POwnercsv);
                if(!propInfo.csv){
                	Powner.index = index;
                Powner.ID = P.Title_Owner__c + '-propertyID';
                POwner.PrimaryOwnerName = P.Title_Owner__r.Name;
                POwner.OwnerId = P.Title_Owner__c;
                Powner.PropertyId = P.Id;
            	if (profileName == 'Partner Community User') {
                	Powner.PrimaryOwnerURL = 'https://bigrealestate.force.com/homepage/s/account/' + P.Title_Owner__c;
               		Powner.PropertyNameURL = 'https://bigrealestate.force.com/homepage/s/detail/' + P.Id;
               		
            	}
            	else{
                	Powner.PrimaryOwnerURL = '/' + P.Title_Owner__c;
               		Powner.PropertyNameURL = '/' + P.Id;
            	}
                //Powner.PrimaryOwnerURL = 'https://bigrealestate.lightning.force.com/lightning/r/Account/'+ P.Title_Owner__c +'/view';
                //Powner.PropertyNameURL = 'https://bigrealestate.lightning.force.com/lightning/r/Property__c/'+ P.Id +'/view';
                Powner.sortType = propInfo.sortType;
                Powner.sortFieldNumer = propInfo.sorfFieldName;
                Powner.PropertyName = P.Name;
                Powner.gbdstatus = P.Title_Owner__r.GBD_Status__c;
                Powner.isPrimary = String.valueof(P.Title_Owner__r.IsPrimary__c);
                Powner.RLongitude = String.valueof(P.Reonomy_GeoLocation__Longitude__s);        
         		Powner.RLatitude = String.valueof(P.Reonomy_GeoLocation__Latitude__s);
                Powner.TLongitude = String.valueof(P.Title_Geolocation__Longitude__s);         
         		Powner.TLatitude = String.valueof(P.Title_Geolocation__Latitude__s);
                Powner.Addressnumber = P.Title_Address_Number__c;
                Powner.LikelyToSell = P.Likely_To_Sell__c;
                //Powner.AttemptDate = P.Title_Owner__r.Attempt_Date__c;
                System.debug('Powner.Addressnumber'+Powner.Addressnumber);
                Powner.StreetPrefix = P.Title_Street_Prefix__c;
                System.debug(' Powner.StreetPrefix'+ Powner.StreetPrefix);
                Powner.Street = P.Title_Street__c;
                System.debug('Powner.Street'+Powner.Street);
                Powner.City = P.Title_City__c;
                System.debug('Powner.City '+Powner.City );
                Powner.State = P.Title_State__c;
                System.debug('Powner.State'+Powner.State);
                Powner.Zip =P.Title_Zip_Code__c ;
                System.debug('Powner.Zip'+Powner.Zip);
                
                Boolean isCalled = false;
                if(P.Title_Owner__r.Status__c !=null){
                    Powner.status = P.Title_Owner__r.Status__c;
                }else{Powner.status = 'Open';}
                if(propInfo.Status != 'Unreachable w/ Provided Info' && P.Title_Owner__r.Status__c != 'Unreachable w/ Provided Info'){
                    for(Owner_Status__c os: oStatusList ){
                        if(P.Title_Owner__c == os.Owner__c ){
                            Powner.LastContacted = String.ValueOf(os.Last_Contact_Date__c.format());
                            isCalled = true;
                            Powner.status = os.Status__c;
                            
                        }
                    }
                }
                for(Owner_Attempt__c oa : oAttemptsList){
                    if(P.Title_Owner__c == oa.Owner__c ){
                        Powner.AttemptDate = oa.Attempted_Date__c;
                    }
                    
                }
                /*if(P.Title_Owner__r.Last_Contact_Date__c!=null){
                    //Date dt = P.Last_Contact_Date__c;
                    //String formattedDate = dt.format().ToString();
                    Powner.LastContacted = P.Title_Owner__r.Last_Contact_Date__c.format();
    
                }else*/
                if(!isCalled)
                {Powner.LastContacted = '-';}
                
                /*if(P.Description!=null){
                    Powner.Notes = P.Description;
                }else{Powner.Notes= '';}*/
                
                //if(P.Reonomy_Total_Units__c!=null){
                //    Powner.NoOfUnits = String.ValueOf(P.Reonomy_Total_Units__c);
                
                //}else 
                if(P.Title_Number_of_Units__c!=null){
                    Powner.NoOfUnits = String.ValueOf(P.Title_Number_of_Units__c);
                
                }else{Powner.NoOfUnits = '-';}
                
                if(P.Title_Owner__r.Title_of_Properties_Owned__c!=null){
                    Powner.NoPropinOwned = String.ValueOf(P.Title_Owner__r.Title_of_Properties_Owned__c);
                }else{Powner.NoPropinOwned = '-';}
                if(P.Title_Owner__r.Primary_Phone__c != null && P.Title_Owner__r.Primary_Phone__c!=''){
                
                    Powner.PhoneNumber = formatphonenumber(P.Title_Owner__r.Primary_Phone__c);
                }else if(P.Title_Owner__r.Display_Phone__c != null && P.Title_Owner__r.Display_Phone__c!=''){
                    Powner.PhoneNumber = formatphonenumber(P.Title_Owner__r.Display_Phone__c);
                }
                /*else if(P.Title_Owner__r.Phone != null  && P.Title_Owner__r.Phone!=''){
                    
                    Powner.PhoneNumber = formatphonenumber(P.Title_Owner__r.Phone);
                    
                }else if(P.Title_Owner__r.Title_Phone2__c!=null && P.Title_Owner__r.Title_Phone2__c!=''){
                    
                    Powner.PhoneNumber = formatphonenumber(P.Title_Owner__r.Title_Phone2__c);
                    
                }else if(P.Title_Owner__r.Title_Phone3__c!=null && P.Title_Owner__r.Title_Phone3__c!=''){
                    
                    Powner.PhoneNumber = formatphonenumber(P.Title_Owner__r.Title_Phone3__c);
                    
                }else if(P.Title_Owner__r.Title_Phone4__c!=null && P.Title_Owner__r.Title_Phone4__c!=''){
                    
                    Powner.PhoneNumber = formatphonenumber(P.Title_Owner__r.Title_Phone4__c);
                    
                }*/else{Powner.PhoneNumber = '';}
                
                OwnersList.add(POwner);
        		  
                index = index+1;    
                }
                
            }
        }
        Integer aaa;
        System.debug('OwnercsvList'+OwnercsvList);
        if(OwnersList.size()>0){
           System.debug('OwnersList'+OwnersList);
        	System.debug('OwnercsvList'+OwnercsvList);
        
        	OwnerContainerList.OwnerList = OwnersList;
        	OwnerContainerList.OwnermapList = RecentContactsMapAuraService.getPropertiesLocation(OwnersList); 
        }
        else{
            OwnerContainerList.OwnerList = OwnersList;
        }
        OwnersList.sort();
        
        OwnerContainerList.OwnerscsvList = OwnercsvList;
        

        //return OwnersList;  
        return OwnerContainerList;
    }
    public static Integer/*List<Owner>*/ GetSearchforOwnerCounts(WrapperPropInfo propInfo)
    {
        isOnwerAttemptInclude = false;
        isOnwerStatusInclude = false;
        List<Owner_Status__c> oStatusList = new List<Owner_Status__c>();
        List<Owner_Attempt__c> oAttemptsList = new List<Owner_Attempt__c>();
        Set<String> ownersId = new Set<String>();
        Set<String> ownersAttemptId = new Set<String>();
        List<Sale__c> oSalesList = new List<Sale__c>();
        Set<String> propsSalesId = new Set<String>();
        if((propInfo.AttemptedDate != null && propInfo.AttemptedDate != '') ||  (propInfo.AttemptedDateTo != null && propInfo.AttemptedDateTo != '')){
            oAttemptsList = getOwnerAttemptDetail(propInfo.AttemptedDate,propInfo.AttemptedDateTo);
            system.debug('oAttemptsList ' + oAttemptsList );
            if(oAttemptsList.size() > 0){
                isAttempt = true;
                for(Owner_Attempt__c oAttempt: oAttemptsList){
                    ownersAttemptId.add(oAttempt.Owner__c);
                }
            }
        
        }
        if((propInfo.DateAcquired != null && propInfo.DateAcquired != '') ||  (propInfo.DateAcquiredTo != null && propInfo.DateAcquiredTo != ''))
        {
            oSalesList = getPropertySaleDetail(propInfo.DateAcquired,propInfo.DateAcquiredTo);
            system.debug('oSalesList ' + oSalesList );
            if(oSalesList.size() > 0)
            {
                for(Sale__c oSale: oSalesList)
                {
                    propsSalesId.add(oSale.Property__c);
                }
            }
        }
        if(propInfo.Status != 'Unreachable w/ Provided Info'){
            oStatusList = getOwnerStatusDetailByStatu(propInfo.Status, propInfo.sorfFieldName, propInfo.sortType, propInfo.LastContactDate, propInfo.LastContactDateTo,propInfo.BuyerLocation,propInfo.PotentialMotivation,propInfo.Lookingfor);
            system.debug('oStatusList2 ' + oStatusList );
            if(oStatusList.size() > 0){
                for(Owner_Status__c oStatus: oStatusList){
                    ownersId.add(oStatus.Owner__c);
                }
            }
            return DoPropertySearchOnlyCount( propInfo,ownersId,ownersAttemptId,propsSalesId);
            
        }
        else{
            if(isAttempt){
                system.debug('isAttempt ??????' + isAttempt );
                return DoPropertySearchOnlyCount(propInfo,null,ownersAttemptId,propsSalesId);
            }else{
                system.debug('isAttempt ?????' + isAttempt );
                return DoPropertySearchOnlyCount( propInfo, null,null,propsSalesId);
            }
            
        }
        
    }    
    /*public static List<AggregateResult> getLastLogACallByUser(Set<ID> ownerIDs){
        List<AggregateResult> llag = [Select Owner__c, Outcome__c, MAX(CreatedDate)cDate from Log_A_Call__c Where CreatedById =: UserInfo.getUserId() And Owner__c IN :ownerIDs Group By Owner__c, Outcome__c Limit 9999];
        return llag;
    }*/ 
    public static List<Owner_Status__c> getOwnerStatusDetailByStatu(String Status, String sorfFieldName, String sortType,String LastContactDate,String LastContactDateTo,String BuyerLocation,String PotentialMotivation,String Lookingfor){
        //List<Owner_Status__c> oStatuses = new List<Owner_Status__c>();
        String selectFields = 'Select ID, Last_Contact_Date__c, Log_A_Call__c, Owner__c, Owner_ID__c, Property__c, Status__c,Buyer_Location__c, Potential_Motivation_to_Sell__c,Looking_for__c ';
        String selectTable = 'From Owner_Status__c ';
        String whereClause = ' where OwnerId = ' +'\'' + UserInfo.getUserId() + '\''+'And Owner__r.Status__c = \'Open\'';
        String sortStatment = '';
        String query = '';
        if(Status != '' && Status != 'Open'){
            whereClause += ' And Status__c = \'' + Status + '\' ';
            //oStatuses = [Select ID, Last_Contact_Date__c, Log_A_Call__c, Owner__c, Owner_ID__c, Property__c, Status__c From Owner_Status__c where Created_By__c =: UserInfo.getUserId() And Status__c =:Status limit 9999];
            //System.debug('oStatuses'+oStatuses);
        }
        if(LastContactDate!=null && LastContactDate!='' && LastContactDateTo!=null && LastContactDateTo!=''){
            isOnwerStatusInclude = true;
            whereClause += ' AND Last_Contact_Date__c >= ' + String.valueOf(Date.ValueOf(LastContactDate)).removeEnd(' 00:00:00');
            whereClause += ' AND Last_Contact_Date__c <= ' + String.valueOf(Date.ValueOf(LastContactDateTo)).removeEnd(' 00:00:00');
        }
        else if(LastContactDate!=null && LastContactDate!=''){
            isOnwerStatusInclude = true;
            whereClause += ' AND Last_Contact_Date__c >= ' + String.valueOf(Date.ValueOf(LastContactDate)).removeEnd(' 00:00:00');
        }
        else if(LastContactDateTo!=null && LastContactDateTo!=''){
            isOnwerStatusInclude = true;
            whereClause += ' AND Last_Contact_Date__c <= ' + String.valueOf(Date.ValueOf(LastContactDateTo)).removeEnd(' 00:00:00');
        }
        if(PotentialMotivation != null && PotentialMotivation != ''){
            isOnwerStatusInclude = true;
            PotentialMotivation = PotentialMotivation.replace('&#124;','|');
                List<String> ListofPotentialMotivations =  PotentialMotivation.split(',');
                whereClause += ' AND Potential_Motivation_to_Sell__c IN ( '; 

                for(string s: ListofPotentialMotivations ){
                    whereClause +=  '\'' + s + '\'' + ',';
                }
                whereClause= whereClause.removeEnd(',');
                whereClause += ' )';
                system.debug(whereClause + ' subq markets <><><>');
            //whereClause += ' AND Potential_Motivation_to_Sell__c = \'' + PotentialMotivation + '\' ';
        }
        
        if(BuyerLocation != null && BuyerLocation != ''){
            isOnwerStatusInclude = true;
            BuyerLocation = BuyerLocation.replace('&#124;','|');
                List<String> ListofBuyerLocations =  BuyerLocation.split(',');
                whereClause += ' AND Buyer_Location__c IN ( '; 

                for(string s: ListofBuyerLocations ){
                    whereClause +=  '\'' + s + '\'' + ',';
                }
                whereClause= whereClause.removeEnd(',');
                whereClause += ' )';
                system.debug(whereClause + ' subq markets <><><>');
           // whereClause += ' AND Buyer_Location__c = \''  + BuyerLocation + '\' ';
        }
        
        if(Lookingfor != null && Lookingfor != ''){
            isOnwerStatusInclude = true;
            Lookingfor = Lookingfor.replace('&#124;','|');
                List<String> ListofLookingfors =  Lookingfor.split(',');
                whereClause += ' AND Looking_for__c IN ( '; 

                for(string s: ListofLookingfors ){
                    whereClause +=  '\'' + s + '\'' + ',';
                }
                whereClause= whereClause.removeEnd(',');
                whereClause += ' )';
                system.debug(whereClause + ' subq markets <><><>');
            //whereClause += ' AND Looking_for__c = \'' + Lookingfor + '\' ' ;
        }
        if(sorfFieldName == 'LastContacted'){
            sortStatment += ' ORDER BY Last_Contact_Date__c ' + sortType;
        }
        sortStatment += ' limit 9999 ';
        query = selectFields + selectTable + whereClause + sortStatment ;
        System.debug('lastquery?'+query);
        return Database.query(query);
        
    } 
    public static List<Owner_Attempt__c> getOwnerAttemptDetail(String AttemptedDate, String AttemptedDateTo){
        String selectFields = 'Select ID, Attempted_Date__c,Owner__c';
        String selectTable = ' From Owner_Attempt__c';
        String whereClause = ' where User__c = ' +'\'' + UserInfo.getUserId() + '\' ';
        String query = '';
        if(AttemptedDateTo != null && AttemptedDateTo !=''){
            Date d = Date.ValueOf(AttemptedDateTo);
        	d = d.addDays(1);
        	AttemptedDateTo = String.valueOf(d);
        }
        
        System.debug('AttemptedDateTo'+AttemptedDateTo);
        if(AttemptedDate!=null && AttemptedDate!='' && AttemptedDateTo!=null && AttemptedDateTo!=''){
            isOnwerAttemptInclude = true;
            whereClause += ' AND Attempt_Dat__c >= ' + String.valueOf(Date.ValueOf(AttemptedDate)).removeEnd(' 00:00:00');//.removeEnd(' 00:00:00');
            whereClause += ' AND Attempt_Dat__c <= ' + String.valueOf(Date.ValueOf(AttemptedDateTo)).removeEnd(' 00:00:00');//.removeEnd(' 00:00:00');
        }
        else if(AttemptedDate!=null && AttemptedDate!=''){
            isOnwerAttemptInclude = true;
            whereClause += ' AND Attempt_Dat__c >= ' + String.valueOf(Date.ValueOf(AttemptedDate)).removeEnd(' 00:00:00');//Date.valueOf(AttemptedDate);//.removeEnd(' 00:00:00');
        }
        else if(AttemptedDateTo!=null && AttemptedDateTo!=''){
            isOnwerAttemptInclude = true;
            whereClause += ' AND Attempt_Dat__c <= ' + String.valueOf(Date.ValueOf(AttemptedDateTo)).removeEnd(' 00:00:00');//.removeEnd(' 00:00:00');
        }
        query = selectFields + selectTable + whereClause;
        System.debug('Attemptedquery?'+query);
        return Database.query(query);
        
    } 
    public static List<Sale__c> getPropertySaleDetail(String DateAcquired, String DateAcquiredTo){
        String selectFields = 'Select ID, Sale_Date__c,Property__c';
        String selectTable = ' From Sale__c';
        String whereClause = ' where Property__c <> null';
        String query = '';
        if(DateAcquiredTo != null && DateAcquiredTo !=''){
            Date d = Date.ValueOf(DateAcquiredTo);
        	d = d.addDays(1);
        	DateAcquiredTo = String.valueOf(d);
        }
        if(DateAcquired!=null && DateAcquired!='' && DateAcquiredTo!=null && DateAcquiredTo!=''){
            whereClause += ' AND Sale_Date__c >= ' + String.valueOf(Date.ValueOf(DateAcquired)).removeEnd(' 00:00:00');//.removeEnd(' 00:00:00');
            whereClause += ' AND Sale_Date__c <= ' + String.valueOf(Date.ValueOf(DateAcquiredTo)).removeEnd(' 00:00:00');//.removeEnd(' 00:00:00');
        }
        else if(DateAcquired !=null && DateAcquired!=''){
            whereClause += ' AND Sale_Date__c >= ' + String.valueOf(Date.ValueOf(DateAcquired)).removeEnd(' 00:00:00');//Date.valueOf(AttemptedDate);//.removeEnd(' 00:00:00');
        }
        else if(DateAcquiredTo!=null && DateAcquiredTo!=''){
            whereClause += ' AND Sale_Date__c <= ' + String.valueOf(Date.ValueOf(DateAcquiredTo)).removeEnd(' 00:00:00');//.removeEnd(' 00:00:00');
        }
        query = selectFields + selectTable + whereClause;
        System.debug('Sale_Date__c?'+query);
        return Database.query(query);
    } 
    public static List<AggregateResult> getAllLogACallIds(){
        List<AggregateResult> llag = [Select Owner__c, MAX(CreatedDate)cDate from Log_A_Call__c Where OwnerId =: UserInfo.getUserId() AND Owner__c <> null Group By Owner__c Limit 9999];
        
        return llag;
    }
    public class Ownercsv{
        
        @AuraEnabled public String a00_PropertyID     {get;set;}
        @AuraEnabled public String a01_OwnerID     {get;set;}
        @AuraEnabled public string a02_Owner_Name {get;set;}
        @AuraEnabled public String a03_Property_Address    {get;set;}
        @AuraEnabled public String a04_Property_Address_Number    {get;set;}
        @AuraEnabled public String a05_Property_Street_Prefix    {get;set;}
        @AuraEnabled public String a06_Property_Street    {get;set;}
        @AuraEnabled public String a07_Property_City    {get;set;}
        @AuraEnabled public String a08_Property_State    {get;set;}
        @AuraEnabled public String a09_Property_Zip    {get;set;}                  
        @AuraEnabled public String a10_Owner_Street     {get;set;}
        @AuraEnabled public String a11_Owner_City     {get;set;}
        @AuraEnabled public String a12_Owner_State     {get;set;}
        @AuraEnabled public String a13_Owner_Zip     {get;set;}
        @AuraEnabled public String PropertyID   {get;set;}
        @AuraEnabled public String OwnerAddress     {get;set;}
        public ownercsv(){}
    }
    public class OwnerContainer{
        @AuraEnabled public List<Owner> OwnerList {get;set;}
        @AuraEnabled public List<Ownercsv> OwnerscsvList    {get;set;}
        @AuraEnabled public List<MapViewModel> OwnermapList    {get;set;}
        public OwnerContainer(){}
    }
    public static List<Property__c> Properties = new List<Property__c>();
    
    
    public class MerketItem{
        @AuraEnabled Public String value{get; set;}
        @AuraEnabled Public String label{get; set;}
    }
    public class MerketLists{
        @AuraEnabled public List<MerketItem> MarketsList {get;set;}
        @AuraEnabled public List<MerketItem> CitysList {get;set;}
        @AuraEnabled public List<MerketItem> NeighbourhoodsList {get;set;}
        @AuraEnabled public List<MerketItem> ZipList {get;set;}
    }
   
    @AuraEnabled(cacheable=true)
    public static MerketLists GetMerketsDetails(String mark, String City, String neigh, String ZipCode){
        String subq = ''; String query = '';
        
        try{
            if(City!=null && City!=''){ 
                
                List<String> ListofCities =  City.split(',');
                subq += ' AND City__c IN ( '; 

                for(string s: ListofCities){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' )';
                
                
            }
            if(ZipCode!=null && ZipCode!=''){    
                List<String> ListofZipCodes =  ZipCode.split(',');
                subq += ' AND Zip_Code__c IN ( '; 

                for(string s: ListofZipCodes){
                   subq +=  '' + s + '' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' )';
                system.debug(subq + ' subq zipcodes <><><>');
            }
            if(mark!=null && mark!=''){    
                List<String> ListofMark =  mark.split(',');
                subq += ' AND Market__c IN ( '; 

                for(string s: ListofMark ){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' )';
                
            }
            if(neigh!=null && neigh!=''){    
                
                List<String> ListofNeigh =  neigh.split(',');
                subq += ' AND Neighborhood__c IN ( '; 

                for(string s: ListofNeigh ){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' )';
                
            }
            query = 'Select id, City__c, Neighborhood__c, Market__c, Zip_Code__c From Market_Mapping__c ';
            query += ' Where ID !=null ' + subq;
            List<Market_Mapping__c> MarketMaps = Database.query(query);
            MerketLists markList = new MerketLists();
            markList.MarketsList = new List<MerketItem>();
            markList.CitysList = new List<MerketItem>();
            markList.NeighbourhoodsList = new List<MerketItem>();
            markList.ZipList = new List<MerketItem>();
            
            Set<String> MarketSet = new Set<String>();
            Set<String> CitySet = new Set<String>();
            Set<String> NeigSet = new Set<String>();
            Set<String> ZipSet = new Set<String>();
            
            
            MerketItem markItem = new MerketItem();
            
            for(Market_Mapping__c marksItem: MarketMaps ){
                MarketSet.add(marksItem.Market__c);
                CitySet.add(marksItem.City__c);
                NeigSet.add(marksItem.Neighborhood__c);
                ZipSet.add(String.ValueOF(marksItem.Zip_Code__c));
                
            }
            List<String> MarketList = new List<String>(MarketSet);
            List<String> CityList = new List<String>(CitySet);
            List<String> NeigList = new List<String>(NeigSet);
            List<String> ZipList = new List<String>(ZipSet);
            MarketList.sort();
            for(String val: MarketList){
                markItem = new MerketItem();
                markItem.value = val;
                markItem.label = val;
                
                markList.MarketsList.add(markItem);
                
            }        
            CityList.sort();
            for(String val: CityList){
                markItem = new MerketItem();
                markItem.value = val;
                markItem.label = val;
                
                markList.CitysList.add(markItem);
                
            }
            NeigList.sort();
            for(String val: NeigList){
                markItem = new MerketItem();
                markItem.value = val;
                markItem.label = val;
                
                markList.NeighbourhoodsList.add(markItem);
                
            }    
            ZipList.sort();
            for(String val: ZipList){
                markItem = new MerketItem();
                markItem.value = val;
                markItem.label = val;
                
                markList.ZipList.add(markItem);
                
            }  
            /*markList.MarketsList.sort();
            markList.CitysList.sort();  
            markList.NeighbourhoodsList.sort();
            markList.ZipList.sort();*/
            system.debug(' markList???? ' + markList );
            return markList ;
        }catch(Exception e){}
        return null;     
    }
    
    public static List<Property__c> DoPropertySearchOnly(WrapperPropInfo propInfo, Set<String> ownersId,Set<String> ownersAttemptId,Set<String> propsSalesId)
    {
        System.debug('DoPropertySearchOnly');
        try{
            String subq = ''; String query = '';
            
            if(propInfo.Keyword!=null && propInfo.Keyword!=''){
                subq += ' AND (Name LIKE ' + '\'%' + propInfo.Keyword + '%\'';
                //subq += ' OR  Reonomy_Street__c  Like ' + '\'%' + Keyword + '%\'';
                subq += ' OR  Title_Street__c     Like ' + '\'%' + propInfo.Keyword + '%\'';
                //subq += ' OR  Reonomy_State__c   Like ' + '\'%' + Keyword + '%\'';
                subq += ' OR  Title_State__c      Like ' + '\'%' + propInfo.Keyword + '%\'';
                subq += ' OR  FullAddressTitle__c Like ' + '\'%' + propInfo.Keyword + '%\'';
                
                subq += ' OR  Title_Owner__r.Name     Like ' + '\'%' + propInfo.Keyword + '%\'';
                
                subq += ' ) ';
            }   
            if(propInfo.City!=null && propInfo.City!=''){ 
                
                List<String> ListofCities =  propInfo.City.split(',');
                subq += ' AND Title_City__c IN ( '; 

                for(string s: ListofCities){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                system.debug(subq + ' subq  cityies <><><>');
                
            }
            if(propInfo.ZipCode!=null && propInfo.ZipCode!=''){    
                List<String> ListofZipCodes =  propInfo.ZipCode.split(',');
                subq += ' AND Title_Zip_Code__c  IN ( '; 

                for(string s: ListofZipCodes){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                system.debug(subq + ' subq zipcodes <><><>');
            }
            
            if(ownersAttemptId != null && ownersAttemptId.size() > 0 && isOnwerAttemptInclude){
                subq += ' AND Title_Owner__c ';
                subq += ' IN ( '; 
                
                for(string s: ownersAttemptId ){
                    subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                
            }
            if(propsSalesId != null && propsSalesId.size() > 0){
                subq += ' AND ID ';
                subq += ' IN ( '; 
                
                for(string s: propsSalesId ){
                    subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                
            }
            if(propInfo.Status!=null && propInfo.Status!='')
            {
                if(propInfo.Status == 'Unreachable w/ Provided Info'){
                    subq += ' AND Title_Owner__r.Status__c = ' + '\'' + propInfo.Status + '\'' ;
					

                }else{
                    if(ownersId.size() > 0){
                        subq += ' AND Title_Owner__c ';
                        if(propInfo.Status == 'Open'){
                            subq += ' Not ';
                        }
                        subq += ' IN ( '; 
                        System.debug('ownersId????'+ownersId);
                        if(ownersAttemptId.size() > 0){
                            System.debug('ownersAttemptId????'+ownersAttemptId);
                            for(string s: ownersId ){
                           	    for(string s1: ownersAttemptId ){
									//if(s == s1){
                                        subq +=  '\'' + s + '\'' + ',';
                                    //}
                                		
                                }
							}
                            
                            
                        } 
						else{
							for(string s: ownersId ){
                           	subq +=  '\'' + s + '\'' + ',';
                        	}
						}
                        
                        subq = subq.removeEnd(',');
                        subq += ' ) ';
                        if(propInfo.Status == 'Open'){
                            subq += ' AND Title_Owner__r.Status__c <> \'Unreachable w/ Provided Info\' ';
                        }
                    }
                    else{
                        //subq += ' AND Title_Owner__r.Status__c = ' + '\'' + propInfo.Status + '\' AND Title_Owner__r.Status__c <> \'Unreachable w/ Provided Info\'' ;
                        subq += ' AND Title_Owner__r.Status__c = ' + '\'' + propInfo.Status+ '\'' ;
                    }
                }
                
                
            }
            else{
                if(ownersId.size() > 0 && isOnwerStatusInclude){
                    subq += ' AND Title_Owner__c ';
                    subq += ' IN ( '; 

                    if(ownersAttemptId.size() > 0){
                            
                            for(string s: ownersId ){
                           	    for(string s1: ownersAttemptId ){
									if(s == s1){
                                        subq +=  '\'' + s + '\'' + ',';
                                    }
                                		
                                }
							}
                            
                            
                        } 
						else{
							for(string s: ownersId ){
                           	subq +=  '\'' + s + '\'' + ',';
                        	}
						}
                    subq = subq.removeEnd(',');
                    subq += ' ) ';
                    
                }
                
            }
            
            if(propInfo.NoOfUnits!=null && propInfo.NoOfUnits!=''){
                propInfo.NoOfUnits = propInfo.NoOfUnits.replace(',' , '');
                subq += ' AND Title_Number_of_Units__c >= ' + propInfo.NoOfUnits;
                //subq += ' Or Reonomy_Total_Units__c >= ' + NoOfUnits + ' ) ';
            }
            if(propInfo.NoOfUnitsTo!=null && propInfo.NoOfUnitsTo!=''){
                propInfo.NoOfUnitsTo = propInfo.NoOfUnitsTo.replace(',' , '');
                subq += ' AND  Title_Number_of_Units__c <= ' + propInfo.NoOfUnitsTo;
                //subq += ' Or Reonomy_Total_Units__c <= ' + NoOfUnitsTo + ' ) ';
            }
            if(propInfo.YearBuilt!=null && propInfo.YearBuilt!=''){
                propInfo.YearBuilt = propInfo.YearBuilt.replace(',' , '');
                subq += ' AND Formula_Title_Year_built__c>= ' + propInfo.YearBuilt;
                //subq += ' OR Formula_Reonomy_Year_Built__c>= ' + YearBuilt + ')';
            }
            if(propInfo.YearBuiltTo!=null && propInfo.YearBuiltTo!=''){
                propInfo.YearBuiltTo= propInfo.YearBuiltTo.replace(',' , '');
                subq += ' AND Formula_Title_Year_built__c<= ' + propInfo.YearBuiltTo;
                //subq += ' OR Formula_Reonomy_Year_Built__c<= ' + YearBuiltTo+ ')';
            }
            if(propInfo.Zoning!=null && propInfo.Zoning!=''){
            //\'pp2\''
                subq += ' AND Title_Zoning__c = ' + '\'' +propInfo.Zoning + '\'';
                //subq += ' OR Reonomy_Zoning__c = ' + '\'' +Zoning + '\''+ ' )';
            }
            if(propInfo.BuildingRSF!=null && propInfo.BuildingRSF!=''){
                propInfo.BuildingRSF = propInfo.BuildingRSF.replace(',' , '');
                subq += ' AND Reonomy_Sf_of_Building_Area__c >= ' + propInfo.BuildingRSF;
            }
            if(propInfo.BuildingRSFTo!=null && propInfo.BuildingRSFTo!=''){
                propInfo.BuildingRSFTo = propInfo.BuildingRSFTo.replace(',' , '');
                subq += ' AND Reonomy_Sf_of_Building_Area__c <= ' + propInfo.BuildingRSFTo;
            }
            if(propInfo.NoOfPropertyOwned!=null && propInfo.NoOfPropertyOwned!=''){
                propInfo.NoOfPropertyOwned = propInfo.NoOfPropertyOwned.replace(',' , '');
                subq += ' AND Title_Owner__r.Title_of_Properties_Owned__c >= ' + propInfo.NoOfPropertyOwned;
            }
            if(propInfo.NoOfPropertyOwnedTo !=null && propInfo.NoOfPropertyOwnedTo !=''){
                propInfo.NoOfPropertyOwnedTo= propInfo.NoOfPropertyOwnedTo.replace(',' , '');
                subq += ' AND Title_Owner__r.Title_of_Properties_Owned__c <= ' + propInfo.NoOfPropertyOwnedTo;
            }
            
            if(propInfo.phone == true){
                subq += ' AND ((Title_Owner__r.Phone <> null) OR (Title_Owner__r.Title_Phone2__c <> null) OR (Title_Owner__r.Title_Phone3__c <> null) OR (Title_Owner__r.Title_Phone4__c <> null))';
            }
            
            if(propInfo.spanish == 'Spanish'){subq += ' AND (Title_Owner__r.Languages__c = \'Spanish\')';
            }
            else if(propInfo.spanish == 'English'){
                subq += ' AND (Title_Owner__r.Languages__c = \'English\')';
            }
            else if(propInfo.spanish == 'All'){
                subq += ' AND ((Title_Owner__r.Languages__c = \'English\') OR (Title_Owner__r.Languages__c = \'Spanish\'))';
            }
            
            if(propInfo.beach == true){
                subq += ' AND (Adjacent_to_Beach__c = \'Yes\')';
            }
            if(propInfo.gbdCheck == 'No'){
                subq += ' AND (Title_Owner__r.GBD_Status__c = \'N/A\')';
            }
            else if(propInfo.gbdCheck == 'Yes'){
                subq += ' AND (Title_Owner__r.GBD_Status__c = \'Completed\')';
            }
            if(propInfo.likelyCheck == false){
                subq += ' AND ((Likely_To_Sell__c = \'High\') OR (Likely_To_Sell__c = \'Medium\') OR (Likely_To_Sell__c = \'Low\') OR (Likely_To_Sell__c = null))';
            }
            else if(propInfo.likelyCheck == true){
                subq += ' AND ((Likely_To_Sell__c = \'High\') OR (Likely_To_Sell__c = \'Medium\') OR (Likely_To_Sell__c = \'Low\'))';
            }
            if(propInfo.Market!=null && propInfo.Market!=''){
                propInfo.Market = propInfo.Market.replace('&#124;','|');
                List<String> ListofMarkets =  propInfo.Market.split(',');
                subq += ' AND Market__c IN ( '; 

                for(string s: ListofMarkets ){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' )';
                system.debug(subq + ' subq markets <><><>');
            }
            if(propInfo.Neighborhood!=null && propInfo.Neighborhood!=''){
                propInfo.Neighborhood = propInfo.Neighborhood.replace('&#124;','|');
                List<String> ListofNeighborhood =  propInfo.Neighborhood.split(',');
                
                subq += ' AND Neighborhood__c IN ( ';
                for(string s: ListofNeighborhood){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' )';
                system.debug(subq + ' subq Neighborhood <><><>');
                
            }
            Integer pNo = 0;
            if(propInfo.pageNo != null && propInfo.pageNo != ''){
                pNo = Integer.valueof(propInfo.pageNo.trim());
                pNo = pNo * 100;
            }
            if(propInfo.sorfFieldName != null && propInfo.sorfFieldName != '' && propInfo.sorfFieldName != 'LastContacted'){
                if( propInfo.sorfFieldName == 'PropertyNameURL'){
                    propInfo.sorfFieldName = 'Name';
                }else if( propInfo.sorfFieldName == 'PrimaryOwnerURL'){
                    propInfo.sorfFieldName = 'Title_Owner__r.Name';
                }else if( propInfo.sorfFieldName == 'NoOfUnits'){
                    propInfo.sorfFieldName = 'Title_Number_of_Units__c';
                }else if( propInfo.sorfFieldName == 'NoPropinOwned'){
                    propInfo.sorfFieldName = 'Title_Owner__r.Title_of_Properties_Owned__c';
                }
                subq += ' ORDER BY ' + propInfo.sorfFieldName + ' ' + propInfo.sortType + ' ';
            }
            if(propInfo.csv){
                subq += ' limit 4000 ';
            }
            else{
               subq += ' limit 100 Offset ' + String.valueof(pNo); 
            }
            
            query = 'Select id,Likely_To_Sell__c,Title_Geolocation__Longitude__s,Title_Geolocation__Latitude__s,Reonomy_GeoLocation__Latitude__s,Reonomy_GeoLocation__Longitude__s,Title_Address_Number__c,Title_Street_Prefix__c,Title_Street__c,Title_City__c,Title_State__c,Title_Zip_Code__c,Title_Use_Code_Description__c,Reonomy_Total_Units__c, Title_Owner__r.BillingAddress,Title_Owner__r.BillingCity,Title_Owner__r.BillingStreet,Title_Owner__r.BillingState,Title_Owner__r.BillingPostalCode,Title_Owner__r.BillingCountry, Title_Owner__r.Title_Phone4__c,Title_Owner__r.Display_Phone__c, Title_Owner__r.Primary_Phone__c, Title_Owner__r.Title_Phone3__c, Title_Owner__r.Title_Phone2__c, Title_Owner__r.Status__c,Title_Owner__r.GBD_Status__c,Title_Owner__r.IsPrimary__c, Status__c, FullAddressTitle__c, Name, Title_Owner__r.Last_Contact_Date__c, Title_Owner__c, Title_Owner__r.Title_of_Properties_Owned__c,Title_Owner__r.Phone,Title_Owner__r.Title_of_Units_Owned__c,Title_Owner__r.Name,Title_Owner__r.Attempt_Date__c,Reonomy_Sf_of_Building_Area__c,Reonomy_Year_Built__c, Formula_Reonomy_Year_Built__c,Title_Year_built__c, Formula_Title_Year_built__c,Reonomy_Zoning__c,Title_Zoning__c, Title_Number_of_Units__c from Property__c ';
            query += ' Where Title_Owner__c!=null ' + subq;
            system.debug(query  + '??? query ???');
            List<Property__c> Properties = Database.query(query);
            //Map<String, Property__c> uOwnerMap = new Map<String, Property__c>();
            Property__c tempPro = new Property__c();
            system.debug(Properties  + '??? Properties ???');
            system.debug(Properties.size()  + '??? Properties length???');
            // if(Properties.size() > 0){
            //     for(Property__c p: Properties){
            //         uOwnerMap.put( String.ValueOf(p.Title_Owner__r) , p);
            //     }
            //     Properties = new List<Property__c>();
            //     for(String us : uOwnerMap.keySet() ){
            //         Properties.add( uOwnerMap.get(us) );
            //     }
            // }
            system.debug(Properties.size()  + ' Properties ??? by ahad');
            system.debug(Properties + ' Properties ??? by ahad');
            
            return Properties;
        }catch(Exception e){
            system.debug(e.getMessage());
        }
        return null;
    }
    public static Integer DoPropertySearchOnlyCount(WrapperPropInfo propInfo, Set<String> ownersId,Set<String> ownersAttemptId,Set<String> propsSalesId)
    {
        try{
            system.debug('DoPropertySearchOnlyCount ??????');
            String subq = ''; String query = '';
            
            if(propInfo.Keyword!=null && propInfo.Keyword!=''){
                subq += ' AND (Name LIKE ' + '\'%' + propInfo.Keyword + '%\'';
                //subq += ' OR  Reonomy_Street__c  Like ' + '\'%' + Keyword + '%\'';
                subq += ' OR  Title_Street__c     Like ' + '\'%' + propInfo.Keyword + '%\'';
                //subq += ' OR  Reonomy_State__c   Like ' + '\'%' + Keyword + '%\'';
                subq += ' OR  Title_State__c      Like ' + '\'%' + propInfo.Keyword + '%\'';
                subq += ' OR  FullAddressTitle__c Like ' + '\'%' + propInfo.Keyword + '%\'';
                
                subq += ' OR  Title_Owner__r.Name     Like ' + '\'%' + propInfo.Keyword + '%\'';
                
                subq += ' ) ';
            }   
            if(propInfo.City!=null && propInfo.City!=''){ 
                
                List<String> ListofCities =  propInfo.City.split(',');
                subq += ' AND Title_City__c IN ( '; 

                for(string s: ListofCities){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                system.debug(subq + ' subq  cityies <><><>');
                
            }
            if(propInfo.ZipCode!=null && propInfo.ZipCode!=''){    
                List<String> ListofZipCodes =  propInfo.ZipCode.split(',');
                subq += ' AND Title_Zip_Code__c  IN ( '; 

                for(string s: ListofZipCodes){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                system.debug(subq + ' subq zipcodes <><><>');
            }
            /*if(AttemptedDate!=null && AttemptedDate!=''){
                subq += ' AND Title_Owner__r.Attempt_Date_String__c <= ' + String.valueOf(Date.ValueOf(AttemptedDate));
                system.debug(subq + ' subq zipcodes <><>');
            }*/
            
 
            /*if(AttemptedDate!=null && AttemptedDate!='' && AttemptedDateTo!=null && AttemptedDateTo!=''){
                subq += ' AND Title_Owner__r.Attempt_Date_String__c >= ' + String.valueOf(Date.ValueOf(AttemptedDate)).removeEnd(' 00:00:00');
                subq += ' AND Title_Owner__r.Attempt_Date_String__c <= ' + String.valueOf(Date.ValueOf(AttemptedDateTo)).removeEnd(' 00:00:00');
            }
            else if(AttemptedDate!=null && AttemptedDate!=''){
                subq += ' AND Title_Owner__r.Attempt_Date_String__c >= ' + String.valueOf(Date.ValueOf(AttemptedDate)).removeEnd(' 00:00:00');
            }
            else if(AttemptedDateTo!=null && AttemptedDateTo!=''){
                subq += ' AND Title_Owner__r.Attempt_Date_String__c <= ' + String.valueOf(Date.ValueOf(AttemptedDateTo)).removeEnd(' 00:00:00');
            }*/
            
            if(ownersAttemptId != null && ownersAttemptId.size() > 0 && isOnwerAttemptInclude){
                subq += ' AND Title_Owner__c ';
                subq += ' IN ( '; 
                
                for(string s: ownersAttemptId ){
                    subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                
            }
            if(propsSalesId != null && propsSalesId.size() > 0){
                subq += ' AND ID ';
                subq += ' IN ( '; 
                
                for(string s: propsSalesId ){
                    subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                
            }
            
            if(propInfo.Status!=null && propInfo.Status!='')
            {
                if(propInfo.Status == 'Unreachable w/ Provided Info'){
                    subq += ' AND Title_Owner__r.Status__c = ' + '\'' + propInfo.Status + '\'' ;
					

                }else{
                    if(ownersId.size() > 0){
                        subq += ' AND Title_Owner__c ';
                        if(propInfo.Status == 'Open'){
                            subq += ' Not ';
                        }
                        subq += ' IN ( '; 
                        System.debug('ownersId????'+ownersId);
                        if(ownersAttemptId.size() > 0){
                            System.debug('ownersAttemptId????'+ownersAttemptId);
                            for(string s: ownersId ){
                           	    for(string s1: ownersAttemptId ){
									//if(s == s1){
                                        subq +=  '\'' + s + '\'' + ',';
                                    //}
                                		
                                }
							}
                            
                            
                        } 
						else{
							for(string s: ownersId ){
                           	subq +=  '\'' + s + '\'' + ',';
                        	}
						}
                        
                        subq = subq.removeEnd(',');
                        subq += ' ) ';
                        if(propInfo.Status == 'Open'){
                            subq += ' AND Title_Owner__r.Status__c <> \'Unreachable w/ Provided Info\' ';
                        }
                    }
                    else{
                        //subq += ' AND Title_Owner__r.Status__c = ' + '\'' + propInfo.Status + '\' AND Title_Owner__r.Status__c <> \'Unreachable w/ Provided Info\'' ;
                        subq += ' AND Title_Owner__r.Status__c = ' + '\'' + propInfo.Status + '\'';
                    }
                }
                
                
            }
            else{
                if(ownersId.size() > 0 && isOnwerStatusInclude){subq += ' AND Title_Owner__c ';subq += ' IN ( '; if(ownersAttemptId.size() > 0){for(string s: ownersId ){for(string s1: ownersAttemptId ){if(s == s1){subq +=  '\'' + s + '\'' + ',';
                                    }
                                		
                                }
							}
                            
                            
                        } 
						else{for(string s: ownersId ){subq +=  '\'' + s + '\'' + ',';
                        	}
						}subq = subq.removeEnd(',');subq += ' ) ';
                    
                }
                
            }
            /*if(Status!=null && Status!='')
            {
                if(Status == 'Unreachable w/ Provided Info'){
                    subq += ' AND Title_Owner__r.Status__c = ' + '\'' + Status + '\'' ;

                }else{
                    if(ownersId.size() > 0){
                        subq += ' AND Title_Owner__c ';
                        if(Status == 'Open'){
                            subq += ' Not ';
                        }
                        subq += ' IN ( '; 
    
                        for(string s: ownersId ){
                           subq +=  '\'' + s + '\'' + ',';
                        }
                        subq = subq.removeEnd(',');
                        subq += ' ) ';
                        if(Status == 'Open'){
                            subq += ' AND Title_Owner__r.Status__c <> \'Unreachable w/ Provided Info\' ';
                        }
                    }
                    else{
                        subq += ' AND Title_Owner__r.Status__c = ' + '\'' + Status + '\' AND Title_Owner__r.Status__c <> \'Unreachable w/ Provided Info\'' ;
                    }
                }
                
                
            }
            else{
                if(ownersId.size() > 0 && isOnwerStatusInclude){
                    subq += ' AND Title_Owner__c ';
                    subq += ' IN ( '; 

                    for(string s: ownersId ){
                       subq +=  '\'' + s + '\'' + ',';
                    }
                    subq = subq.removeEnd(',');
                    subq += ' ) ';
                    
                }
                
            }*/
            
            if(propInfo.NoOfUnits!=null && propInfo.NoOfUnits!=''){propInfo.NoOfUnits = propInfo.NoOfUnits.replace(',' , '');subq += ' AND Title_Number_of_Units__c >= ' + propInfo.NoOfUnits;
                //subq += ' Or Reonomy_Total_Units__c >= ' + NoOfUnits + ' ) ';
            }
            if(propInfo.NoOfUnitsTo!=null && propInfo.NoOfUnitsTo!=''){propInfo.NoOfUnitsTo = propInfo.NoOfUnitsTo.replace(',' , '');subq += ' AND  Title_Number_of_Units__c <= ' + propInfo.NoOfUnitsTo;
                //subq += ' Or Reonomy_Total_Units__c <= ' + NoOfUnitsTo + ' ) ';
            }
            if(propInfo.YearBuilt!=null && propInfo.YearBuilt!=''){propInfo.YearBuilt = propInfo.YearBuilt.replace(',' , '');subq += ' AND Formula_Title_Year_built__c>= ' + propInfo.YearBuilt;
                //subq += ' OR Formula_Reonomy_Year_Built__c>= ' + YearBuilt + ')';
            }
            if(propInfo.YearBuiltTo!=null && propInfo.YearBuiltTo!=''){propInfo.YearBuiltTo= propInfo.YearBuiltTo.replace(',' , '');subq += ' AND Formula_Title_Year_built__c<= ' + propInfo.YearBuiltTo;
                //subq += ' OR Formula_Reonomy_Year_Built__c<= ' + YearBuiltTo+ ')';
            }
            if(propInfo.Zoning!=null && propInfo.Zoning!=''){
            //\'pp2\''
                subq += ' AND Title_Zoning__c = ' + '\'' +propInfo.Zoning + '\'';
                //subq += ' OR Reonomy_Zoning__c = ' + '\'' +Zoning + '\''+ ' )';
            }
            if(propInfo.BuildingRSF!=null && propInfo.BuildingRSF!=''){propInfo.BuildingRSF = propInfo.BuildingRSF.replace(',' , '');subq += ' AND Reonomy_Sf_of_Building_Area__c >= ' + propInfo.BuildingRSF;
            }
            if(propInfo.BuildingRSFTo!=null && propInfo.BuildingRSFTo!=''){propInfo.BuildingRSFTo = propInfo.BuildingRSFTo.replace(',' , '');subq += ' AND Reonomy_Sf_of_Building_Area__c <= ' + propInfo.BuildingRSFTo;
            }
            if(propInfo.NoOfPropertyOwned!=null && propInfo.NoOfPropertyOwned!=''){propInfo.NoOfPropertyOwned = propInfo.NoOfPropertyOwned.replace(',' , '');subq += ' AND Title_Owner__r.Title_of_Properties_Owned__c >= ' + propInfo.NoOfPropertyOwned;
            }
            if(propInfo.NoOfPropertyOwnedTo !=null && propInfo.NoOfPropertyOwnedTo !=''){propInfo.NoOfPropertyOwnedTo= propInfo.NoOfPropertyOwnedTo.replace(',' , '');subq += ' AND Title_Owner__r.Title_of_Properties_Owned__c <= ' + propInfo.NoOfPropertyOwnedTo;
            }
            
            if(propInfo.phone == true){subq += ' AND ((Title_Owner__r.Phone <> null) OR (Title_Owner__r.Title_Phone2__c <> null) OR (Title_Owner__r.Title_Phone3__c <> null) OR (Title_Owner__r.Title_Phone4__c <> null))';
            }
            if(propInfo.spanish == 'Spanish'){subq += ' AND (Title_Owner__r.Languages__c = \'Spanish\')';
            }
            else if(propInfo.spanish == 'English'){
                subq += ' AND (Title_Owner__r.Languages__c = \'English\')';
            }
            else if(propInfo.spanish == 'All'){
                subq += ' AND ((Title_Owner__r.Languages__c = \'English\') OR (Title_Owner__r.Languages__c = \'Spanish\'))';
            }
            if(propInfo.beach == true){subq += ' AND (Adjacent_to_Beach__c = \'Yes\')';
            }
            if(propInfo.gbdCheck == 'No'){
                subq += ' AND (Title_Owner__r.GBD_Status__c = \'N/A\')';
            }
            else if(propInfo.gbdCheck == 'Yes'){
                subq += ' AND (Title_Owner__r.GBD_Status__c = \'Completed\')';
            }
            System.debug('propInfo.likelyCheck'+propInfo.likelyCheck);
            if(propInfo.likelyCheck == false){
                subq += ' AND ((Likely_To_Sell__c = \'High\') OR (Likely_To_Sell__c = \'Medium\') OR (Likely_To_Sell__c = \'Low\') OR (Likely_To_Sell__c = null))';
            }
            else if(propInfo.likelyCheck == true){
                subq += ' AND ((Likely_To_Sell__c = \'High\') OR (Likely_To_Sell__c = \'Medium\') OR (Likely_To_Sell__c = \'Low\'))';
            }
            if(propInfo.Market!=null && propInfo.Market!=''){propInfo.Market = propInfo.Market.replace('&#124;','|');List<String> ListofMarkets =  propInfo.Market.split(',');subq += ' AND Market__c IN ( ';for(string s: ListofMarkets ){subq +=  '\'' + s + '\'' + ',';}subq = subq.removeEnd(',');subq += ' )';
                system.debug(subq + ' subq markets <><><>');
            }
            if(propInfo.Neighborhood!=null && propInfo.Neighborhood!=''){propInfo.Neighborhood = propInfo.Neighborhood.replace('&#124;','|');List<String> ListofNeighborhood =  propInfo.Neighborhood.split(',');subq += ' AND Neighborhood__c IN ( ';for(string s: ListofNeighborhood){subq +=  '\'' + s + '\'' + ',';}subq = subq.removeEnd(',');subq += ' )';
                system.debug(subq + ' subq Neighborhood <><><>');
                
            }
            Integer pNo = 0;
            if(propInfo.pageNo != null && propInfo.pageNo != ''){pNo = Integer.valueof(propInfo.pageNo.trim());pNo = pNo * 100;
            }
            if(propInfo.sorfFieldName != null && propInfo.sorfFieldName != '' && propInfo.sorfFieldName != 'LastContacted'){if( propInfo.sorfFieldName == 'PropertyNameURL'){propInfo.sorfFieldName = 'Name'; }else if( propInfo.sorfFieldName == 'PrimaryOwnerURL'){propInfo.sorfFieldName = 'Title_Owner__r.Name';}else if( propInfo.sorfFieldName == 'NoOfUnits'){propInfo.sorfFieldName = 'Title_Number_of_Units__c';}else if( propInfo.sorfFieldName == 'NoPropinOwned'){propInfo.sorfFieldName = 'Title_Owner__r.Title_of_Properties_Owned__c';}subq += ' ORDER BY ' + propInfo.sorfFieldName + ' ' + propInfo.sortType + ' ';
            }
            
            query = 'Select Count(Id)oCount from Property__c ';
            query += ' Where Title_Owner__c!=null ' + subq ;
            system.debug(query  + '???????????????? query ???');
            AggregateResult[] groupedResults = Database.query(query);
            integer avgAmount = Integer.valueOf(groupedResults[0].get('oCount'));
            system.debug(avgAmount + ' avgAmount ???');
            return avgAmount;
        }catch(Exception e){
            system.debug(e.getMessage());
        }
        return 0;
    }
    @AuraEnabled(cacheable=true)
    public static List<Save_Searches__c> SaveSearchByOwnerId()
    {
        String SobjectApiName = 'Save_Searches__c';
        Map<String, Schema.SObjectType> schemaMap = Schema.getGlobalDescribe();
        Map<String, Schema.SObjectField> fieldMap = schemaMap.get(SobjectApiName).getDescribe().fields.getMap();
        String commaSepratedFields = '';
        for(String fieldName : fieldMap.keyset()){
        if(commaSepratedFields == null || commaSepratedFields == ''){
        commaSepratedFields = fieldName;
        }else{
        commaSepratedFields = commaSepratedFields + ', ' + fieldName;
        }
        }
        
        CurrentUserID  = UserInfo.getUserId();
        String soqlQuery = ' SELECT ' + commaSepratedFields + ' FROM ' + SobjectApiName + ' Where OwnerId =: CurrentUserID order by CreatedDate Desc Limit 100';
        System.debug('soqlQuery'+soqlQuery);
        System.debug('CurrentUserID'+CurrentUserID);
        SearchList = Database.query(soqlQuery);
        System.debug('SearchList'+SearchList);
        return SearchList;
    }
    
    @AuraEnabled(continuation = true)
    public static List<Account> GetOwnersByPropertyID(ID pid){
        List<Account> listAcc = new List<Account>();
        List<Property_Owner__c> listProOwners = new List<Property_Owner__c>(); 
        Set<ID> ownerIDS = new Set<ID>();
        listProOwners = [Select Property__c, Owners__c From Property_Owner__c Where Property__c =: pid And Owners__c <> null Limit 9999];
        if(listProOwners.size() > 0){
            for(Property_Owner__c proOwner: listProOwners){
                ownerIDS.add(proOwner.Owners__c);
            }
            if(ownerIDS.size() > 0){
                listAcc =  [Select Id,Last_Contact_Date__c,LastModifiedUser__r.Name,LastModifiedUser__r.SmallPhotoUrl,Dominance__c,
                Conscientious__c,Influence__c,Steadiness__c,Last_Contact_String__c,LastModifiedUser__r.Id,
                Name,Title_of_Properties_Owned__c,Title_of_Units_Owned__c, RecordType.Name,
                BillingAddress,BillingCity,BillingStreet,BillingState,BillingPostalCode,BillingCountry,
                Phone_1_Status__c, Phone_10_Status__c, Phone_2_Status__c, Phone_3_Status__c,
                Phone_4_Status__c, Phone_5_Status__c, Phone_6_Status__c, Phone_7_Status__c,
                Phone_8_Status__c, Phone_9_Status__c,Phone10__c, Title_Phone2__c, Phone,
                Title_Phone3__c, Title_Phone4__c, Phone5__c, Phone6__c, Phone7__c, Phone8__c,
                Phone9__c, Primary_Phone__c,languages__c,Spanish_Speaker_Founder__r.Name,Spanish_Speaker_Founder__r.SmallPhotoUrl,Spanish_Speaker_Founder__r.Id
                  From Account Where ID In :ownerIDS];
                 return listAcc;                
            }
        }
        return null;
    }
    @AuraEnabled(continuation = true)
    public static Sale__c GetSalesByPropertyID(ID pid){
        Sale__c SaleMap = PropertySalesController.FindMaxSaleRecord(pid);
        System.debug('SalesMap'+SaleMap);
        return SaleMap;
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
    @AuraEnabled(continuation = true)
    public static Property__c GetPropertyName(ID pid){
        Property__c pro = new Property__c();
        pro= [Select id, Name From Property__c Where id =: pid Limit 1];
     System.debug('pro'+pro);
        return pro;
    }
   
    @AuraEnabled(continuation = true)
    public static User GetUser(ID uid){
        User us = new User();
        us= [Select id, FirstName,LastName,MobilePhone,Phone,MM_Email__c,Email,LICENSE__c,BIG_Title__c,Signature_img__c,Signature__c From User Where id =: uid Limit 1];
        System.debug('us'+us); 
        return us;
    }
    @AuraEnabled(continuation = true)
    public static List<Save_Searches__c> SaveSearch(/*ID user,*/String Keyword, String City, String ZipCode, String NoOfUnits, String NoOfUnitsTo, String YearBuilt,String YearBuiltTo, String Zoning, String BuildingRSF,String BuildingRSFTo, String Status, String AttemptedDate, String AttemptedDateTo,String DateAcquired,String DateAcquiredTo, String LastContactDate,String LastContactDateTo, String NoOfPropertyOwned, String NoOfPropertyOwnedTo, /*String NoOfPropertyInResult, String OutofAreaOwned,*/ String NoOfMonthsOwned, String Market, String Neighborhood,String name,String PotentialMotivation ,String Lookingfor,String BuyerLocation,String phone,String spanish,String beach)
    { 
        System.debug('aaaaa');
      Save_Searches__c save = new Save_Searches__c();
        if(name != null && name != '')
        {
            save.Name = name;
        }
        if(Keyword != null && Keyword != '')
        {
            save.Keyword__c = Keyword;
        }
        if(City != null && City != '')
        {
            save.City__c = City;
        }
        if(ZipCode != null && ZipCode != '')
        {
            save.Zip__c = ZipCode;
        }
        if(ZipCode != null && ZipCode != '')
        {
            save.Zip__c = ZipCode;
        }
        if(NoOfUnits != null && NoOfUnits != '')
        {
            save.Of_Unit_From__c = NoOfUnits;
        }  
        if(NoOfUnitsTo != null && NoOfUnitsTo != '')
        {
            save.Of_Unity_To__c = NoOfUnitsTo;
        }
        if(YearBuilt != null && YearBuilt != '')
        {
            save.Year_Built_From__c = YearBuilt;
        }
        if(YearBuiltTo != null && YearBuiltTo != '')
        {
            save.Year_Built_To__c = YearBuiltTo;
        }
        if(Zoning != null && Zoning != '')
        {
            save.Zoning__c = Zoning;
        }
        if(BuildingRSF != null && BuildingRSF != '')
        {
            save.Building_RSF_From__c = BuildingRSF;
        }
        if(BuildingRSFTo != null && BuildingRSFTo != '')
        {
            save.Building_RSF_To__c = BuildingRSFTo;
        }
        if(Status != null && Status != '')
        {
            save.Status__c = Status;
        }
        if(LastContactDate != null && LastContactDate != '')
        {
            save.Last_Contact_Date_From__c = LastContactDate;
        } 
        if(LastContactDateTo != null && LastContactDateTo != '')
        {
            save.Last_Contacted_Date_To__c = LastContactDateTo;
        }
        if(AttemptedDate != null && AttemptedDate != '')
        {
            save.Attempted_Date_From__c = AttemptedDate;
        } 
        if(AttemptedDateTo != null && AttemptedDateTo != '')
        {
            save.Attempted_Date_To__c = AttemptedDateTo;
        }
        
        if(DateAcquired != null && DateAcquired != '')
        {
            save.Date_Acquired_From__c = DateAcquired;
        } 
        if(DateAcquiredTo != null && DateAcquiredTo != '')
        {
            save.Date_Acquired_To__c = DateAcquiredTo;
        }
        if(NoOfPropertyOwned != null && NoOfPropertyOwned != '')
        {
            save.Of_Property_Owned_From__c = NoOfPropertyOwned;
        }
        if(NoOfPropertyOwnedTo != null && NoOfPropertyOwnedTo != '')
        {
            save.Of_Property_Owned_To__c = NoOfPropertyOwnedTo;
        }
        if(Market != null && Market != '')
        {
            save.Market__c = Market;
        }
        if(Neighborhood != null && Neighborhood != '')
        {
            save.Neighborhood__c = Neighborhood;
        }
         
        if(PotentialMotivation != null && PotentialMotivation != '')
        {
            save.PotentialMotivation__c = PotentialMotivation;
        }
        if(Lookingfor != null && Lookingfor != '')
        {
            save.Lookingfor__c = Lookingfor;
        }
        if(BuyerLocation != null && BuyerLocation != '')
        {
            save.BuyerLocation__c = BuyerLocation;
        }
        if(phone != null && phone != '')
        {
            save.phone__c = phone;
        }
        if(spanish != null && spanish != '')
        {
            save.spanish__c = spanish;
        }
        if(beach != null && beach != '')
        {
            save.beach__c = beach;
        }
        insert save;
        return SaveSearchByOwnerId();
        
     } 
    @AuraEnabled(cacheable=true)
    public static List<String> GetMarket()
    {
        List<Market_Mapping__c> market = [Select Market__c From Market_Mapping__c];
        Set<String> myset = new Set<String>();
        List<String> result = new List<String>();
        for(Market_Mapping__c mark : market){
        myset.add(mark.Market__c); 
        
        }
        result.addAll(myset);
        return result;
    }
    @AuraEnabled(cacheable=true)
    public static List<String> GetNeighborhoodByMarket(String Market1)
    {
        String subq = '';
        Set<String> myset = new Set<String>();
        List<String> result = new List<String>();
        if(Market1!=null && Market1!='')
        {
            List<String> ListofNeighborhood =  Market1.split(',');
            subq += '(';
            for(string s: ListofNeighborhood)
            {
                subq +=  '\'' + s + '\'' + ',';
            }
            subq = subq.removeEnd(',');
            subq += ' )';
            String query = 'Select Neighborhood__c From Market_Mapping__c where Market__c IN ' + subq;
                
            List<Market_Mapping__c> neighborhood = Database.query(query);
            for(Market_Mapping__c mark : neighborhood)
            {
                myset.add(mark.Neighborhood__c); 
            }
        }
        else
        {
            List<Market_Mapping__c> neighborhood = [Select Neighborhood__c From Market_Mapping__c];
            for(Market_Mapping__c mark : neighborhood){
                myset.add(mark.Neighborhood__c); 
            }
        }
        result.addAll(myset); 
        return result;
    }
    @AuraEnabled(cacheable=true)
    public static List<EmailTemplate > GetEmailTemplates(){
        return [Select id, name, Body, HtmlValue, Subject from EmailTemplate where name IN('Simple Introduction Letter','HOT Potential Seller','Potential Buyer','Potential Seller - Market Analysis','Potential Seller - ROE Analysis')];
    }
     @AuraEnabled(cacheable=true)
    public static List<String> GetCityByNeighborhood(String Neighborhood1)
    {
       String subq = '';
        Set<String> myset = new Set<String>();
        List<String> result = new List<String>();
        if(Neighborhood1!=null && Neighborhood1!='')
        {
            List<String> ListofCity =  Neighborhood1.split(',');
            subq += '(';
            for(string s: ListofCity)
            {
                subq +=  '\'' + s + '\'' + ',';
            }
            subq = subq.removeEnd(',');
            subq += ' )';
            String query = 'Select City__c From Market_Mapping__c where Neighborhood__c IN ' + subq;
                
            List<Market_Mapping__c> city = Database.query(query);
            for(Market_Mapping__c mark : city)
            {
                myset.add(mark.City__c); 
            }
        }
        else
        {
            List<Market_Mapping__c> city = [Select City__c From Market_Mapping__c];
            for(Market_Mapping__c mark : city){
                myset.add(mark.City__c); 
            }
        }
        result.addAll(myset); 
        return result;
    }
     @AuraEnabled(cacheable=true)
    public static List<String> GetZipByCity(String City1)
    {
        String subq = '';
        Set<String> myset = new Set<String>();
        List<String> result = new List<String>();
                if(City1!=null && City1!=''){
                    List<String> ListofZip =  City1.split(',');
                
                    subq += '(';
                    for(string s: ListofZip){
                    subq +=  '\'' + s + '\'' + ',';
                    }
                    subq = subq.removeEnd(',');
                    subq += ' )';
                    String query = 'Select Zip_Code__c,Market__c,Neighborhood__c From Market_Mapping__c where City__c IN ' + subq;
                    List<Market_Mapping__c> zip = Database.query(query);
                    for(Market_Mapping__c mark : zip){
                        String zipcode = String.valueof(mark.Zip_Code__c); 
                        myset.add(zipcode);//mark.Zip_Code__c);
                        myset.add(mark.Market__c);
                        myset.add(mark.Neighborhood__c);
                    }    
                }
                else
                {
                    List<Market_Mapping__c> market = [Select Zip_Code__c From Market_Mapping__c];
                    for(Market_Mapping__c mark : market){
                    String zipcode = String.valueof(mark.Zip_Code__c); 
                        myset.add(zipcode);//mark.Zip_Code__c); 
        
                    }            
                }
        
        
        
        result.addAll(myset);
        return result;
    }
    @AuraEnabled(continuation = true)
    public static list<Save_Searches__c> DeleteSave(Id sid){
        Save_Searches__c sa = new Save_Searches__c();
        sa = [Select id from Save_Searches__c where id =: sid];
        delete sa;
        return SaveSearchByOwnerId();
    }
    @AuraEnabled(continuation = true)
    public static String SetPrimaryOwnersByPropertyID(String proID, String ownerId){
        String res = '';
        try{
            Property__c p = [Select Id, Title_Owner__c From Property__c where ID =:proID];
            p.Title_Owner__c = ownerID;
            update p;
            res = 'The Owner has been updated';
        }catch(Exception ex){
            res = 'Something went wrong';
        }
        return res;
    }
    
    @AuraEnabled(continuation = true)
    public static list<Save_Searches__c> UpdateSave(){
        return SaveSearchByOwnerId();
    }
    
    public class LogACallItem{
        @AuraEnabled public String Id {get;set;}
        @AuraEnabled public String OutcometURL {get;set;}
        @AuraEnabled public String Outcomet{get;set;}
        @AuraEnabled public String Commentss{get;set;}
        @AuraEnabled public String Owner{get;set;}
        @AuraEnabled public String PropertyURL{get;set;}
        @AuraEnabled public String OwnerURL{get;set;}
        @AuraEnabled public String Property{get;set;}
        @AuraEnabled public String CreatedDate{get;set;}    
    }
    
    @AuraEnabled(continuation = true)
    Public Static List<LogACallItem> getLogACallSearch(String filterText){
        List<Log_A_Call__c> LACList = new List<Log_A_Call__c>();
        List<LogACallItem> LACItemList = new List<LogACallItem>();
        LogACallItem LACItem = new LogACallItem();
        
        try{
            Id profileId= userinfo.getProfileId();
            String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
            LACList = [Select Id, Outcome__c, Comments__c, Owner__c, Owner__r.Name, Property__c, Property__r.Name, CreatedDate From Log_A_Call__c limit 9999];
            System.debug('LACList'+LACList);
            System.debug('filterText'+filterText);
            for(Log_A_Call__c LAC: LACList ){
                System.debug('LACList'+LACList);
                
                if(LAC.Comments__c != null && filterText != null && filterText != '' && LAC.Comments__c.contains(filterText))
                {
                    System.debug('LAC.Comments__c.contains(filterText)'+LAC.Comments__c.contains(filterText));
                    //if(filterText != null && filterText != '' && LAC.Comments__c.contains(filterText)){
                    system.debug('LAC.Comments__c ???' + LAC.Comments__c);
                    LACItem = new LogACallItem();
                    LACItem.Id = LAC.id;
                    
                    if (profileName == 'Partner Community User') {
                        LACItem.OutcometURL = 'https://bigrealestate.force.com/homepage/s/detail/' + LAC.Id;
                        
                    }
                    else{
                        LACItem.OutcometURL = '/' + LAC.Id;
                    }
                    //LACItem.OutcometURL = 'https://bigrealestate.lightning.force.com/lightning/r/Log_A_Call__c/'+ LAC.Id +'/view';
                    LACItem.Outcomet= LAC.Outcome__c;LACItem.Commentss= LAC.Comments__c;if (profileName == 'Partner Community User') {LACItem.OwnerURL = 'https://bigrealestate.force.com/homepage/s/detail/' + LAC.Owner__c;LACItem.PropertyURL = 'https://bigrealestate.force.com/homepage/s/detail/' + LAC.Property__c;
                    }
                    else{
                        LACItem.OwnerURL = '/lightning/r/Owner__c/'+ LAC.Owner__c +'/view';
                    	LACItem.PropertyURL = '/lightning/r/Property__c /'+ LAC.Property__c +'/view';
                    }
                    
                    //LACItem.OwnerURL = 'https://bigrealestate.lightning.force.com/lightning/r/Owner__c/'+ LAC.Owner__c +'/view';
                    //LACItem.PropertyURL = 'https://bigrealestate.lightning.force.com/lightning/r/Property__c /'+ LAC.Property__c +'/view';
                    LACItem.Owner= LAC.Owner__r.Name;LACItem.Property= LAC.Property__r.Name;LACItem.CreatedDate= String.ValueOf(LAC.CreatedDate );LACItemList.add(LACItem);
                    //}
                }
                
                else if(filterText == null || filterText == '' ){
                    system.debug('LAC.Comments__c ???' + LAC.Comments__c);
                    LACItem = new LogACallItem();
                    LACItem.Id = LAC.id;
                    if (profileName == 'Partner Community User') {
                        LACItem.OutcometURL = 'https://bigrealestate.force.com/homepage/s/detail/' + LAC.Id;
                    }
                    else{
                        LACItem.OutcometURL = '/lightning/r/Log_A_Call__c/'+ LAC.Id +'/view';
                    }
                    
                    //LACItem.OutcometURL = 'https://bigrealestate.lightning.force.com/lightning/r/Log_A_Call__c/'+ LAC.Id +'/view';
                    LACItem.Outcomet= LAC.Outcome__c;
                    LACItem.Commentss= LAC.Comments__c;
                    if(LAC.Owner__c != null){
                        if (profileName == 'Partner Community User') {
                           LACItem.OwnerURL = 'https://bigrealestate.force.com/homepage/s/detail/' + LAC.Owner__c;
                           
                        }
                        else{
                            LACItem.OwnerURL = '/lightning/r/Owner__c/'+ LAC.Owner__c +'/view';
                        }
                        
                        //LACItem.OwnerURL = 'https://bigrealestate.lightning.force.com/lightning/r/Owner__c/'+ LAC.Owner__c +'/view';
                        LACItem.Owner= LAC.Owner__r.Name;
                    }
                    if(LAC.Property__c != null){
                        if (profileName == 'Partner Community User') {
                            LACItem.PropertyURL = 'https://bigrealestate.force.com/homepage/s/detail/' + LAC.Property__c;
                        
                        }
                        else{
                            LACItem.PropertyURL = '/lightning/r/Property__c /'+ LAC.Property__c +'/view';
                        }
                        
                        //LACItem.PropertyURL = 'https://bigrealestate.lightning.force.com/lightning/r/Property__c /'+ LAC.Property__c +'/view';
                        LACItem.Property= LAC.Property__r.Name;
                    }
                    LACItem.CreatedDate= String.ValueOf(LAC.CreatedDate );
                    LACItemList.add(LACItem);
                }
                
            }
        }catch(Exception e){
            system.debug('getLogACallSearch Exception ' + e.GetMessage());
        }
        
        return LACItemList;
    }
    @AuraEnabled(cacheable=true)
    public static list<Letter_Email__c> Getletter(){
        list<Letter_Email__c> le = new list<Letter_Email__c>();
        le= [Select id, Name,Send_Date__c, Agent__c, Owner_Name__c, Property_Name__c, Senior_Director__c, Is_Sent__c from Letter_Email__c]; 
        return le;
    }
    @AuraEnabled(continuation = true)
    public static Letter_Email__c ChangeSent(Id leid){
        Letter_Email__c le = new Letter_Email__c();
        le= [Select id,Is_Sent__c from Letter_Email__c where id =: leid]; 
        if(le.Is_Sent__c == true){
            le.Is_Sent__c = false;
        }
        else if(le.Is_Sent__c == false){
            le.Is_Sent__c = true;
        }
        update le;
        return le;
        
    } 
    @AuraEnabled(continuation = true)
    public static Letter_Preview__c letterPreview(String str,String externalid){
        Letter_Preview__c lp = new Letter_Preview__c();
        lp.Letter_Body__c/*letter_html__c*/ = str;
        lp.letter_html__c = str;
        lp.External_ID__c = externalid;
        upsert lp Letter_Preview__c.Fields.External_ID__c;
        lp= [Select id from Letter_Preview__c where id =: lp.id]; 
       
        return lp;
        
    } 
    @AuraEnabled(cacheable=true)
    public static Letter_Email__c letterEmail(ID leid){Letter_Email__c le = new Letter_Email__c();le= [Select id,letter_url__c from Letter_Email__c where id =: leid]; return le;
        
    } 
    
    @AuraEnabled(continuation = true)
    public static List<List<Owner_Phone__c>> GetOwnerPhones(ID aid, ID pid,Boolean check){
        List<String> oaList = new List<String>();
        Map<String,List<Owner_Phone__c>> phoneMap = new Map<String,List<Owner_Phone__c>>();
        List<List<Owner_Phone__c>> phoneListOfList = new List<List<Owner_Phone__c>>();
        List<Owner_Phone__c> listPhone = new List<Owner_Phone__c>();
        List<Owner_Phone__c> attemptlist = new List<Owner_Phone__c>();
        if(check == true){
            listPhone = [Select Id, Name,Phone__c,Phone_Status__c,Owner__c,IsPrimary__c,ISPublic__c,External_ID__c,Notes__c,Owner__r.Name,
                         Phone_Type__c,Attempt_Date__c,LastModifiedUser__r.Name,LastModifiedUser__r.SmallPhotoUrl,LastModifiedUser__r.Id,Owner__r.Match_score__c
                         From Owner_Phone__c Where Owner__c  =: aid AND (ISPublic__c = true OR (ISPublic__c = false AND 	OwnerId =: UserInfo.getUserId() ))];
            
        }
        else{
            listPhone = [Select Id, Name,Phone__c,Phone_Status__c,Owner__c,IsPrimary__c,ISPublic__c,External_ID__c,Notes__c,Owner__r.Name,
                         Phone_Type__c,Attempt_Date__c,LastModifiedUser__r.Name,LastModifiedUser__r.SmallPhotoUrl,LastModifiedUser__r.Id
                         From Owner_Phone__c Where Owner__c  IN (Select Owners__c from property_Owner__c where Property__c =: pid) AND (ISPublic__c = true OR (ISPublic__c = false AND 	OwnerId =: UserInfo.getUserId() ))];
                
        }
        for(owner_phone__c op: listPhone){
            oaList.add(UserInfo.getUserId() + ' ' + op.Owner__c + ' ' + op.Phone__c);

        }
        List<Owner_Attempt__c> oaObjList = [Select External_ID__c,Owner__c,Owner_Phone__r.Phone__c, Attempted_date__C From Owner_Attempt__c where External_Id__c In :oaList];for(owner_phone__c op: listPhone){for(Owner_Attempt__c oa : oaObjList){if(op.Owner__c == oa.Owner__c && op.Phone__c == oa.Owner_Phone__r.Phone__c){op.Attempt_Date__c = oa.Attempted_Date__c;attemptlist.add(op);
                }
            }
            

        }
        for(Owner_Phone__c temp: listPhone){
            if(phoneMap.containsKey(temp.Owner__r.Name)){attemptlist = phoneMap.get(temp.Owner__r.Name);}else{attemptlist = new List<Owner_Phone__c>();}attemptlist.add(temp);phoneMap.put(temp.Owner__r.Name,attemptlist);
            
        }
        if(phoneMap.size() > 0){
            for(String us : phoneMap.keySet() ){attemptlist = (List<Owner_Phone__c>)phoneMap.get(us);if(attemptlist.size()>0){phoneListOfList.add(phoneMap.get(us) );    
                }
                
            }
        }
        return phoneListOfList;
        
    } 
    @AuraEnabled(continuation = true)
    public static List<Property_Owner__c> GetPropetyOwner(ID aid)
    {
        List<Property_Owner__c> listProperty = new List<Property_Owner__c>();
        listProperty = [Select Id,Property__r.Name From Property_Owner__c Where Owners__c  =:aid];
        return listProperty;
    }
    @AuraEnabled
    public static void updatePhoneStatus(String ExternalId, String Status,String currentUpdatedProperty){
         List<Property_Owner__c> poc = [Select id,Owners__c from Property_Owner__c where property__c =: currentUpdatedProperty];
         Set<Id> ids = new Set<Id>();
         for(Property_Owner__c po : poc){
             ids.add(po.Owners__c);
         }
         User us = new User();
         us = [Select id,Name, SmallPhotoUrl, FullPhotoUrl From User Where id =: UserInfo.getUserId() Limit 1];
         Owner_Phone__c Phone = new Owner_Phone__c();
         Phone = [Select Id,Phone_Status__c,External_ID__c,Owner__c,currentUpdatedProperty__c,LastModifiedUser__c From Owner_Phone__c Where External_ID__c  =:ExternalId];
      	 Phone.Phone_Status__c = Status;
         Phone.currentUpdatedProperty__c = currentUpdatedProperty;
         Phone.LastModifiedUser__c = us.Id;
         if(Status != 'Good'){
            Phone.IsPrimary__c = false;
         }
         update Phone;
         List<Owner_Phone__c> ownerPhone = new List<Owner_Phone__c>();
         List<Owner_Phone__c> ownerPhoneLists = new List<Owner_Phone__c>();
 		 ownerPhone = [Select id,Phone__c,Phone_Status__c from Owner_Phone__c where Owner__c IN: ids AND Phone_Status__c = 'Good'];
         if(ownerPhone.size() == 1){         List<Owner_Phone__c> listPhone = new List<Owner_Phone__c>();         List<Owner_Phone__c> ownerPhoneList = new List<Owner_Phone__c>();         listPhone = [Select Id,IsPrimary__c From Owner_Phone__c Where Owner__c  IN: ids];         for(Owner_Phone__c op : listPhone){            op.IsPrimary__c = false;            ownerPhoneList.add(op);
         }
         System.debug('ownerPhoneList'+ownerPhoneList);update ownerPhoneList;for(Owner_Phone__c opc : ownerPhone){opc.IsPrimary__c = true;ownerPhoneLists.add(opc);}update ownerPhoneLists;
         }
    }
    @AuraEnabled
    public static void updatePrimaryPhone(String ExternalId, String IsPrimary, String OwnerId,String currentUpdatedProperty){
        List<Property_Owner__c> poc = [Select id,Owners__c from Property_Owner__c where property__c =: currentUpdatedProperty];
         Set<Id> ids = new Set<Id>();
         for(Property_Owner__c po : poc){
             ids.add(po.Owners__c);
         }
        Owner_Phone__c Phone = new Owner_Phone__c();
        List<Owner_Phone__c> listPhone = new List<Owner_Phone__c>();
        List<Owner_Phone__c> ownerPhoneList = new List<Owner_Phone__c>();
        listPhone = [Select Id,IsPrimary__c From Owner_Phone__c Where Owner__c  =:ids];
        for(Owner_Phone__c op : listPhone){op.IsPrimary__c = false;ownerPhoneList.add(op);
        }
        System.debug('ownerPhoneList'+ownerPhoneList);
        update ownerPhoneList;
        Phone = [Select Id,IsPrimary__c,External_ID__c,currentUpdatedProperty__c From Owner_Phone__c Where External_ID__c  =:ExternalId];
      	Phone.IsPrimary__c = true;
        Phone.currentUpdatedProperty__c = currentUpdatedProperty;
        System.debug('Phone'+Phone);
        update Phone;
        
    }
    @AuraEnabled
    public static void updatePhoneNote(String ExternalId, String Note)
    {
        Owner_Phone__c Phone = new Owner_Phone__c();
        Phone = [Select Id,Notes__c,External_ID__c,currentUpdatedProperty__c From Owner_Phone__c Where External_ID__c  =:ExternalId];
        Phone.Notes__c = Note;
        update Phone;
    }
    @AuraEnabled
    public static void updatePhoneType(String ExternalId, String PhoneType,String currentUpdatedProperty)
    {
        Owner_Phone__c Phone = new Owner_Phone__c();
        Phone = [Select Id,Phone_Type__c,External_ID__c,currentUpdatedProperty__c From Owner_Phone__c Where External_ID__c  =:ExternalId];
        Phone.Phone_Type__c =PhoneType;
        Phone.currentUpdatedProperty__c = currentUpdatedProperty;
        update Phone;
    }
    @AuraEnabled
    public static void updateAttempt(String ExternalId,Date Today)
    {
        Owner_Phone__c Phone = new Owner_Phone__c();
        Phone = [Select Id,Attempt_Date__c, Owner__c, Phone__c From Owner_Phone__c Where External_ID__c  =:ExternalId];
        Phone.Attempt_Date__c =Today;
        Owner_Attempt__c oa = new Owner_Attempt__c();
        oa.External_id__c = UserInfo.getUserId() + ' ' + Phone.Owner__c + ' ' + Phone.Phone__c;
        oa.Owner__c = phone.Owner__c;
        oa.Owner_Phone__c = Phone.id;
        oa.User__c = UserInfo.getUserId();
        oa.Attempted_Date__c = Today;
        upsert oa Owner_Attempt__c.Fields.External_id__c;
         //update Phone;
    }    
    @AuraEnabled(continuation = true)
    public static List<Owner_Email__c> getOwnerEmails(String OwnerID){
         return [Select id, Email__c,Email_Type__c, Notes__c,Owner__r.Name from Owner_Email__c where Owner__c =: OwnerID AND ( ISPublic__c = true OR (ISPublic__c = false And OwnerId =:UserInfo.getUserId()))];
    }
    
    @AuraEnabled
    public static Letter_Email__c GetRecorID(String mId){
        Letter_Email__c le= [Select Id,meeting_event__c from Letter_Email__c where meeting_event__c =: mId];
        return le;
    }

    @AuraEnabled
    public static ID GetRecorTypeID(){
        Id recordTypeID = Schema.SObjectType.Letter_Email__c.getRecordTypeInfosByName().get('Meeting').getRecordTypeId(); 
        return recordTypeID;
    }
    
    @AuraEnabled(continuation = true)
    public static Owner_Attempt__c getAttemptDate(String ownerId){
        Owner_Phone__c Phone = new Owner_Phone__c();
        System.debug('ownerID'+ownerID);
        Phone = [Select Id,Attempt_Date__c, Owner__c, Phone__c From Owner_Phone__c Where External_ID__c  =: ownerID];
        String Externalid = UserInfo.getUserId() + ' ' + Phone.Owner__c + ' ' + Phone.Phone__c;
        System.debug('Externalid'+Externalid);
        Owner_Attempt__c oa = [Select id,Attempted_Date__c from Owner_Attempt__c where External_ID__c =: Externalid];
        return oa;
    }
    
    @AuraEnabled(continuation = true)
    public static List<String> getPhoneUpdate(String ownerId,String propertyId)
    {
        List<Property_Owner__c> poc = [Select id,Owners__c from Property_Owner__c where property__c =: propertyId];
        Set<Id> ids = new Set<Id>();
        for(Property_Owner__c po : poc)
        {
            ids.add(po.Owners__c);
        }
        List<Owner_Phone__c> Phone = new List<Owner_Phone__c>();
        List<String> no = new List<String>();
        Decimal count = 0;
        Phone = [Select Id,Owner__c,Phone__c,Phone_Status__c,IsPrimary__c,Owner__r.Name From Owner_Phone__c Where Owner__c  =: ids];
        for(Owner_Phone__c p : Phone)
        {
            if(p.IsPrimary__c == true)
            {
                no.add(formatphonenumber(String.valueof(p.Phone__c)));
                no.add(p.Owner__r.Name);
                no.add(p.Owner__c);
            }
            if(p.Phone_Status__c == 'New')
            {
                count = count + 1;
            }
        }
        if(no == null || no.Size()==0 )
        {
            if(count >= 1)
            {
                no.add('New');
            }
            else{
                no = null;
            }
        }
        return no;
    }
    
    @AuraEnabled(continuation = true)
    public static Community_Setting__c GetCommunitySetting(){Community_Setting__c cs = new Community_Setting__c();cs = [Select Account_URL__c,Property_URL__c from Community_Setting__c];System.debug('cs???'+cs);return cs;
    }

    public Class WrapperPropInfo{
        @AuraEnabled public  String Keyword {get;set;}
        @AuraEnabled public  String City {get;set;}
        @AuraEnabled public String ZipCode {get;set;} 
        @AuraEnabled public String NoOfUnits {get;set;}
        @AuraEnabled public String NoOfUnitsTo {get;set;} 
        @AuraEnabled public String YearBuilt {get;set;}
        @AuraEnabled public String YearBuiltTo {get;set;}
        @AuraEnabled public String Zoning {get;set;} 
        @AuraEnabled public String BuildingRSF {get;set;}
        @AuraEnabled public String BuildingRSFTo {get;set;}
        @AuraEnabled public String Status {get;set;}
        @AuraEnabled public String AttemptedDate {get;set;}
        @AuraEnabled public String AttemptedDateTo {get;set;}
        @AuraEnabled public String DateAcquired {get;set;}
        @AuraEnabled public String DateAcquiredTo {get;set;}
        @AuraEnabled public String LastContactDate {get;set;}
        @AuraEnabled public String LastContactDateTo {get;set;}
        @AuraEnabled public String NoOfPropertyOwned {get;set;}
        @AuraEnabled public String NoOfPropertyOwnedTo {get;set;} 
        @AuraEnabled public String NoOfMonthsOwned {get;set;}
        @AuraEnabled public String Market {get;set;}
        @AuraEnabled public String Neighborhood {get;set;}
        @AuraEnabled public String pageNo {get;set;}
        @AuraEnabled public Boolean phone {get;set;}
        @AuraEnabled public String spanish {get;set;}
        @AuraEnabled public Boolean beach {get;set;}
        @AuraEnabled public String gbdCheck {get;set;}
        @AuraEnabled public Boolean likelyCheck {get;set;}
        @AuraEnabled public String sorfFieldName {get;set;}
        @AuraEnabled public String sortType {get;set;}
        @AuraEnabled public String BuyerLocation {get;set;}
        @AuraEnabled public String PotentialMotivation {get;set;}
        @AuraEnabled public String Lookingfor {get;set;}
        @AuraEnabled public boolean csv {get;set;}
        
        public WrapperPropInfo(){}
        public WrapperPropInfo(String a){
            WrapperPropInfo w = (WrapperPropInfo) System.JSON.deserialize(a, WrapperPropInfo.class);
            Keyword = w.Keyword; 
            City = w.City;
            ZipCode = w.ZipCode; 
            NoOfUnits = w.NoOfUnits; 
            NoOfUnitsTo = w.NoOfUnitsTo;  
            YearBuilt = w.YearBuilt;
            YearBuiltTo = w.YearBuiltTo; 
            Zoning = w.Zoning;
            BuildingRSF = w.BuildingRSF; 
            BuildingRSFTo = w.BuildingRSFTo;
            Status = w.Status;
            AttemptedDate = w.AttemptedDate; 
            AttemptedDateTo = w.AttemptedDateTo;
            DateAcquired = w.DateAcquired;
            DateAcquiredTo = w.DateAcquiredTo;
            LastContactDate = w.LastContactDate;
            LastContactDateTo = w.LastContactDateTo; 
            NoOfPropertyOwned = w.NoOfPropertyOwned;
            NoOfPropertyOwnedTo = w.NoOfPropertyOwnedTo;  
            NoOfMonthsOwned = w.NoOfMonthsOwned;
            Market = w.Market;
            Neighborhood = w.Neighborhood;
            pageNo = w.pageNo;
            phone = w.phone;
            spanish = w.spanish;
            beach = w.beach;
            gbdCheck = w.gbdCheck;
            likelyCheck = w.likelyCheck;
            sorfFieldName = w.sorfFieldName;
            sortType = w.sortType;
            BuyerLocation = w.BuyerLocation;
            PotentialMotivation = w.PotentialMotivation;
            Lookingfor = w.Lookingfor;
            csv = w.csv;
        }
    }
    
    @AuraEnabled(continuation = true)
    public static void cancelMeeting(String oppId){
        
    }
    {
    }
}