public with sharing class RecentContactsMapAuraService {

	/*@AuraEnabled(cacheable=true)
	public static List<ViewModel> getRecentContacts() {
        List<Property__c> pro = new List<Property__c>();
        pro = [Select id,name,Title_Owner__c,Reonomy_GeoLocation__Latitude__s,Reonomy_GeoLocation__Longitude__s,Title_GeoLocation__Latitude__s,Title_GeoLocation__Longitude__s from Property__c where Reonomy_GeoLocation__Latitude__s != null AND Reonomy_GeoLocation__Longitude__s != null];
		

		List<ViewModel> vm = new List<ViewModel>();
		for(Property__c p : pro) {
			ViewModel m = new ViewModel();
			m.record = p;
			m.lat = String.valueOf(p.Reonomy_GeoLocation__Latitude__s);
			m.lng = String.valueOf(p.Reonomy_GeoLocation__Longitude__s);
			System.debug('lat: ' + p.Reonomy_GeoLocation__Latitude__s + ' lng: ' + p.Reonomy_GeoLocation__Longitude__s);
			vm.add(m);
		}

		return vm;
	}*/

	@AuraEnabled(cacheable=true)
	public static List<MapViewModel> getPropertiesLocation(List<Owner> pros) {
        

		List<MapViewModel> vm = new List<MapViewModel>();
		for(Owner p : pros) {
			MapViewModel m = new MapViewModel();
			MapViewModel.RecordModel rm = new MapViewModel.RecordModel();
			rm.Id = p.PropertyID;//p.ID.split('-')[0];
			rm.Name= p.PropertyName;
            rm.ownerId = p.OwnerId;
             rm.StageName ='';
			rm.iconName = 'marker-icon-green.png';
			rm.statusCode = 1;
			rm.oppId ='';
			if(p.status == 'Follow up'){
				rm.iconName = 'marker-icon-red.png';
				rm.statusCode = 3;
			}
			if(p.status == 'Meaningful Discussion'){
				rm.iconName = 'marker-icon-gold.png';
				rm.statusCode = 5;
			}
			if(p.status == 'Left Message'){
				rm.iconName = 'marker-icon-blue.png';
				rm.statusCode = 2;
			}
			if(p.status == 'Unreachable w/ Provided Info'){
				rm.iconName = 'marker-icon-black.png';
				rm.statusCode = 4;
			}
			
			m.lat = '';
			m.lng = '';
			if(p.RLatitude != null && p.RLongitude != null &&
			   p.RLatitude != '' && p.RLongitude != ''){
					
					m.lat = String.valueOf(p.RLatitude);
					m.lng = String.valueOf(p.RLongitude);
			   }
			else if(p.TLongitude != null && p.TLatitude != null &&
			p.TLongitude != '' && p.TLatitude != ''){
					m.lat = String.valueOf(p.TLatitude);
					m.lng = String.valueOf(p.TLongitude);
			}
			m.record = rm;//p;
			
			System.debug('lat: ' + p.TLatitude + ' lng: ' + p.TLongitude);
			if(m.lat != '' && m.lng != ''){
				vm.add(m);
			}
			
		}
        
		return vm;
	}
    
    @AuraEnabled(cacheable=true)
	public static List<MapViewModel> getPropertiesLocationforOpp(List<Opportunity> pros) {
        

		List<MapViewModel> vm = new List<MapViewModel>();
		for(Opportunity p : pros) {
			MapViewModel m = new MapViewModel();
			MapViewModel.RecordModel rm = new MapViewModel.RecordModel();
			rm.Id = p.Property__c;//p.ID.split('-')[0];
			rm.Name= p.Property__r.Name;
            rm.ownerId = p.AccountId;//p.OwnerId;
			rm.iconName = 'marker-icon-gold.png';
            rm.StageName =p.StageName;
			rm.statusCode = 1;
			rm.oppId = p.id;
            System.debug('p.StageName '+p.StageName);
			if(p.StageName == 'First Meeting'){
				rm.iconName = 'marker-icon-blue.png';
				rm.statusCode = 3;
			}
			if(p.StageName == 'Market Analysis'){
				rm.iconName = 'marker-icon-orange.png';
				rm.statusCode = 5;
			}
			if(p.StageName == 'Listed'){
				rm.iconName = 'marker-icon-red.png';
				rm.statusCode = 2;
			}
			if(p.StageName == 'IN ESCROW'){
				rm.iconName = 'marker-icon-black.png';
				rm.statusCode = 4;
			}
            System.debug('rm.iconName '+rm.iconName);
            System.debug('rm.statusCode '+rm.statusCode);
			System.debug('p.Property__c '+p.Property__c);
			m.lat = '';
			m.lng = '';
            if(p.Property__c != null){
                if(p.Property__r.Reonomy_GeoLocation__Latitude__s != null && p.Property__r.Reonomy_GeoLocation__Longitude__s != null){
                    
                    m.lat = String.valueOf(p.Property__r.Reonomy_GeoLocation__Latitude__s);
                    m.lng = String.valueOf(p.Property__r.Reonomy_GeoLocation__Longitude__s);
                }
                else if(p.Property__r.Title_Geolocation__Longitude__s != null && p.Property__r.Title_Geolocation__Latitude__s != null){
                    m.lat = String.valueOf(p.Property__r.Title_Geolocation__Latitude__s);
                    m.lng = String.valueOf(p.Property__r.Title_Geolocation__Longitude__s);
                }
            }
			
			m.record = rm;
			if(m.lat != '' && m.lng != ''){
				vm.add(m);
			}
			
		}
        
		return vm;
	}

	/*public class ViewModel {
		@AuraEnabled
		public Owner Orecord {get;set;}
		@AuraEnabled
		public Property__c record {get;set;}
		
		@AuraEnabled
		public String lat {get;set;}
		@AuraEnabled
		public String lng {get;set;}
		@AuraEnabled
		public iConViewModel iCon {get;set;}
	}
	public class iConViewModel {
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
}