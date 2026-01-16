public class PropertySalesController{
    public static Map<Date, decimal> SaleMap {get;set;}
    
    public static Sale__c FindMaxSaleRecord(string PropertyId)
    {
        try{
            SaleMap = new Map<Date, decimal>();
            
            List<AggregateResult> Arr = [SELECT count(Id), Property__r.Name, MAX(Sale_Date__c)Maxdate
                FROM Sale__C where Property__c = :PropertyId
                GROUP by Property__r.Name 
                order by Property__r.Name ];
            
            string sMaxDate = String.ValueOf(arr[0].get('Maxdate'));
            Date MaxDate = Date.Valueof(sMaxDate);
            Sale__c Sale = [Select id, Sale_Amount__c, Sale_Date__c from Sale__c where Property__c =: PropertyId
                                    AND Sale_Date__c = :MaxDate limit 1 ];
            system.debug(Sale + ' ??? Sale ???');
            if(Sale.Sale_Amount__c != null){
                SaleMap.put(Sale.Sale_Date__c , Sale.Sale_Amount__c);
            
            }else{
                SaleMap.put(Sale.Sale_Date__c , 0.0);
            
            }
            system.debug(SaleMap + 'SaleMap???');
            return Sale;

        }catch(Exception e){}
        return null;
    }
    
}