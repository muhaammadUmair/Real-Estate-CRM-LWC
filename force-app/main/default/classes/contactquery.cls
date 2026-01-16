public class contactquery{
    public List<Property__C> propertyList {get; set;}
    public List<List<Property__C>> propertyList1 {get; set;}
    public List<Property__C> propertyList2 {get; set;}
    //public List<Account> cs{get; set;}
    //public List<List<Account>> cs1{get; set;}
    //List<Account> cs2 = new List<Account>();
    //List<Account> cs3 = new List<Account>();
    public String Keyword{get; set;}
    public String City{get; set;}
    public String ZipCode{get; set;}
    public String NoOfUnits{get; set;}
    public String NoOfUnitsTo{get; set;}
    public String YearBuilt{get; set;}
    public String YearBuiltTo{get; set;}
    public String Zoning{get; set;}
    public String BuildingRSF{get; set;}
    public String BuildingRSFTo{get; set;}
    public String Status{get; set;}
    public String AttemptedDate{get; set;}
    public String AttemptedDateTo{get; set;} 
    public String LastContactDate{get; set;}
    public String LastContactDateTo{get; set;}
    public String NoOfPropertyOwned{get; set;}
    public String NoOfPropertyOwnedTo{get; set;}
    public String DateAcquired{get; set;}
    public String DateAcquiredTo{get; set;}
    public String NoOfMonthsOwned{get; set;} 
    public String Market{get; set;}
    public String Neighborhood{get; set;}
    public String pageNo{get; set;}
    public Boolean phone{get; set;}
    public String spanish{get; set;}
    public Boolean beach{get; set;}
    public String gbdCheck{get; set;}
    public Boolean likelyCheck{get; set;}
    public String sorfFieldName{get; set;}
    public String sortType{get; set;}
    public String BuyerLocation{get; set;}
    public String PotentialMotivation{get; set;}
    public String Lookingfor{get; set;}
    public boolean csv{get; set;}
 
    public contactquery()
    {
        if(ApexPages.currentPage().getParameters().get('Keyword') != null){
            Keyword = ApexPages.currentPage().getParameters().get('Keyword');
            System.debug('?????Keyword'+Keyword);
        }
        else{
            System.debug('?????Keyword'+Keyword);
            Keyword = '';
        }
        if(ApexPages.currentPage().getParameters().get('City') != null && ApexPages.currentPage().getParameters().get('City') != 'undefined'){
            City = ApexPages.currentPage().getParameters().get('City');
        }
        else{
            City = '';
        }
        if(ApexPages.currentPage().getParameters().get('ZipCode') != null){
            ZipCode = ApexPages.currentPage().getParameters().get('ZipCode');
        }
        else{
            ZipCode = '';
        }
        if(ApexPages.currentPage().getParameters().get('NoOfUnits') != null){
            NoOfUnits = ApexPages.currentPage().getParameters().get('NoOfUnits');
        }
        else{
            NoOfUnits = '';
        }
        if(ApexPages.currentPage().getParameters().get('NoOfUnitsTo') != null){
            NoOfUnitsTo = ApexPages.currentPage().getParameters().get('NoOfUnitsTo');
        }
        else{
            NoOfUnitsTo = '';
        }
        if(ApexPages.currentPage().getParameters().get('YearBuilt') != null){
            YearBuilt = ApexPages.currentPage().getParameters().get('YearBuilt');
        }
        else{
            YearBuilt = '';
        }
        if(ApexPages.currentPage().getParameters().get('YearBuiltTo') != null){
            YearBuiltTo = ApexPages.currentPage().getParameters().get('YearBuiltTo');
        }
        else{
            YearBuiltTo = '';
        }
        if(ApexPages.currentPage().getParameters().get('Zoning') != null){
            Zoning = ApexPages.currentPage().getParameters().get('Zoning');
        }
        else{
            Zoning = '';
        }
        if(ApexPages.currentPage().getParameters().get('BuildingRSF') != null){
            BuildingRSF = ApexPages.currentPage().getParameters().get('BuildingRSF');
        }
        else{
            BuildingRSF = '';
        }
        if(ApexPages.currentPage().getParameters().get('BuildingRSFTo') != null){
            BuildingRSFTo = ApexPages.currentPage().getParameters().get('BuildingRSFTo');
        }
        else{
            BuildingRSFTo = '';
        }
        if(ApexPages.currentPage().getParameters().get('Status') != null){
            Status = ApexPages.currentPage().getParameters().get('Status');
        }
        else{
            Status = '';
        }
        if(ApexPages.currentPage().getParameters().get('AttemptedDate') != null){
            AttemptedDate = ApexPages.currentPage().getParameters().get('AttemptedDate');
        }
        else{
            AttemptedDate = '';
        }
        if(ApexPages.currentPage().getParameters().get('AttemptedDateTo') != null){
            AttemptedDateTo = ApexPages.currentPage().getParameters().get('AttemptedDateTo');
        }
        else{
            AttemptedDateTo = '';
        }
        if(ApexPages.currentPage().getParameters().get('LastContactDate') != null){
            LastContactDate = ApexPages.currentPage().getParameters().get('LastContactDate');
        }
        else{
            LastContactDate = '';
        }
        if(ApexPages.currentPage().getParameters().get('LastContactDateTo') != null){
            LastContactDateTo = ApexPages.currentPage().getParameters().get('LastContactDateTo');
        }
        else{
            LastContactDateTo = '';
        }
        if(ApexPages.currentPage().getParameters().get('NoOfPropertyOwned') != null){
            NoOfPropertyOwned = ApexPages.currentPage().getParameters().get('NoOfPropertyOwned');
        }
        else{
            NoOfPropertyOwned = '';
        }
        if(ApexPages.currentPage().getParameters().get('NoOfPropertyOwnedTo') != null){
            NoOfPropertyOwnedTo = ApexPages.currentPage().getParameters().get('NoOfPropertyOwnedTo');
        }
        else{
            NoOfPropertyOwnedTo = '';
        }
        if(ApexPages.currentPage().getParameters().get('DateAcquired') != null){
            DateAcquired = ApexPages.currentPage().getParameters().get('DateAcquire');
        }
        else{
            DateAcquired = '';
        }
        if(ApexPages.currentPage().getParameters().get('DateAcquiredTo') != null){
            DateAcquiredTo = ApexPages.currentPage().getParameters().get('DateAcquiredTo');
        }
        else{
            DateAcquiredTo = '';
        }
        if(ApexPages.currentPage().getParameters().get('NoOfMonthsOwned') != null){
            NoOfMonthsOwned = ApexPages.currentPage().getParameters().get('NoOfMonthsOwned');
        }
        else{
            NoOfMonthsOwned = '';
        }
        if(ApexPages.currentPage().getParameters().get('Market') != null){
            Market = ApexPages.currentPage().getParameters().get('Market');
        }
        else{
            Market = '';
        }
        if(ApexPages.currentPage().getParameters().get('Neighborhood') != null){
            Neighborhood = ApexPages.currentPage().getParameters().get('Neighborhood');
        }
        else{
            Neighborhood = '';
        }
        if(ApexPages.currentPage().getParameters().get('pageNo') != null){
            pageNo = ApexPages.currentPage().getParameters().get('pageNo');
        }
        else{
            pageNo = '';
        }
        if(ApexPages.currentPage().getParameters().get('phone') != 'false'){
            phone = true;
        }
        else{
            phone = false;
        }
        if(ApexPages.currentPage().getParameters().get('spanish') == 'Spanish'){
            spanish = 'Spanish';
        }
        else if(ApexPages.currentPage().getParameters().get('spanish') == 'English' || ApexPages.currentPage().getParameters().get('spanish') == 'All'){
            spanish = 'English';
        }
        else{
            //spanish = 'All';
            spanish = '';
        }
        if(ApexPages.currentPage().getParameters().get('beach') != 'false'){
            beach = true;
        }
        else{
            beach = false;
        }
        
        if(ApexPages.currentPage().getParameters().get('gbdCheck') != null){
            gbdCheck = ApexPages.currentPage().getParameters().get('gbdCheck');
        }
        else{
            gbdCheck = '';
        }
        
        if(ApexPages.currentPage().getParameters().get('likelyCheck') != 'false'){
            likelyCheck = true;
        }
        else{
            likelyCheck = false;
        }
        
        if(ApexPages.currentPage().getParameters().get('sorfFieldName') != null){
            sorfFieldName = ApexPages.currentPage().getParameters().get('sorfFieldName');
        }
        else{
            sorfFieldName = '';
        }
        if(ApexPages.currentPage().getParameters().get('sortType') != null){
            sortType = ApexPages.currentPage().getParameters().get('sortType');
        }
        else{
            sortType = '';
        }
        if(ApexPages.currentPage().getParameters().get('BuyerLocation') != null){
            BuyerLocation = ApexPages.currentPage().getParameters().get('BuyerLocation');
        }
        else{
            BuyerLocation = '';
        }
        if(ApexPages.currentPage().getParameters().get('PotentialMotivation') != null){
            PotentialMotivation = ApexPages.currentPage().getParameters().get('PotentialMotivation');
        }
        else{
            PotentialMotivation = '';
        }
        if(ApexPages.currentPage().getParameters().get('Lookingfor') != null){
            Lookingfor = ApexPages.currentPage().getParameters().get('Lookingfor');
        }
        else{
            Lookingfor = '';
        }
        csv= true;
        WrapperPropInfo w = new WrapperPropInfo();
        w.Keyword = Keyword; 
        w.City = City;
        w.ZipCode = ZipCode; 
        w.NoOfUnits = NoOfUnits; 
        w.NoOfUnitsTo = NoOfUnitsTo;  
        w.YearBuilt = YearBuilt;
        w.YearBuiltTo = YearBuiltTo; 
        w.Zoning = Zoning;
        w.BuildingRSF = BuildingRSF; 
        w.BuildingRSFTo = BuildingRSFTo;
        w.Status = Status;
        w.AttemptedDate = AttemptedDate; 
        w.AttemptedDateTo = AttemptedDateTo;
        w.DateAcquired = DateAcquired;
        w.DateAcquiredTo = DateAcquiredTo;
        w.LastContactDate = LastContactDate;
        w.LastContactDateTo = LastContactDateTo; 
        w.NoOfPropertyOwned = NoOfPropertyOwned;
        w.NoOfPropertyOwnedTo = NoOfPropertyOwnedTo;  
        w.NoOfMonthsOwned = NoOfMonthsOwned;
        w.Market = Market;
        w.Neighborhood = Neighborhood;
        w.pageNo = pageNo;
        w.phone = phone;
        w.spanish = spanish;
        w.beach = beach;
        w.gbdCheck = gbdCheck;
        w.likelyCheck = likelyCheck;
        w.sorfFieldName = sorfFieldName;
        w.sortType = sortType;
        w.BuyerLocation = BuyerLocation;
        w.PotentialMotivation = PotentialMotivation;
        w.Lookingfor = Lookingfor;
        w.csv = csv;
        System.debug('?????wwww'+w);
        System.debug('?????wwww'+JSON.serialize(w));
        MasterPropertySearchPageController.WrapperPropInfo wpi = new MasterPropertySearchPageController.WrapperPropInfo(JSON.serialize(w));
        propertyList = MasterPropertySearchPageController.GetCSVInfos(wpi);
        System.debug('propertyList'+propertyList);
		Integer count = 0; 
        propertyList1 = new List<List<Property__c>>();
        propertyList2 = new  List<Property__C>();
        for(Property__c p : propertyList){
            if(count == 999){
                System.debug('count in if'+count);
                count = 0;
                propertyList1.add(propertyList2);
                System.debug('propertyList1'+propertyList1);
                propertyList2 = new  List<Property__C>();
                System.debug('propertyList2'+propertyList2);
            }
            propertyList2.add(p);
            count += 1;
            System.debug('count'+count);
        }
        if(propertyList1.size() > 0){
            
        }
        else{
             propertyList1.add(propertyList2);
        }
        /* public List<Property__C> propertyList {get; set;}
    public List<List<Property__C>> propertyList1 {get; set;}
    public List<Property__C> propertyList2 {get; set;}
         * cs1 = new List<List<Account>>(); 
    cs = [Select id, Name from Account limit 1000]; //new List<Account>();
    cs2 = [Select id, Name from Account limit 1000];
    System.debug('cs2'+cs2);
    cs1.add(new list<Account>(cs2));
    System.debug('cs1'+cs1);
    cs1.add(new list<Account>(cs));*/
        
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
    }
    
}