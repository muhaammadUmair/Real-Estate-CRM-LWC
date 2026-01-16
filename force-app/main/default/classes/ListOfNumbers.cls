public class ListOfNumbers{

    public String currentRecordId {get;set;}
    public Account acc{get;set;}
    public ListOfNumbers(ApexPages.StandardController controller) {
        
    }
    public String str = '';
    List<String> temp = new List<String>();
    public Map<integer, String> res = new Map<integer, String>();
    public void OnPageLoad(){
        currentRecordId  = ApexPages.CurrentPage().getparameters().get('id');
        acc = [select id ,name, List_of_Numbers__c, Phone from Account where id =: currentRecordId ];
        
        System.debug(' ============== ListOfNumbers OnPageLoad -=========' + currentRecordId); 
        splitNumbers();
        
    }
    public Map<integer, String> getres(){
        return res;
    }
    public String getstr(){
        return str;
    }
    public Map<integer, String> splitNumbers(){
        str = acc.List_of_Numbers__c;
        if(str != null && str != ''){
            temp = str.split(',');
            integer i=0;
            for(String s: temp){
                if(s.length() == 10){
                    res.put(i,'(' + s.substring(0,3) + ') ' + s.substring(3,6) + '-'+ s.substring(6,10));
                }else{
                    res.put(i,s);
                }
                i++;
            }
        }
        return res;
    }
    
    public void valueupdate(){
        string x=Apexpages.currentPage().getParameters().get('valFromVf');
        string ph = temp[Integer.ValueOf(x)];
        if(acc.phone != null && acc.phone != ''){
            String TempPhone = acc.phone;
            acc.phone = ph;
            ph = TempPhone ;
            update acc;
        }else if(acc.phone != ph){
            acc.phone = ph;
            update acc;
        }
        //InptAnnvol = test.format();
    
    }
    public PageReference reFreshPage(){
        PageReference acctPage = new ApexPages.StandardController(acc).view();
        acctPage.setRedirect(true);
        //acctPage.setRedirectCode(301);
        return acctPage;
        
    }
    
}