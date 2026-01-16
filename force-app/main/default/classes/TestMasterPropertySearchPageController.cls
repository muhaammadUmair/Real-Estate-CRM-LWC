@isTest
public class TestMasterPropertySearchPageController{
    public static testMethod void testschedule() {
     
        Test.StartTest();
         
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        Acc.BillingCity = 'SALT LAKE CITY';
        Acc.BillingStreet = '1930 E LOGAN AVE';
        Acc.BillingState = 'UT';
        Acc.BillingPostalCode = '84108';
        acc.Phone = '123456789';
        acc.Title_of_Properties_Owned__c = 1;
        acc.Title_Unit_Number__c = '1';
        acc.Languages__c = 'Spanish';
        acc.Status__c = 'Unreachable w/ Provided Info';
        insert Acc;
         
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'ROBERT SENOUR';
        P.Title_Street__c = 'ROBERT SENOUR';
        P.Title_State__c = 'ROBERT SENOUR';
        P.Title_City__c = 'SALT LAKE CITY';
        P.Title_Zip_Code__c ='';
        P.Adjacent_to_Beach__c = 'Yes';
        p.Reonomy_Sf_of_Building_Area__c = 22.0;
        P.Title_Zoning__c = '10';
        P.Title_Year_built__c = '2010';
        P.Title_Number_of_Units__c = 450.0;
        Insert P; 
        Letter_Email__c lee = new Letter_Email__c();
        lee.Name = 'test';
        lee.Property__c = P.id;
        lee.Owners__c = Acc.id;
        insert lee;
        Note__c N = new Note__c();
        N.Property__c = P.Id;
        N.Property_Owner__c = Acc.Id;
        N.Name = 'TestName';
        N.Content__c = 'TestContent';
        Insert N;
        
        Save_Searches__c save = new Save_Searches__c();
        save.Name = 'test';
        insert save;
        
        Property_Owner__c PO = new Property_Owner__c();
        PO.Name = 'Test Name';
        PO.Owners__c = Acc.Id;
        PO.Property__c = P.Id;
        Insert PO;
        
        Log_A_Call__c lac = new Log_A_Call__c();
        lac.Comments__c = 'save.Id';
        lac.Outcome__c = 'Meaningful Discussion';
        lac.Owner__c =Acc.id;
        lac.Property__c = P.Id;
        Insert lac;
        Letter_Email__c le = new Letter_Email__c();
        le.Name = 'test';
        insert le;
        
        Owner_Phone__c op = new Owner_Phone__c();
        op.Phone_Status__c = 'Good';
        op.External_ID__c = '0016g00000Vc0bu 35986201564';
        op.currentUpdatedProperty__c = p.Id;
        op.Phone__c = '35986201564';
        op.Owner__c = acc.Id;
        insert op;
        Market_Mapping__c mm = new Market_Mapping__c();
        mm.Market__c = 'South LA';
        mm.City__c = 'test';
        mm.Neighborhood__c = 'test';
        mm.Zip_Code__c = 10;
        insert mm;
        date d;
        Date myDateTime = Date.newInstance(1960, 2, 17);
        String dat = String.valueOf(myDateTime);
        Set<String> ownersId = new Set<String>();
        ownersId.add(Acc.id);
        String AttemptedDate,  AttemptedDateTo;
        WrapperPropInfo w = new WrapperPropInfo();
        w.Keyword = 'a'; 
        w.City = 'a';
        w.ZipCode = 'a'; 
        w.NoOfUnits = 'a'; 
        w.NoOfUnitsTo = 'a';  
        w.YearBuilt = 'a';
        w.YearBuiltTo = 'a'; 
        w.Zoning = 'a';
        w.BuildingRSF = 'a'; 
        w.BuildingRSFTo = 'a';
        w.Status = 'Open';
        w.AttemptedDate = dat; 
        w.AttemptedDateTo ='';
        w.DateAcquired = '';
        w.DateAcquiredTo = '';
        w.LastContactDate = '';
        w.LastContactDateTo = ''; 
        w.NoOfPropertyOwned = 'a';
        w.NoOfPropertyOwnedTo = 'a';
        w.NoOfMonthsOwned = 'a';
        w.Market = 'a';
        w.Neighborhood = 'a';
        w.pageNo = '1';
        w.phone = true;
        w.spanish ='Spanish';
        w.beach = true;
        w.gbdCheck = '';
        w.likelyCheck = true;
        w.sorfFieldName = '';
        w.sortType = '';
        w.BuyerLocation = 'a';
        w.PotentialMotivation = 'a';
        w.Lookingfor = 'a';
        w.csv = true;
        MasterPropertySearchPageController.WrapperPropInfo wpi = new MasterPropertySearchPageController.WrapperPropInfo(JSON.serialize(w));
        MasterPropertySearchPageController.Ownercsv oc = new MasterPropertySearchPageController.Ownercsv();
        oc.a00_PropertyID = '1';
        oc.a02_Owner_Name = 'A';
        oc.a03_Property_Address = 'a';
        oc.a04_Property_Address_Number = 'a';
        oc.a05_Property_Street_Prefix = 'a';
        oc.a06_Property_Street = 'a';
        oc.a07_Property_City = 'a';
        oc.a08_Property_State = 'a';
        oc.a09_Property_Zip = 'a';
        oc.a10_Owner_Street = 'a';
        oc.a11_Owner_City = 'a';
        oc.a12_Owner_State = 'a';
        oc.a13_Owner_Zip = 'a';
        
        MasterPropertySearchPageController.MerketItem mi = new MasterPropertySearchPageController.MerketItem();
        mi.label = 'a';
        mi.value = 'a';
        
         MasterPropertySearchPageController cont = new MasterPropertySearchPageController();
          MasterPropertySearchPageController.GetSaveLogACall(Acc.Id, P.ID, 'open', 'comment');         
          list<Log_A_Call__c> Tasks =  MasterPropertySearchPageController.GetLogACallByPropertyOwner(P.id, Acc.id);
          Tasks =  MasterPropertySearchPageController.GetLogACallByPropertyOwners(P.id, Acc.id);
          MasterPropertySearchPageController.GetNotesByPropertyID(Acc.id);
          MasterPropertySearchPageController.GetPropertiesByOwnerID(Acc.id);
          MasterPropertySearchPageController.GetOwnersByPropertyID(Acc.id);
          MasterPropertySearchPageController.isOwnerCreated();
          
          MasterPropertySearchPageController.GetSearchforOwnersCounts(wpi);
          MasterPropertySearchPageController.GetSearchforStatusCounts(wpi);
          MasterPropertySearchPageController.GetSearchforOwners(wpi); 
          MasterPropertySearchPageController.GetMerketsDetails('South LA','test','test','10');
          MasterPropertySearchPageController.SaveSearchByOwnerId();
          MasterPropertySearchPageController.GetMarket();
          MasterPropertySearchPageController.GetNeighborhoodByMarket('Central LA');
          MasterPropertySearchPageController.GetCityByNeighborhood('Beverly Grove');
          MasterPropertySearchPageController.GetZipByCity('Los Angeles');
          MasterPropertySearchPageController.SaveSearch('Keyword','City', 'ZipCode', 'NoOfUnits', 'NoOfUnitsTo', 'YearBuilt','YearBuiltTo', 'Zoning', 'BuildingRSF', 'BuildingRSFTo', 'Status',AttemptedDate, AttemptedDateTo, 'LastContactDate','LastContactDateTo', 'NoOfPropertyOwned', 'NoOfPropertyOwnedTo', 'NoOfPropertyInResult', 'OutofAreaOwned', 'NoOfMonthsOwned','Market','Neighborhood',' name','PotentialMotivation' ,'String Lookingfor','String BuyerLocation','String phone','String spanish','String beach'); 
          MasterPropertySearchPageController.DeleteSave(save.Id);
          MasterPropertySearchPageController.UpdateSave();
          MasterPropertySearchPageController.getLogACallSearch('asdasd');
          MasterPropertySearchPageController.ChangeSent(le.id);
          MasterPropertySearchPageController.letterPreview('str', 'externalid');
          MasterPropertySearchPageController.GetLettersByPropertyOwner(P.Id,Acc.id);
          MasterPropertySearchPageController.Ownercsv owner = new MasterPropertySearchPageController.Ownercsv();
          MasterPropertySearchPageController.GetOwnerDetail(Acc.id);
          MasterPropertySearchPageController.updatePhoneStatus('0016g00000Vc0bu 35986201564','Good',p.id);
          //MasterPropertySearchPageController.updatePrimaryPhone('0016g00000Vc0bu 35986201564','true',acc.id,p.id);
          //MasterPropertySearchPageController.getAttemptDate('0016g00000Vc0bu 35986201564');
          owner.OwnerAddress = '';
          owner.a01_OwnerID = '';
          owner.PropertyID = '';
          Test.stopTest(); 
   }
    public static testMethod void testschedule1() {
        Test.StartTest();
        
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        Acc.BillingCity = 'SALT LAKE CITY';
        Acc.BillingStreet = '1930 E LOGAN AVE';
        Acc.BillingState = 'UT';
        Acc.BillingPostalCode = '84108';
        insert Acc;
        
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'ROBERT SENOUR';
        Insert P; 
        
        Note__c N = new Note__c();
        N.Property__c = P.Id;
        N.Name = 'TestName';
        N.Content__c = 'TestContent';
        Insert N;
        
        Save_Searches__c save = new Save_Searches__c();
        save.Name = 'test';
        insert save;
        
        Property_Owner__c PO = new Property_Owner__c();
        PO.Name = 'Test Name';
        PO.Owners__c = Acc.Id;
        PO.Property__c = P.Id;
        Insert PO;
         
        Log_A_Call__c lac = new Log_A_Call__c();
        lac.Comments__c = 'save.Id';
        lac.Outcome__c = 'Meaningful Discussion';
        lac.Owner__c =Acc.id;
        lac.Property__c = P.id;
        Insert lac;
         
         Owner_Phone__c op = new Owner_Phone__c();
        op.Phone_Status__c = 'Bad';
        op.External_ID__c = '0016g00000Vc0bu 35986201564';
        op.currentUpdatedProperty__c = p.Id;
        op.Phone__c = '35986201564';
        op.Owner__c = acc.Id;
        op.IsPrimary__c = true;
        insert op;
        
        Meeting_Event__c me = new Meeting_Event__c();
        me.Name = 'test';
        me.Start_Date__c = datetime.newInstance(2014, 9, 15, 12, 30, 0);
        me.End_Date__c =  datetime.newInstance(2014, 9, 15, 12, 30, 0);
        insert me;
        Letter_Email__c lee = new Letter_Email__c();
        lee.Name = 'test';
        lee.Property__c = P.id;
        lee.Owners__c = Acc.id;
        lee.Meeting_Event__c = me.Id;
        insert lee; 
        WrapperPropInfo w = new WrapperPropInfo();
        w.Keyword = 'a'; 
        w.City = 'a';
        w.ZipCode = 'a'; 
        w.NoOfUnits = 'a'; 
        w.NoOfUnitsTo = 'a';  
        w.YearBuilt = 'a';
        w.YearBuiltTo = 'a'; 
        w.Zoning = 'a';
        w.BuildingRSF = 'a'; 
        w.BuildingRSFTo = 'a';
        w.Status = 'Meaningful Discussion';
        w.AttemptedDate = ''; 
        w.AttemptedDateTo ='';
        w.DateAcquired = '';
        w.DateAcquiredTo = '';
        w.LastContactDate = '';
        w.LastContactDateTo = ''; 
        w.NoOfPropertyOwned = 'a';
        w.NoOfPropertyOwnedTo = 'a';
        w.NoOfMonthsOwned = 'a';
        w.Market = 'a';
        w.Neighborhood = 'a';
        w.pageNo = '1';
        w.phone = true;
        w.spanish ='All';
        w.beach = true;
        w.gbdCheck = '';
        w.likelyCheck = true;
        w.sorfFieldName = '';
        w.sortType = '';
        w.BuyerLocation = 'a';
        w.PotentialMotivation = 'a';
        w.Lookingfor = 'a';
        w.csv = true;
        MasterPropertySearchPageController.WrapperPropInfo wpi = new MasterPropertySearchPageController.WrapperPropInfo(JSON.serialize(w));
        
        date d;
        String AttemptedDate, AttemptedDateTo;
          Set<String> ownersId = new Set<String>();
          ownersId.add(Acc.id);
         String last = '2020-05-14';
         String last1 = '2020-05-16';
         MasterPropertySearchPageController cont = new MasterPropertySearchPageController();
         MasterPropertySearchPageController.formatphonenumber('Call: 6618');
         
          Date myDateTime = Date.newInstance(1960, 2, 17);
          String dat = String.valueOf(myDateTime);
          MasterPropertySearchPageController.GetCurrentUser();
          MasterPropertySearchPageController.GetCityByNeighborhood('');
          MasterPropertySearchPageController.GetZipByCity('');
          MasterPropertySearchPageController.SaveSearch('Keyword','City', 'ZipCode', 'NoOfUnits', 'NoOfUnitsTo', 'YearBuilt','YearBuiltTo', 'Zoning', 'BuildingRSF', 'BuildingRSFTo', 'Open',AttemptedDate, AttemptedDateTo,'LastContactDate','LastContactDateTo', 'NoOfPropertyOwned', 'NoOfPropertyOwnedTo', 'NoOfPropertyInResult', 'OutofAreaOwned', 'NoOfMonthsOwned','Market','Neighborhood',' name','PotentialMotivation' ,'String Lookingfor','String BuyerLocation','String phone','String spanish','String beach');
          MasterPropertySearchPageController.GetSearchforOwners(wpi);
          MasterPropertySearchPageController.GetCSVInfos(wpi);
          MasterPropertySearchPageController.DeleteSave(save.Id);
          MasterPropertySearchPageController.UpdateSave();
          MasterPropertySearchPageController.getLogACallSearch('');
          MasterPropertySearchPageController.getAllLogACallIds();
          MasterPropertySearchPageController.getOwnerStatusDetailByStatu('','','',last,last1,'East LA','Increase Cash Flow','GRM');
          MasterPropertySearchPageController.Getletter();
          MasterPropertySearchPageController.SetPrimaryOwnersByPropertyID(p.id, acc.id);
          MasterPropertySearchPageController.GetEmailTemplates();
          ID CurrentUserID  = UserInfo.getUserId();
          MasterPropertySearchPageController.GetUser(CurrentUserID);
          MasterPropertySearchPageController.GetPropertyName(p.id);
          MasterPropertySearchPageController.GetOwnerPhones(acc.id,p.Id,false);
          MasterPropertySearchPageController.GetCurrentUserProfile();
          MasterPropertySearchPageController.GetObjectName(acc.id);
          MasterPropertySearchPageController.LetterEmail le= new MasterPropertySearchPageController.LetterEmail('LId', 'LName','ADDONS', 'AgtId', 'Agname','Pname','SDID', 'SDName','isent','owname',mydatetime);
          
          
          MasterPropertySearchPageController.getOwnerEmails('0016g00000Vc0bu 35986201564');
          MasterPropertySearchPageController.getPhoneUpdate(acc.id,p.id);
        
          //MasterPropertySearchPageController.updateAttempt('0011k00000k2y3R 3109386811',mydatetime); // sandbox
          MasterPropertySearchPageController.updateAttempt('0016g00000Vc0bu 35986201564',mydatetime); // production
          MasterPropertySearchPageController.updatePhoneNote('0016g00000Vc0bu 35986201564',p.id);
          MasterPropertySearchPageController.updatePhoneType('0016g00000Vc0bu 35986201564','Home',p.id);
         
          MasterPropertySearchPageController.getOwnerAttemptDetail('','');
          MasterPropertySearchPageController.GetRecorID(me.Id);
          MasterPropertySearchPageController.GetRecorTypeID();
        string year = '2008';
        string month = '10';
        string day = '5';
        string hour = '12';
        string minute = '20';
        string second = '20';
        string stringDate = year + '-' + month
            + '-' + day + ' ' + hour + ':' + 
            minute + ':' + second;
          MasterPropertySearchPageController.getPropertySaleDetail(stringDate,stringDate);
		  //MasterPropertySearchPageController.GetSearchforOwnersCounts('', '', '', '', '', '', '', '', '', '', 'Left Message','', '', '', '', '',  '', '', '',  '', '',  '','',false,false,false,'','','','','');
          //MasterPropertySearchPageController.GetSearchforStatusCounts('', '', '', '', '', '', '', '', '', '', 'Left Message','', '', '', '', '',  '', '', '',  '', '',  '','',false,false,false,'','','','','');
          
          Test.stopTest(); 
   }
    public static testMethod void testschedule2() {
        Test.StartTest();
         Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        Acc.BillingCity = 'SALT LAKE CITY';
        Acc.BillingStreet = '1930 E LOGAN AVE';
        Acc.BillingState = 'UT';
        Acc.BillingPostalCode = '84108';
        acc.Phone = '123456789';
        acc.Title_of_Properties_Owned__c = 1;
        acc.Title_Unit_Number__c = '1';
        acc.Languages__c = 'Spanish';
        acc.Status__c = 'Unreachable w/ Provided Info';
        insert Acc;
         
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'ROBERT SENOUR';
        P.Title_Street__c = 'ROBERT SENOUR';
        P.Title_State__c = 'ROBERT SENOUR';
        P.Title_City__c = 'SALT LAKE CITY';
        P.Title_Zip_Code__c ='';
        P.Adjacent_to_Beach__c = 'Yes';
        p.Reonomy_Sf_of_Building_Area__c = 22.0;
        P.Title_Zoning__c = '10';
        P.Title_Year_built__c = '2010';
        P.Title_Number_of_Units__c = 450.0;
        Insert P; 
        Letter_Email__c lee = new Letter_Email__c();
        lee.Name = 'test';
        lee.Property__c = P.id;
        lee.Owners__c = Acc.id;
        insert lee;
        Note__c N = new Note__c();
        N.Property__c = P.Id;
        N.Property_Owner__c = Acc.Id;
        N.Name = 'TestName';
        N.Content__c = 'TestContent';
        Insert N;
        
        Save_Searches__c save = new Save_Searches__c();
        save.Name = 'test';
        insert save;
        
        Property_Owner__c PO = new Property_Owner__c();
        PO.Name = 'Test Name';
        PO.Owners__c = Acc.Id;
        PO.Property__c = P.Id;
        Insert PO;
        
        Log_A_Call__c lac = new Log_A_Call__c();
        lac.Comments__c = 'save.Id';
        lac.Outcome__c = 'Meaningful Discussion';
        lac.Owner__c =Acc.id;
        lac.Property__c = P.Id;
        Insert lac;
        Letter_Email__c le = new Letter_Email__c();
        le.Name = 'test';
        insert le;
        
        Owner_Phone__c op = new Owner_Phone__c();
        op.Phone_Status__c = 'Good';
        op.External_ID__c = Acc.Id;
        op.currentUpdatedProperty__c = p.Id;
        op.Phone__c = '3598620156';
        op.Owner__c = acc.Id;
        insert op;
        
         Owner_Attempt__c oa = new Owner_Attempt__c();
         oa.External_ID__c = UserInfo.getUserId() + ' ' + op.Owner__c + ' ' + op.Phone__c;
         insert oa;
         
         WrapperPropInfo w = new WrapperPropInfo();
        w.Keyword = 'a'; 
        w.City = 'a';
        w.ZipCode = 'a'; 
        w.NoOfUnits = 'a'; 
        w.NoOfUnitsTo = 'a';  
        w.YearBuilt = 'a';
        w.YearBuiltTo = 'a'; 
        w.Zoning = 'a';
        w.BuildingRSF = 'a'; 
        w.BuildingRSFTo = 'a';
        w.Status = 'Follow up';
        w.AttemptedDate = ''; 
        w.AttemptedDateTo ='';
        w.DateAcquired = '';
        w.DateAcquiredTo = '';
        w.LastContactDate = '';
        w.LastContactDateTo = ''; 
        w.NoOfPropertyOwned = 'a';
        w.NoOfPropertyOwnedTo = 'a';
        w.NoOfMonthsOwned = 'a';
        w.Market = 'a';
        w.Neighborhood = 'a';
        w.pageNo = '1';
        w.phone = true;
        w.spanish ='All';
        w.beach = true;
        w.gbdCheck = '';
        w.likelyCheck = true;
        w.sorfFieldName = '';
        w.sortType = '';
        w.BuyerLocation = 'a';
        w.PotentialMotivation = 'a';
        w.Lookingfor = 'a';
        w.csv = true;
         MasterPropertySearchPageController.getAttemptDate(Acc.Id); 
        MasterPropertySearchPageController.WrapperPropInfo wpi = new MasterPropertySearchPageController.WrapperPropInfo(JSON.serialize(w));
         MasterPropertySearchPageController.GetSearchforOwnersCounts(wpi);
        MasterPropertySearchPageController.GetSearchforStatusCounts(wpi);
         MasterPropertySearchPageController.GetCSVInfos(wpi);
		  //MasterPropertySearchPageController.GetSearchforOwnersCounts('', '', '', '', '', '', '', '', '', '', 'Follow up','', '', '', '', '',  '', '', '',  '', '',  '','',false,false,false,'','','','','');
          //MasterPropertySearchPageController.GetSearchforStatusCounts('', '', '', '', '', '', '', '', '', '', 'Follow up','', '', '', '', '',  '', '', '',  '', '',  '','',false,false,false,'','','','','');
          
          Test.stopTest(); 
   	}
    public static testMethod void testschedule3() {
        Test.StartTest();
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        Acc.BillingCity = 'SALT LAKE CITY';
        Acc.BillingStreet = '1930 E LOGAN AVE';
        Acc.BillingState = 'UT';
        Acc.BillingPostalCode = '84108';
        acc.Phone = '123456789';
        acc.Title_of_Properties_Owned__c = 1;
        acc.Title_Unit_Number__c = '1';
        acc.Languages__c = 'Spanish';
        acc.Status__c = 'Unreachable w/ Provided Info';
        insert Acc;
         
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'ROBERT SENOUR';
        P.Title_Street__c = 'ROBERT SENOUR';
        P.Title_State__c = 'ROBERT SENOUR';
        P.Title_City__c = 'SALT LAKE CITY';
        P.Title_Zip_Code__c ='';
        P.Adjacent_to_Beach__c = 'Yes';
        p.Reonomy_Sf_of_Building_Area__c = 22.0;
        P.Title_Zoning__c = '10';
        P.Title_Year_built__c = '2010';
        P.Title_Number_of_Units__c = 450.0;
        Insert P; 
        Letter_Email__c lee = new Letter_Email__c();
        lee.Name = 'test';
        lee.Property__c = P.id;
        lee.Owners__c = Acc.id;
        insert lee;
        Note__c N = new Note__c();
        N.Property__c = P.Id;
        N.Property_Owner__c = Acc.Id;
        N.Name = 'TestName';
        N.Content__c = 'TestContent';
        Insert N;
        
        Save_Searches__c save = new Save_Searches__c();
        save.Name = 'test';
        insert save;
        
        Property_Owner__c PO = new Property_Owner__c();
        PO.Name = 'Test Name';
        PO.Owners__c = Acc.Id;
        PO.Property__c = P.Id;
        Insert PO;
        
        Log_A_Call__c lac = new Log_A_Call__c();
        lac.Comments__c = 'save.Id';
        lac.Outcome__c = 'Meaningful Discussion';
        lac.Owner__c =Acc.id;
        lac.Property__c = P.Id;
        Insert lac;
        Letter_Email__c le = new Letter_Email__c();
        le.Name = 'test';
        insert le;
        
        Owner_Phone__c op = new Owner_Phone__c();
        op.Phone_Status__c = 'Good';
        op.External_ID__c = '0016g00000Vc0bu 3598620156';
        op.currentUpdatedProperty__c = p.Id;
        op.Phone__c = '3598620156';
        op.Owner__c = acc.Id;
        insert op;
        
        
        
        WrapperPropInfo w = new WrapperPropInfo();
        w.Keyword = 'a'; 
        w.City = 'a';
        w.ZipCode = 'a'; 
        w.NoOfUnits = 'a'; 
        w.NoOfUnitsTo = 'a';  
        w.YearBuilt = 'a';
        w.YearBuiltTo = 'a'; 
        w.Zoning = 'a';
        w.BuildingRSF = 'a'; 
        w.BuildingRSFTo = 'a';
        w.Status = 'Meaningful Discussion';
        w.AttemptedDate = ''; 
        w.AttemptedDateTo ='';
        w.DateAcquired = '';
        w.DateAcquiredTo = '';
        w.LastContactDate = '';
        w.LastContactDateTo = ''; 
        w.NoOfPropertyOwned = 'a';
        w.NoOfPropertyOwnedTo = 'a';
        w.NoOfMonthsOwned = 'a';
        w.Market = 'a';
        w.Neighborhood = 'a';
        w.pageNo = '1';
        w.phone = true;
        w.spanish ='All';
        w.beach = true;
        w.gbdCheck = '';
        w.likelyCheck = true;
        w.sorfFieldName = '';
        w.sortType = '';
        w.BuyerLocation = 'a';
        w.PotentialMotivation = 'a';
        w.Lookingfor = 'a';
        w.csv = true;
        MasterPropertySearchPageController.updatePrimaryPhone('0016g00000Vc0bu 3598620156','true',acc.id,p.id);
        MasterPropertySearchPageController.getPhoneUpdate(acc.id,p.id);
        MasterPropertySearchPageController.GetPropetyOwner(acc.id);
        MasterPropertySearchPageController.WrapperPropInfo wpi = new MasterPropertySearchPageController.WrapperPropInfo(JSON.serialize(w));
        MasterPropertySearchPageController.GetSearchforOwnersCounts(wpi);
        MasterPropertySearchPageController.GetSearchforStatusCounts(wpi);
        MasterPropertySearchPageController.GetCSVInfos(wpi);
		  //MasterPropertySearchPageController.GetSearchforOwnersCounts('', '', '', '', '', '', '', '', '', '', 'Meaningful Discussion','', '', '', '', '',  '', '', '',  '', '',  '','',false,false,false,'','','','','');
          //MasterPropertySearchPageController.GetSearchforStatusCounts('', '', '', '', '', '', '', '', '', '', 'Meaningful Discussion','', '', '', '', '',  '', '', '',  '', '',  '','',false,false,false,'','','','','');
          
          Test.stopTest(); 
   }
    public static testMethod void testschedule4() {
     
        Test.StartTest();
         
        Account Acc = new Account();
        Acc.Name = 'ROBERT SENOUR';
        Acc.Reonomy_Owner_ID__c = 'test';
        Acc.BillingCity = 'SALT LAKE CITY';
        Acc.BillingStreet = '1930 E LOGAN AVE';
        Acc.BillingState = 'UT';
        Acc.BillingPostalCode = '84108';
        acc.Phone = '123456789';
        acc.Title_of_Properties_Owned__c = 1;
        acc.Title_Unit_Number__c = '1';
        acc.Languages__c = 'English';
        acc.Status__c = 'Open';
        insert Acc;
         
        Property__c P = new Property__c();
        P.Title_Owner__c = Acc.Id;
        P.Name = 'ROBERT SENOUR';
        P.Title_Street__c = 'ROBERT SENOUR';
        P.Title_State__c = 'ROBERT SENOUR';
        P.Title_City__c = 'SALT LAKE CITY';
        P.Title_Zip_Code__c ='';
        p.Reonomy_Sf_of_Building_Area__c = 22.0;
        P.Title_Zoning__c = '10';
        P.Title_Year_built__c = '2010';
        P.Title_Number_of_Units__c = 450.0;
        Insert P; 
        
        Letter_Email__c lee = new Letter_Email__c();
        lee.Name = 'test';
        lee.Property__c = P.id;
        lee.Owners__c = Acc.id;
        insert lee;
        Note__c N = new Note__c();
        N.Property__c = P.Id;
        N.Property_Owner__c = Acc.Id;
        N.Name = 'TestName';
        N.Content__c = 'TestContent';
        Insert N;
        
        Save_Searches__c save = new Save_Searches__c();
        save.Name = 'test';
        insert save;
        
        Property_Owner__c PO = new Property_Owner__c();
        PO.Name = 'Test Name';
        PO.Owners__c = Acc.Id;
        PO.Property__c = P.Id;
        Insert PO;
        
        Log_A_Call__c lac = new Log_A_Call__c();
        lac.Comments__c = 'save.Id';
        lac.Outcome__c = 'Meaningful Discussion';
        lac.Owner__c =Acc.id;
        lac.Property__c = P.Id;
        Insert lac;
        Letter_Email__c le = new Letter_Email__c();
        le.Name = 'test';
        insert le;
        
        Owner_Phone__c op = new Owner_Phone__c();
        op.Phone_Status__c = 'Good';
        op.External_ID__c = '0016g00000Vc0bu 35986201564';
        op.currentUpdatedProperty__c = p.Id;
        op.Phone__c = '35986201564';
        op.Owner__c = acc.Id;
        insert op;
        Market_Mapping__c mm = new Market_Mapping__c();
        mm.Market__c = 'South LA';
        mm.City__c = 'test';
        mm.Neighborhood__c = 'test';
        mm.Zip_Code__c = 10;
        insert mm;
        date d;
        Date myDateTime = Date.newInstance(1960, 2, 17);
        String dat = String.valueOf(myDateTime);
        Set<String> ownersId = new Set<String>();
        ownersId.add(Acc.id);
        String AttemptedDate,  AttemptedDateTo;
        WrapperPropInfo w = new WrapperPropInfo();
        w.Keyword = 'ROBERT SENOUR'; 
        w.City = '';
        w.ZipCode = ''; 
        w.NoOfUnits = ''; 
        w.NoOfUnitsTo = '';  
        w.YearBuilt = '';
        w.YearBuiltTo = ''; 
        w.Zoning = '';
        w.BuildingRSF = ''; 
        w.BuildingRSFTo = '';
        w.Status = 'Open';
        w.AttemptedDate ='';
        w.AttemptedDateTo ='';
        w.DateAcquired = '';
        w.DateAcquiredTo = '';
        w.LastContactDate = '';
        w.LastContactDateTo = ''; 
        w.NoOfPropertyOwned = '';
        w.NoOfPropertyOwnedTo = '';
        w.NoOfMonthsOwned = '';
        w.Market = '';
        w.Neighborhood = '';
        w.pageNo = '1';
        w.phone = false;
        w.spanish ='English';
        w.beach = false;
        w.gbdCheck = '';
        w.likelyCheck = false;
        w.sorfFieldName = '';
        w.sortType = '';
        w.BuyerLocation = '';
        w.PotentialMotivation = '';
        w.Lookingfor = '';
        w.csv = false;
        MasterPropertySearchPageController.WrapperPropInfo wpi = new MasterPropertySearchPageController.WrapperPropInfo(JSON.serialize(w));
          MasterPropertySearchPageController.GetSearchforOwnersCounts(wpi);
          MasterPropertySearchPageController.GetSearchforStatusCounts(wpi);
          MasterPropertySearchPageController.GetSearchforOwners(wpi); 
         
          Test.stopTest(); 
   }
    public Class WrapperPropInfo{
        public  String Keyword {get;set;}
        public  String City {get;set;}
        public String ZipCode {get;set;} 
        public String NoOfUnits {get;set;}
        public String NoOfUnitsTo {get;set;} 
        public String YearBuilt {get;set;}
        public String YearBuiltTo {get;set;}
        public String Zoning {get;set;} 
        public String BuildingRSF {get;set;}
        public String BuildingRSFTo {get;set;}
        public String Status {get;set;}
        public String AttemptedDate {get;set;}
        public String AttemptedDateTo {get;set;}
        public String DateAcquired {get;set;}
        public String DateAcquiredTo {get;set;}
        public String LastContactDate {get;set;}
        public String LastContactDateTo {get;set;}
        public String NoOfPropertyOwned {get;set;}
        public String NoOfPropertyOwnedTo {get;set;} 
        public String NoOfMonthsOwned {get;set;}
        public String Market {get;set;}
        public String Neighborhood {get;set;}
        public String pageNo {get;set;}
        public Boolean phone {get;set;}
        public String spanish {get;set;}
        public Boolean beach {get;set;}
        public String gbdCheck {get;set;}
        public Boolean likelyCheck {get;set;}
        public String sorfFieldName {get;set;}
        public String sortType {get;set;}
        public String BuyerLocation {get;set;}
        public String PotentialMotivation {get;set;}
        public String Lookingfor {get;set;}
        public boolean csv {get;set;}
    }
}