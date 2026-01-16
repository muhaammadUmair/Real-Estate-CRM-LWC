public class Owner implements Comparable{
    @AuraEnabled public string ID {get;set;}
    @AuraEnabled public decimal index {get;set;}
        @AuraEnabled public string PrimaryOwnerName {get;set;}
        @AuraEnabled public string PrimaryOwnerURL  {get;set;}
        @AuraEnabled public string PrimaryOwnerNameCommunity {get;set;}
        @AuraEnabled public string PrimaryOwnerURLCommunity  {get;set;}
        @AuraEnabled public Id OwnerId              {get;set;}
        @AuraEnabled public String PropertyId       {get;set;}
        @AuraEnabled public String PropertyName     {get;set;}
        @AuraEnabled public String PropertyNameURL  {get;set;}
        @AuraEnabled public String PropertyNameURLCommunity  {get;set;}
        @AuraEnabled public string status           {get;set;}
        @AuraEnabled public string gbdstatus        {get;set;}
        @AuraEnabled public string isPrimary        {get;set;}
        @AuraEnabled public string LastContacted    {get;set;}
        @AuraEnabled public string Notes            {get;set;}
        @AuraEnabled public string NoOfUnits        {get;set;}
        @AuraEnabled public string NoPropinresult   {get;set;}
        @AuraEnabled public string NoPropinOwned    {get;set;}
        @AuraEnabled public string PhoneNumber      {get;set;}
        @AuraEnabled public string EmptyCol         {get;set;}
        @AuraEnabled public string Addressnumber    {get;set;}
        @AuraEnabled public string StreetPrefix     {get;set;}
        @AuraEnabled public string Street   		{get;set;}
    	@AuraEnabled public string City    			{get;set;}
    	@AuraEnabled public string State      		{get;set;}
    	@AuraEnabled public string Zip         		{get;set;}
    	@AuraEnabled public string RLongitude       {get;set;}
    	@AuraEnabled public string RLatitude        {get;set;}
    	@AuraEnabled public string TLongitude       {get;set;}	
    	@AuraEnabled public string TLatitude        {get;set;}
    	@AuraEnabled public string LikelyToSell     {get;set;}
    	@AuraEnabled public Datetime AttemptDate      {get;set;}
    	public String sortFieldNumer       			{get;set;}
    	public String sortType       				{get;set;}
        public owner(){}
        public Owner(decimal index,string id, string oname, Id oid, string pid, string pname, string sts,string gbdsts,string isPr, string Cdate, String nts, string units, string Nprop, string phone, string nopropinowned,string addressno , string streetpre,string street,string city,string state,string zip){
            index = index;
            ID = id;
            PrimaryOwnerName = oname;
            OwnerId = oid;
            PropertyId = pid;
            PropertyName = pname;
            status = sts;
            gbdstatus = gbdsts;
            isPrimary =isPr;
            LastContacted = Cdate;
            Notes = nts;
            NoOfUnits = units;
            NoPropinresult = Nprop;
            PhoneNumber = phone;
            EmptyCol = '';
            NoPropinOwned = nopropinowned;
            Addressnumber = addressno;
            StreetPrefix = streetpre;
            Street = Street;
            City = City;
            State = State;
            Zip = Zip;
         }
        public Integer compareTo(Object compareTo) {
            Owner compareToOwn = (Owner)compareTo;
            if(sortFieldNumer == 'LastContacted'){
                if (LastContacted == compareToOwn.LastContacted) return 0;
                if(sortType == 'asc'){if (LastContacted > compareToOwn.LastContacted) return 1;
                }
                if(sortType == 'desc'){if (LastContacted < compareToOwn.LastContacted) return 1;
                }
            }else if(sortFieldNumer == 'NoOfUnits'){
                if ( (NoOfUnits != '-'? Integer.ValueOf( NoOfUnits ): 0 ) == (compareToOwn.NoOfUnits != '-'? Integer.ValueOf ( compareToOwn.NoOfUnits ): 0  )  ) return 0;
                if(sortType == 'asc'){if ((NoOfUnits != '-'? Integer.ValueOf( NoOfUnits ): 0 ) > (compareToOwn.NoOfUnits != '-'? Integer.ValueOf ( compareToOwn.NoOfUnits ): 0 )) return 1;
                }
                if(sortType == 'desc'){if ((NoOfUnits != '-'? Integer.ValueOf( NoOfUnits ): 0 ) < (compareToOwn.NoOfUnits != '-'? Integer.ValueOf ( compareToOwn.NoOfUnits ): 0 )) return 1;
                }
            }else if(sortFieldNumer == 'NoPropinOwned'){
                if ((NoPropinOwned  != '-'? Integer.ValueOf( NoPropinOwned  ): 0 )== (compareToOwn.NoPropinOwned  != '-'? Integer.ValueOf( compareToOwn.NoPropinOwned  ): 0 )) return 0;
                if(sortType == 'asc'){if ((NoPropinOwned  != '-'? Integer.ValueOf( NoPropinOwned  ): 0 ) > (compareToOwn.NoPropinOwned  != '-'? Integer.ValueOf( compareToOwn.NoPropinOwned  ): 0 )) return 1;
                }
                if(sortType == 'desc'){if ((NoPropinOwned  != '-'? Integer.ValueOf( NoPropinOwned  ): 0 )< (compareToOwn.NoPropinOwned  != '-'? Integer.ValueOf( compareToOwn.NoPropinOwned  ): 0 )) return 1;
                }
            }
            
            
            return -1;        
        }
}