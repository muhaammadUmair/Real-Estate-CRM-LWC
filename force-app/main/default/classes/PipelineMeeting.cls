public class PipelineMeeting {
	@AuraEnabled public string recordId {get;set;}
    @AuraEnabled public string propertyId {get;set;}
    @AuraEnabled public string ownerId {get;set;}
    @AuraEnabled public string oownerAddress {get;set;}
    @AuraEnabled public string oownerFirstName {get;set;}
    @AuraEnabled public string oownerLastName {get;set;}
    @AuraEnabled public string directorid {get;set;}
    @AuraEnabled public string meetingNotes {get;set;}
    @AuraEnabled public string coAgent {get;set;}
    @AuraEnabled public string startDates {get;set;}
    @AuraEnabled public string endDates {get;set;}
    @AuraEnabled public string meetingType {get;set;}
    @AuraEnabled public string meetingProbability {get;set;}
    @AuraEnabled public string meetingStatus {get;set;}
    @AuraEnabled public string meetingLocation {get;set;}
    @AuraEnabled public string meetingAddress {get;set;}
    @AuraEnabled public string meetingStreet {get;set;}
    @AuraEnabled public string meetingCity {get;set;}
    @AuraEnabled public string meetingCountry {get;set;}
    @AuraEnabled public string meetingProvince {get;set;}
    @AuraEnabled public string meetingZip {get;set;}
    @AuraEnabled public string phone {get;set;}
    @AuraEnabled public List<Property> PropertyList {get;set;}
    @AuraEnabled public List<PropertyOtherIncome> PropertyOtherIncomeList {get;set;}
    @AuraEnabled public List<PropertyIncomeExpenses> PropertyIncomeExpenses    {get;set;}
    @AuraEnabled public List<PropertyExpense> PropertyExpense {get;set;}
    
    
    public class Property{
        @AuraEnabled public string id {get;set;}
    	@AuraEnabled public decimal estimatedValue {get;set;}
    	@AuraEnabled public decimal feeValue {get;set;}
        @AuraEnabled public List<Unit> UnitList    {get;set;}
        @AuraEnabled public List<PropertyOtherIncome> PropertyOtherIncomeList {get;set;}
  		@AuraEnabled public List<PropertyIncomeExpenses> PropertyIncomeExpenses    {get;set;}
    	@AuraEnabled public List<PropertyExpense> PropertyExpense {get;set;}
        public Property
            (string propertyid,
             decimal estimatedValue,
             decimal feeValue
            )
        {
            propertyid = propertyid;
            estimatedValue = estimatedValue;
            feeValue = feeValue;
        }
    }
    public class Unit{
        @AuraEnabled public string numberUnity {get;set;}
    	@AuraEnabled public string type {get;set;}
    	@AuraEnabled public decimal currentRent {get;set;}
        @AuraEnabled public decimal squareFootage {get;set;}
    	@AuraEnabled public string status {get;set;}
    	@AuraEnabled public string condition {get;set;}
        @AuraEnabled public Date moveInDate {get;set;}
    	@AuraEnabled public decimal marketRent {get;set;}
        public Unit
            (string numberUnity,
             string type,
             decimal currentRent,
             decimal squareFootage,
             string status,
             string condition,
             Date moveInDate,
             decimal marketRent
            )
        {
            numberUnity = numberUnity;
            type = type;
            currentRent = currentRent;
            squareFootage = squareFootage;
            status = status;
            condition = condition;
            moveInDate = moveInDate;
            marketRent = marketRent;
        }
    }
    public class PropertyOtherIncome{
        @AuraEnabled public decimal amount {get;set;}
    	@AuraEnabled public string category {get;set;}
        public PropertyOtherIncome(decimal amount,string category){
            amount = amount;
            category = category;
        }
    }
    public class PropertyIncomeExpenses{
        @AuraEnabled public string TimePeriodforAll {get;set;}
        @AuraEnabled public string IncomeExpensesNotes {get;set;}
        @AuraEnabled public string Utilities {get;set;}
        @AuraEnabled public string Insurance {get;set;}
        @AuraEnabled public string Landscaping {get;set;}
        @AuraEnabled public string PestControl {get;set;}
        @AuraEnabled public string RM {get;set;}
        @AuraEnabled public string OnSiteMgmt {get;set;}
        @AuraEnabled public string OffSiteMgmt {get;set;}
        @AuraEnabled public decimal LoanBalance {get;set;}
        @AuraEnabled public decimal Yearlypayment {get;set;}
        @AuraEnabled public decimal CurrentTaxes {get;set;}
        public PropertyIncomeExpenses
        (
            string TimePeriodforAll,
            string IncomeExpensesNotes,
            string Utilities,
            string Insurance,
            string Landscaping,
            string PestControl,
            string RM,
            string OnSiteMgmt,
            string OffSiteMgmt,
            decimal LoanBalance,
            decimal Yearlypayment,
            decimal CurrentTaxes
        ){
          TimePeriodforAll = TimePeriodforAll;
            IncomeExpensesNotes=IncomeExpensesNotes;
            Utilities =Utilities;
            Insurance=Insurance;
            Landscaping=Landscaping;
            PestControl=PestControl;
            RM=RM;
            OnSiteMgmt=OnSiteMgmt;
            OffSiteMgmt=OffSiteMgmt;
            LoanBalance=LoanBalance;
            Yearlypayment=Yearlypayment;
            CurrentTaxes=CurrentTaxes;
        }
    }
    public class PropertyExpense{
        @AuraEnabled public decimal amount {get;set;}
    	@AuraEnabled public string category {get;set;}
        public PropertyExpense(decimal amount,string category){
            amount = amount;
            category = category;
        }
    }
    public PipelineMeeting(
         string recordId,
         string propertyId,
         string ownerId,
         string oownerAddress,
         string oownerFirstName,
         string oownerLastName,
         string directorid,
         string meetingNotes,
         string coAgent,
         string startDates,
         string endDates,
         string meetingType,
         string meetingProbability,     
         string meetingStatus,
         string meetingLocation, 
         string meetingAddress, 
         string meetingStreet, 
         string meetingCity, 
         string meetingCountry,
         string meetingProvince,
         string meetingZip, 
         string phone
    )
    {
         recordId = recordId;
         propertyId = propertyId;
         ownerId= ownerId;
         oownerAddress= oownerAddress;
         oownerFirstName= oownerFirstName;
         oownerLastName= oownerLastName;
         directorid= directorid;
         meetingNotes= meetingNotes;
         coAgent = coAgent;
         startDates= startDates;
         endDates= endDates;
         meetingType= meetingType;
         meetingProbability = meetingProbability;     
         meetingStatus = meetingStatus;
         meetingLocation = meetingLocation; 
         meetingAddress = meetingAddress;
         meetingStreet= meetingStreet;
         meetingCity= meetingCity;
         meetingCountry= meetingCountry;
         meetingProvince =  meetingProvince;
         meetingZip =  meetingZip;
         phone =  phone;
        
    }
}