public class MapViewModel {
    @AuraEnabled
    public RecordModel record {get;set;}
    
    @AuraEnabled
    public String lat {get;set;}
    @AuraEnabled
    public String lng {get;set;}
    //@AuraEnabled
    //public iConViewModel iCon {get;set;}
    public MapViewModel() {

    }
    /*public class iConViewModel {
		@AuraEnabled
		public String iconUrl {get;set;}//'my-icon.png',
		@AuraEnabled
		public List<Integer> iconSize {get;set;}//[38, 95],
		@AuraEnabled
		public List<Integer> iconAnchor {get;set;}//[22, 94],
		@AuraEnabled
		public List<Integer> popupAnchor {get;set;}//[-3, -76],
		@AuraEnabled
		public String shadowUrl {get;set;}//'my-icon-shadow.png',
		@AuraEnabled
		public List<Integer> shadowSize {get;set;}//[68, 95],
		@AuraEnabled
		public List<Integer> shadowAnchor {get;set;}//[22, 94]
		
	}*/
	public class RecordModel{
		@AuraEnabled
		public String Id {get;set;}
		@AuraEnabled
		public String Name {get;set;}
        @AuraEnabled
		public String ownerId {get;set;}
    	@AuraEnabled
		public String iconName {get;set;}
    	@AuraEnabled
		public integer statusCode {get;set;}
        @AuraEnabled
		public String StageName {get;set;}
		@AuraEnabled
		public String oppId {get;set;}
    	public RecordModel(){
			
		}
	} 
}