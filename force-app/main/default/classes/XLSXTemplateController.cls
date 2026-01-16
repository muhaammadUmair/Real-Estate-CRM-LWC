public class XLSXTemplateController 
{
    public String xmlHeader {get; set;}
    public List<String> textList {get; set;}
    public List<exportWrapper> exportData {get; set;}
    //Create a globel variable for increment in income data in the for loop.
    public integer a=0;
    //start XLSXTemplateController
    public XLSXTemplateController()
     {
        xmlHeader = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>';
        //String serializeTextList = ApexPages.currentPage().getParameters().get('textList');
        String oppID = ApexPages.currentPage().getParameters().get('oppID');
        //inatilize exportData 
        exportData = new List<exportWrapper>();
        //collect data from expenses , incomes , rentrolls and rent copmareables 
        List<Property_Expense__c> expenses = [Select Category__c,Amount__c from Property_Expense__c where Opportunity__c =:oppID];
        List<Property_Other_Income__c> incomes = [Select Category__c,Amount__c from Property_Other_Income__c where Opportunity__c =:oppID];
        List<Propety_Units__c> rentRolls = [Select Property_Unit__c,Unit_Type__c,Current_Rent__c from Propety_Units__c where Opportunity__c =:oppID];
        List<Meeting_Rent_Comparable__c> rentComps = [Select Mailing_Address__c,Unit_Type__c,Rent__c from Meeting_Rent_Comparable__c where Opportunity__c =:oppID];
        //This condation verify if any record of these four is empty at least one value must true.
        if(expenses.size()>0 || incomes.size()>0 || rentRolls.size()>0 || rentComps.size()>0)
        {
            // Integer length=expenses.Size()+incomes.Size()+rentRolls.size()+rentComps.size(); 
            //create an array to find the largest value among these 4 on size bases to execute the loop.
            Integer[] lengthArray = new List<Integer> { expenses.Size(),incomes.Size(),rentRolls.size(),rentComps.size() };
            lengthArray.sort();
            Integer length = lengthArray[3];
            length=length+incomes.Size();
            //This For loop itterate till the maximum value of the record.
            For(Integer  i = 0; i < length; i++)
            {   
                //Create new exportWrapper for data organize .
                exportWrapper tempWrapper = new exportWrapper();
                //This condation works if expence data exists and expence size greater the loop current iteration
                if(expenses != null && expenses.size()>i)
                {
                    tempWrapper.PLName =  expenses[i].Category__c.replaceAll('[^a-zA-Z0-9\\s+]', '&#38;');
                    tempWrapper.Amount =  String.valueOf(expenses[i].Amount__c);
                    tempWrapper.Month =  '';
                    tempWrapper.Year =  '';
                }
                //In case if expenses are null .
                if(expenses == null && expenses.size()>i)
                {
                    tempWrapper.PLName =  '';
                    tempWrapper.Amount =  '';
                    tempWrapper.Month =  '';
                    tempWrapper.Year =  '';
                }
                //Expenses and Incomes have the same variables so in this condation if expence loops not work then 
                // This loops work and iterate from the next itteration of the loop.
                if(incomes != null && expenses.size()<=i && expenses.size()+incomes.Size()>i)
                {
                    tempWrapper.PLName = incomes[a].Category__c.replaceAll('[^a-zA-Z0-9\\s+]', '&#38;');
                    tempWrapper.Amount = String.valueOf(incomes[a].Amount__c);
                    tempWrapper.Month =  '';
                    tempWrapper.Year =  '';
                    a++;
                }
                if(incomes == null && incomes.size()>i)
                  {
                    //  tempWrapper.DataFor =  'income';
                      tempWrapper.PLName =  '';
                      tempWrapper.Amount =  '';
                      tempWrapper.Month =  '';
                      tempWrapper.Year =  '';}
                //Logics for rentRoll records
                 if(rentRolls != null && rentRolls.size()>i)
                {
                    tempWrapper.UnitNo =  rentRolls[i].Property_Unit__c;
                    tempWrapper.UnitTypeRR = rentRolls[i].Unit_Type__c;
                    tempWrapper.CurrentRent = String.valueOf(rentRolls[i].Current_Rent__c);
                }
                if(rentRolls == null)
                {
                    tempWrapper.UnitNo =  '';
                    tempWrapper.UnitTypeRR =  '';
                    tempWrapper.CurrentRent =  '';
                }
                //Same logics for Rent Compareables as expenses .
                 if(rentComps!= null && rentComps.size()>i)
                 {
                     tempWrapper.Address =  rentComps[i].Mailing_Address__c;
                     tempWrapper.UnitTypeRC = rentComps[i].Unit_Type__c;
                     tempWrapper.Rent = String.valueOf(rentComps[i].Rent__c);
                 }
                if(rentComps == null)
                {
                    tempWrapper.Address =  '';
                    tempWrapper.UnitTypeRC =  '';
                    tempWrapper.Rent =  '';
                }
                //Data send to the exportData in an tempWrapper and tempWrapper creates in each iteration of the loop.
                    exportData.add(tempWrapper);
             }
            //End of the For Loop.
            // system.debug('verifyafterloop>>>>>>>>>>'+exportData);
    }
    //End of parent If condaton .
    //In Case if we have 0 Length then this part works
    else
        {
            exportWrapper tempWrapper = new exportWrapper();
            tempWrapper.PLName =  '';
            tempWrapper.Amount =  '';
            tempWrapper.Month =  '';
            tempWrapper.Year =  '';
            tempWrapper.UnitNo =  '';
            tempWrapper.UnitTypeRR =  '';
            tempWrapper.CurrentRent =  '';
            tempWrapper.Address =  '';
            tempWrapper.UnitTypeRC =  '';
            tempWrapper.Rent =  '';
            exportData.add(tempWrapper);
        }
 }
    //Enb XLSXTemplateController
    //Create exportWrapper public in which All the fields Created with types. 
    public class exportWrapper
    {
        public string DataFor{get; set;} 
        public string PLName{get; set;} 
        public string Amount{get; set;}
        public string Month{get; set;}
        public string Year{get; set;}
        public string UnitNo{get; set;}
        public string UnitTypeRR {get; set;}
        public string CurrentRent{get; set;}
        public string UnitTypeRR2 {get; set;}
        public string ProForma{get; set;}
        public string Address{get; set;}
        public string UnitTypeRC {get; set;}
        public string Rent{get; set;}
        public string FromPlatform{get; set;}
        public string CurrentLoanBalance{get; set;}
        public string CurrentYearlyPayment{get; set;}
        public string GeneralNotes{get; set;}
        public exportWrapper(){}
    }
}
//End XLSXTemplateController