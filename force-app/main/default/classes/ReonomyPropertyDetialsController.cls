global with sharing class ReonomyPropertyDetialsController {

    global static PropertyDetailJSON2Apex propertyDetail;
    global static ReonomyPropertyIdJSON2Apex reonomypropertyid;
    global static List<OwnerJSON2Apex> ownerDetail;
    global static MortgagesJSON2Apex mortgagesDetail;
    global static SalesJSON2Apex salesDetail;
    global static TaxesJSON2Apex taxesDetail;
    global static Account ownerSaleforce;
    global static Mortgage__c mortgageSaleforce;
    global static Sale__c saleSaleforce;
    global static Taxe__c taxSaleforce;
    global static String apiResponse = '';
    global static String username = '';
    global static String password = '';
    global static String ret = '';
    global static String ret1 = '';
    global static String resJsonowner = '';
    global static String resJson = '';
    global static String resJson1='';
    global static String resJsonmortgages = '';
    global static String resJsonsales = '';
    global static String resJsontaxes = '';
    global static Object aa;
    global static Object aa1;
    global static String ret2;
    global static String ret3;
    global static String ret4;
    global static List<OwnerJSON2Apex.Addresses> addressDetail1;
    global static List<OwnerJSON2Apex.Emails> email1;
    global static String addressarea = '';
    global static String dis;
    global static String externalidOwner;
    global static String phone123 = '';
    global static Integer phoneCounter = 0;
    global static Integer higgestmatchscore = 0;
    global static Integer counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,nophonecheck = 0, Status = 0;
    global static id ownerTitlename;
    global static String baseURL = '';
    global static Boolean ownerPhoneCheck = false;
    global static Integer ownerListCount = 0;
    global static Map<String,Owner_Phone__c> ownerPhoneList1 = new Map<String,Owner_Phone__c>();
    global static Map<String,Owner_Email__c> ownerEmailList1 = new Map<String,Owner_Email__c>();
    global static Owner_Phone__c ownerPhone1;
    global static Owner_Email__c ownerEmail1;
    global static List<Account> acc;
    global static String ownerHint = '';
    
    global static Reonomy_Settings__c rSettings;
    public ReonomyPropertyDetialsController(){
        Reonomy_Settings__c rSettings =  getReonomySettings();
        username = rSettings.Username__c;
        password = rSettings.Password__c;
        baseURL = rSettings.Endpoint__c;
    }
    @AuraEnabled(continuation = true)
    public static String getReonomyLWCPropertyID(ID pid) {
        system.debug(pid+'????????????pid????????????');
        return getPropertyID (pid);
        
    }
    @AuraEnabled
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
    public static Reonomy_Settings__c getReonomySettings() {
        return [Select id, Endpoint__c, Password__c, Username__c From Reonomy_Settings__c limit 1];
    }
    public static HttpRequest senerateHTTPRequest(String endPoint){
        if(rSettings == null){
            rSettings =  getReonomySettings();
            username = rSettings.Username__c;
            password = rSettings.Password__c;
            baseURL = rSettings.Endpoint__c;
            
        }
        HttpRequest request = new HttpRequest ();
        request.setEndpoint (baseURL + endPoint);
        if(endPoint.contains('/resolve/property') ){
             request.setMethod ('POST');
        }
        else{
			request.setMethod ('GET');            
        }
        
        system.debug('endPoint ?? ' + endPoint);

        // Specify the required user name and password to access the endpoint
        // As well as the header and header information
        Blob headerValue = Blob.valueOf (username + ':' + password);
        String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode (headerValue);
        request.setHeader ('Authorization', authorizationHeader);
        return request;
    }
    @AuraEnabled
    public static String getPropertyID(String pid) {
        system.debug('Id???' + pid);
        Property__c rec = [Select Id,Name, Renomy_Property_id__c,Title_Address_Number__c,Title_Street_Prefix__c,
                                  Title_Street__c,Title_City__c,Title_State__c,Title_Zip_Code__c,Title_Zoning__c,
                                  Title_Building_Area__c,Title_Lot_Area_Acres__c,Title_Lot_Area_SQFT__c,
                                  Title_Use_Code_Description__c,Title_Geolocation__Longitude__s,Title_Geolocation__Latitude__s,
                                  Title_Number_of_Units__c,Title_Year_built__c from Property__c where Id =: pid];
        System.debug('rec.Renomy_Property_id__c'+rec.Renomy_Property_id__c);
         if(rec.Renomy_Property_id__c == '' || rec.Renomy_Property_id__c == null){
             HttpRequest reqreonomyid = new HttpRequest ();
             reqreonomyid.setEndpoint ('https://api.reonomy.com/v2/resolve/property');
             reqreonomyid.setMethod ('POST');

            // Specify the required user name and password to access the endpoint
            // As well as the header and header information
            username = 'mkmarcusmillichap';
            password = '707tloaysgmry8y4';

            Blob headerValue = Blob.valueOf (username + ':' + password);
             
            String authorizationHeader = 'Basic ' + EncodingUtil.base64Encode (headerValue);
            reqreonomyid.setHeader ('Authorization', authorizationHeader);
            reqreonomyid.setHeader ('Content-Type', 'application/json');
            String body = '{"params": {"address": {"line1": "'+rec.Title_Address_Number__c +' '+ rec.Title_Street_Prefix__c +' '+ rec.Title_Street__c+'","city": "'+rec.Title_City__c+'","state": "'+rec.Title_State__c+'","postal_code":"'+rec.Title_Zip_Code__c+'"}}}';
            reqreonomyid.setBody(body);

            // Create a new http object to send the request object
            // A response object is generated as a result of the request  

            Http http = new Http ();
            if (!Test.isRunningTest ())
            {
                HTTPResponse res = http.send (reqreonomyid);
                resJson1 = res.getBody ();
                reonomypropertyid = ReonomyPropertyIdJSON2Apex.parse (resJson1);
                apiResponse = res.getStatus();
            }   
                
             if(reonomypropertyid.property_id != '' && reonomypropertyid.property_id != null)
             {
                 rec.Renomy_Property_id__c = reonomypropertyid.property_id;
                 return getReonomyData(rec);
                 
             }else{
                 return 'MISSING GBD DATA';
             }
         } 
        else{   
            
            return getReonomyData(rec);
       }    
        //return 'function ended';
    }
   
    public static String getReonomyData(Property__c rec)
    {
        Id reoRecordTypeId = Schema.SObjectType.Property__c.getRecordTypeInfosByName().get('Reonomy').getRecordTypeId();
        rec.RecordTypeId = reoRecordTypeId;
        HttpRequest reqproperty = senerateHTTPRequest('/property/' + rec.Renomy_Property_id__c);//new HttpRequest ();
        
        Http http = new Http ();
        if (!Test.isRunningTest ())
        {
            HTTPResponse res = http.send (reqproperty);
            apiResponse = res.getStatus();
            if(apiResponse != 'OK'){
                ret = ret + 'Something went wrong';
            }else{
                resJson = res.getBody ();
                propertyDetail = PropertyDetailJSON2Apex.parse (resJson);
            }
            
                
        }
            if(apiResponse != 'OK')
                {
                ret = ret + 'Something went wrong';
                }
            else{
            if(resJson != '')
            {
            if (propertyDetail.likely_to_sell != null && propertyDetail.likely_to_sell != '') 
            {
                rec.Likely_To_Sell__c = propertyDetail.likely_to_sell;
            }   
            if (propertyDetail.active != null && propertyDetail.active != '') 
            {
                rec.Reonomy_Active__c = boolean.valueof (propertyDetail.active);
            }        
            if (propertyDetail.apn != null && propertyDetail.apn != '')
            {
                rec.Reonomy_Apn__c = propertyDetail.apn;
            }             
            if (propertyDetail.assemblage_id != null && propertyDetail.assemblage_id != '')
            {
                rec.Reonomy_Assemblage_Id__c = propertyDetail.assemblage_id;
            }
                
            if (propertyDetail.asset_category != null && propertyDetail.asset_category != '')
            {
                rec.Reonomy_Asset_Category__c = propertyDetail.asset_category;
            }
            if (propertyDetail.building_area != null && propertyDetail.building_area != '') 
            {
                rec.Reonomy_Building_Area__c = decimal.valueOf (propertyDetail.building_area);
            }
            else
            {
                    rec.Reonomy_Building_Area__c = rec.Title_Building_Area__c;  
            }   
            if (propertyDetail.building_class != null && propertyDetail.building_class != '')
            {
                rec.Reonomy_Building_Class__c = propertyDetail.building_class;
            }
                
            if (propertyDetail.building_update_time != null && propertyDetail.building_update_time != '')
            {
                rec.Reonomy_Building_update_time__c = date.valueof (propertyDetail.building_update_time);
            }
                
            String census = String.valueof (propertyDetail.census_tract);
            if (census != null && census != '')
            {
                rec.Reonomy_Census_tract__c = census;
            }
            if (propertyDetail.city != null && propertyDetail.city != '') 
            {
                rec.Reonomy_City__c = propertyDetail.city;
            }
            else
            {
                    rec.Reonomy_City__c = rec.Title_City__c;  
            }
            if (propertyDetail.commercial_overlay_1 != null && propertyDetail.commercial_overlay_1 != '')
            {
                rec.Reonomy_Commercial_Overlay_1__c = propertyDetail.commercial_overlay_1;
            }
            if (propertyDetail.commercial_overlay_2 != null && propertyDetail.commercial_overlay_2 != '')
            {
                rec.Reonomy_Commercial_Overlay_2__c = propertyDetail.commercial_overlay_2;
            }
            if (propertyDetail.commercial_units != null && propertyDetail.commercial_units != '')
            {
                rec.Reonomy_Commercial_Units__c = decimal.valueOf (propertyDetail.commercial_units);
            }
            if (propertyDetail.commercial_usable_area != null && propertyDetail.commercial_usable_area != '')
            {
                rec.Reonomy_Commercial_usable_area__c = decimal.valueOf (propertyDetail.commercial_usable_area);
            }
            if (propertyDetail.deprecation_date != null && propertyDetail.deprecation_date != '') 
            {
                rec.Reonomy_Deprecation_date__c = date.valueof (propertyDetail.deprecation_date);
            }
            if (propertyDetail.depth != null && propertyDetail.depth != '')
            {
                rec.Reonomy_Depth__c = decimal.valueOf (propertyDetail.depth);
            }
            if (propertyDetail.direction_left != null && propertyDetail.direction_left != '')
            {
                rec.Reonomy_Direction_Left__c = propertyDetail.direction_left;
            }
            if (propertyDetail.direction_right != null && propertyDetail.direction_right != '')
            {
                rec.Reonomy_Direction_Right__c = propertyDetail.direction_right;
            }
            if (propertyDetail.existing_far != null && propertyDetail.existing_far != '')
            {
                rec.Reonomy_Existing_far__c = decimal.valueOf (propertyDetail.existing_far);
            }
            if (propertyDetail.existing_floor_area_ratio != null && propertyDetail.existing_floor_area_ratio != '')
            {
                rec.Reonomy_Existing_floor_area_ratio__c = decimal.valueOf (propertyDetail.existing_floor_area_ratio);
            }
            if (propertyDetail.existing_square_footage != null && propertyDetail.existing_square_footage != '')
            {
                rec.Reonomy_Existing_square_footage__c = decimal.valueOf (propertyDetail.existing_square_footage);
            }
            if (propertyDetail.factory_usable_area != null && propertyDetail.factory_usable_area != '') 
            {
                rec.Reonomy_Factory_Usable_Area__c = decimal.valueOf (propertyDetail.factory_usable_area);
            }
            if (propertyDetail.fips != null && propertyDetail.fips != '') 
            {
                rec.Reonomy_Fips__c = propertyDetail.fips;
            }
            if (propertyDetail.fips_county != null && propertyDetail.fips_county != '')
            {
                rec.Reonomy_Fips_county__c = propertyDetail.fips_county;
            }
            if (propertyDetail.floors != null && propertyDetail.floors != '') 
            {
                rec.Reonomy_Floors__c = decimal.valueOf (propertyDetail.floors);
            }
            if (propertyDetail.frontage != null && propertyDetail.frontage != '')
            {
                rec.Reonomy_Frontage__c = decimal.valueOf (propertyDetail.frontage);
            }
            if (propertyDetail.garage_usable_area != null && propertyDetail.garage_usable_area != '') 
            {
                rec.Reonomy_Garage_Usable_Area__c = decimal.valueOf (propertyDetail.garage_usable_area);
            }
            if (propertyDetail.historic_district != null && propertyDetail.historic_district != '')
            {
                rec.Reonomy_Historic_District__c = propertyDetail.historic_district;
            }
            if (propertyDetail.house_nbr != null && propertyDetail.house_nbr != '') 
            {
                rec.Reonomy_House_Number__c = propertyDetail.house_nbr;
            }
            if (propertyDetail.id != null && propertyDetail.id != '')
            {
                rec.Renomy_Property_id__c = propertyDetail.id;
            }
            if (propertyDetail.landmark != null && propertyDetail.landmark != '') 
            {
                rec.Reonomy_Landmark__c = propertyDetail.landmark;
            }
            if (propertyDetail.legal_description != null && propertyDetail.legal_description != '') 
            {
                rec.Reonomy_Legal_description__c = propertyDetail.legal_description;
            }
            if (propertyDetail.lot_size_acres != null && propertyDetail.lot_size_acres != '')
            {
                rec.Reonomy_Lot_Size_Acres__c = decimal.valueOf (propertyDetail.lot_size_acres);
            }
            else
            {
                rec.Reonomy_Lot_Size_Acres__c = decimal.valueOf(rec.Title_Lot_Area_Acres__c);
            }
            if (propertyDetail.lot_size_depth_feet != null && propertyDetail.lot_size_depth_feet != '')
            {
                rec.Reonomy_Lot_size_depth_feet__c = decimal.valueOf (propertyDetail.lot_size_depth_feet);
            }   
            if (propertyDetail.lot_size_frontage_feet != null && propertyDetail.lot_size_frontage_feet != '')
            {
                rec.Reonomy_Lot_Size_Frontage_feet__c = decimal.valueOf (propertyDetail.lot_size_frontage_feet);
            }
            if (propertyDetail.lot_size_sqft != null && propertyDetail.lot_size_sqft != '')
            {
                rec.Reonomy_Lot_Area_SQFT__c = decimal.valueOf (propertyDetail.lot_size_sqft);
            }
            else
            {
                rec.Reonomy_Lot_Area_SQFT__c = decimal.valueOf(rec.Title_Lot_Area_SQFT__c);
            }
            if (propertyDetail.master_update_time != null && propertyDetail.master_update_time != '') 
            {
                rec.Reonomy_Master_update_time__c = date.valueof (propertyDetail.master_update_time);
            }
            if (propertyDetail.max_floor_plate != null && propertyDetail.max_floor_plate != '')
            {
                rec.Reonomy_Max_floor_plate__c = decimal.valueOf (propertyDetail.max_floor_plate);
            }
            if (propertyDetail.mcd_name != null && propertyDetail.mcd_name != '')
            {
                rec.Reonomy_Mcd_Name__c = propertyDetail.mcd_name;
            }
            if (propertyDetail.mode != null && propertyDetail.mode != '')
            {
                rec.Reonomy_Mode__c = propertyDetail.mode;
            }
            if (propertyDetail.msa_name != null && propertyDetail.msa_name != '')
            {
                rec.Reonomy_MSA_Name__c = propertyDetail.msa_name;
            }
            if (propertyDetail.mtg_update_time != null && propertyDetail.mtg_update_time != '') 
            {
                rec.Reonomy_Mtg_update_time__c = date.valueof (propertyDetail.mtg_update_time);
            }
            if (propertyDetail.municipality != null && propertyDetail.municipality != '')
            {
                rec.Reonomy_Municipality__c = propertyDetail.municipality;
            }
            if (propertyDetail.neighborhood_name != null && propertyDetail.neighborhood_name != '')
            {
                rec.Reonomy_Neighborhood_Name__c = propertyDetail.neighborhood_name;
            }
            if (propertyDetail.office_usable_area != null && propertyDetail.office_usable_area != '')
            {
                rec.Reonomy_Office_Usable_Area__c = decimal.valueOf (propertyDetail.office_usable_area);
            }
            if (propertyDetail.opp_zone != null && propertyDetail.opp_zone != '')
            {
                rec.Reonomy_Opp_Zone__c = boolean.valueof (propertyDetail.opp_zone);
            }
            if (propertyDetail.other_usable_area != null && propertyDetail.other_usable_area != '')
            {
                rec.Reonomy_Other_Usable_Area__c = decimal.valueOf (propertyDetail.other_usable_area);
            }
            if (propertyDetail.owner_update_time != null && propertyDetail.owner_update_time != '')
            {
                rec.Reonomy_Owner_update_time__c = date.valueof (propertyDetail.owner_update_time);
            }
            if (propertyDetail.residential_units != null && propertyDetail.residential_units != '')
            {
                rec.Reonomy_Residential_units__c = decimal.valueOf (propertyDetail.residential_units);
            }
            if (propertyDetail.residential_usable_area != null && propertyDetail.residential_usable_area != '')
            {
                rec.Reonomy_Residential_Usable_Area__c = decimal.valueOf (propertyDetail.residential_usable_area);
            }
            if (propertyDetail.retail_usable_area != null && propertyDetail.retail_usable_area != '')
            {
                rec.Reonomy_Retail_usable_area__c = decimal.valueOf (propertyDetail.retail_usable_area);
            }
            if (propertyDetail.sale_update_time != null && propertyDetail.sale_update_time != '') 
            {
                rec.Reonomy_Sale_update_time__c = date.valueof (propertyDetail.sale_update_time);
            }
            if (propertyDetail.sanborn_map_number != null && propertyDetail.sanborn_map_number != '')
            {
                rec.Reonomy_Sanborn_Map_Number__c = propertyDetail.sanborn_map_number;
            }
            if (propertyDetail.sf_of_building_area != null && propertyDetail.sf_of_building_area != '')
            {
                rec.Reonomy_Sf_of_Building_Area__c = decimal.valueOf (propertyDetail.sf_of_building_area);
            }
            
            if (propertyDetail.shape_update_time != null && propertyDetail.shape_update_time != '') 
            {
                rec.Reonomy_Shape_update_time__c = date.valueof (propertyDetail.shape_update_time);
            }
            if (propertyDetail.special_purpose_district != null && propertyDetail.special_purpose_district != '') 
            {
                rec.Reonomy_Special_purpose_district__c = propertyDetail.special_purpose_district;
            }
            if (propertyDetail.split_boundary != null && propertyDetail.split_boundary != '')
            {
                rec.Reonomy_Split_Boundary__c = boolean.valueof (propertyDetail.split_boundary);
            }
            if (propertyDetail.state != null && propertyDetail.state != '')
            {
                rec.Reonomy_State__c = propertyDetail.state;
            }
            else
            {
                rec.Reonomy_State__c = rec.Title_State__c;      
            }
            if (propertyDetail.std_land_use_code != null && propertyDetail.std_land_use_code != '')
            {
                rec.Reonomy_Std_Land_Use_Code__c = propertyDetail.std_land_use_code;
            }
                
            if (propertyDetail.std_land_use_code_description != null && propertyDetail.std_land_use_code_description != '')
            {
                rec.Reonomy_Use_Code_Description__c = propertyDetail.std_land_use_code_description;
            }
            else
            {
                rec.Reonomy_Use_Code_Description__c = rec.Title_Use_Code_Description__c;
            }   
            if (propertyDetail.storage_usable_area != null && propertyDetail.storage_usable_area != '')
            {
                rec.Reonomy_Storage_Usable_Area__c = decimal.valueof (propertyDetail.storage_usable_area);
            }
                
            if (propertyDetail.street != null && propertyDetail.street != '')
            {
                rec.Reonomy_Street__c = propertyDetail.street;
            }
            else
            {
                rec.Reonomy_Street__c = rec.Title_Street__c;
            }
            if (propertyDetail.sum_building_sqft != null && propertyDetail.sum_building_sqft != '') 
            {
                rec.Reonomy_Sum_building_sqft__c = decimal.valueof (propertyDetail.sum_building_sqft);
            }
                
            if (propertyDetail.sum_buildings_nbr != null && propertyDetail.sum_buildings_nbr != '')
            {
                rec.Reonomy_Sum_buildings_nbr__c = decimal.valueof (propertyDetail.sum_buildings_nbr);
            }
            if (propertyDetail.tax_update_time != null && propertyDetail.tax_update_time != '')
            {
                rec.Reonomy_Tax_update_time__c = date.valueof (propertyDetail.tax_update_time);
            }
                
            if (propertyDetail.total_units != null && propertyDetail.total_units != '') 
            {
                rec.Reonomy_Total_Units__c = decimal.valueOf (propertyDetail.total_units);
                rec.Title_Number_of_Units__c = decimal.valueOf (propertyDetail.total_units);
                if(rec.Name != null){
                    List<String> res = rec.Name.split('Unit', 2);
                    List<String> res111= res[0].split('\\(', 2);
                    if(res111[0] != null && res[1] != null && propertyDetail.total_units != null){
                        String res2 = res111[0]+ '(' + String.valueOf (propertyDetail.total_units) + ' '+'Unit'+' ' + res[1];
                        rec.Name = res2; 
                    }
                    
                }
            }
            else
            {
                rec.Reonomy_Total_Units__c = rec.Title_Number_of_Units__c;
            }
            if (propertyDetail.year_built != null && propertyDetail.year_built != '')
            {
                rec.Reonomy_Year_Built__c = propertyDetail.year_built;
                rec.Title_Year_built__c  = propertyDetail.year_built;
            }
            else
            {
                rec.Reonomy_Year_Built__c = rec.Title_Year_built__c;
            }
            if (propertyDetail.year_renovated != null && propertyDetail.year_renovated != '') 
            {
                rec.Reonomy_Year_Renovated__c = decimal.valueOf (propertyDetail.year_renovated);
            }
            if (propertyDetail.zip4 != null && propertyDetail.zip4 != '') 
            {
                rec.Reonomy_Zip4__c = propertyDetail.zip4;
            }
            if (propertyDetail.zip5 != null && propertyDetail.zip5 != '')
            {
                rec.Reonomy_Zip5__c = propertyDetail.zip5;
            }
            else
            {
                rec.Reonomy_Zip5__c = rec.Title_Zip_Code__c;
            }
            if (propertyDetail.zoning != null && propertyDetail.zoning != '')
            {
                rec.Reonomy_Zoning__c = propertyDetail.zoning;
            }
            else
            {
                rec.Reonomy_Zoning__c = rec.Title_Zoning__c;
            }
            if (propertyDetail.zoning_district_2 != null && propertyDetail.zoning_district_2 != '') 
            {
                rec.Reonomy_Zoning_district_2__c = propertyDetail.zoning_district_2;
            }
            if (propertyDetail.Location.lat != null && propertyDetail.Location.lat != '') 
            {
                rec.Reonomy_GeoLocation__Latitude__s = decimal.valueof (propertyDetail.Location.lat);
            }
            else
            {
                rec.Reonomy_GeoLocation__Latitude__s = rec.Title_Geolocation__Latitude__s;
            }
            if (propertyDetail.Location.lon != null && propertyDetail.Location.lon != '') 
            {
                rec.Reonomy_GeoLocation__Longitude__s = decimal.valueof (propertyDetail.Location.lon);
            }
            else
            {
                rec.Reonomy_GeoLocation__Longitude__s = rec.Title_Geolocation__Longitude__s;
            }
                /*aa =*/ getOwner (rec.Renomy_Property_id__c,rec.Id);
                /*ret2 =*/ getMortgages(rec.Renomy_Property_id__c,rec.Id);
                /*ret3 =*/ getSales(rec.Renomy_Property_id__c,rec.Id);
                /*ret4=*/ getTaxes(rec.Renomy_Property_id__c,rec.Id);
          
                ret = '';
                ret = 'GBD Data has been uploaded';    
            }
            else
            {
                ret = '';
                ret = ret + 'No Data found against this GBD';
            }
        }
        update rec;
        
        return apiResponse;
    }
    @future(callout=true)
    public static void getOwner (String a1,ID propertyID)
    {       
        Set<Owner_Phone__c> ownerPhoneList = new Set<Owner_Phone__c>();
        Set<Owner_Email__c> ownerEmailList = new Set<Owner_Email__c>();
        Owner_Phone__c ownerPhone = new Owner_Phone__c();
        Owner_Email__c ownerEmail = new Owner_Email__c();
        List<Account> updaccounts = new List<Account>();
        Property__c property = [Select Id,Name,Title_Owner__c,Status__c from Property__c where Id =: propertyID];
        HttpRequest reqowner = senerateHTTPRequest('/property/' + a1 + '/ownership');
        
        String resJsonowner;
        Http httpowner = new Http ();
        if(!Test.isRunningTest())
        {
            HTTPResponse resowner = httpowner.send (reqowner);
            apiResponse = resowner.getStatus();
            if(apiResponse == 'OK'){
            resJsonowner = resowner.getBody ();    
            ownerDetail = OwnerJSON2Apex.parse (resJsonowner);
            }
            else if(apiResponse == 'TOO MANY REQUESTS'){
                resJsonowner = null;
            }
        }
        else
        {
            resJsonowner = 'test';
        }
        if(resJsonowner != '' && resJsonowner != null )
        {   
            for(OWnerJSON2Apex owner : ownerDetail)
            {
                List<OwnerJSON2Apex.Contacts> contactDetail1 = owner.contacts;
                List<OwnerJSON2Apex.Contacts> contactList1 = new List<OwnerJSON2Apex.Contacts>();
                List<OwnerJSON2Apex.Contacts> contactList2 = new List<OwnerJSON2Apex.Contacts>();
                OwnerJSON2Apex.Contacts  maxContact1;
                Integer maxValC1 = 0;
                Integer minValC = 50;
                Integer counter = 0;
                Integer ownerCount = 0;
                Integer index = 0;
                Integer i;
                if(contactDetail1 != null && !contactDetail1.isEmpty())
                {
                    //Start(get owners above 50 matchscore)
                    for(OwnerJSON2Apex.Contacts matchScore : contactDetail1)
                    {
                        if(matchScore.match_score != null && minValC < matchScore.match_score )
                        { 
                            maxContact1 = matchScore;
                            contactList1.add(maxContact1);
                            ownerCount++;
                        }
                    }
                    //End(get owners above 50 matchscore)
                    System.debug('ownerCount????'+ownerCount);
                    //Start(Sort the ownerList)
                    for(i= 0; i<ownerCount;i++ )
                    {
                        index = 0;  
                        maxValC1 = 0;  
                        for(OwnerJSON2Apex.Contacts matchScore : contactList1)
                        {
                            if(maxValC1 < matchScore.match_score)
                            {
                                maxContact1 = matchScore;
                                maxValC1 = matchScore.match_score;
                                index++;
                            }  
                        }
                        contactList2.add(maxContact1);
                        index = index-1;
                        if(contactList1.size()>0)
                        {
                            contactList1.remove(index);
                        }
                    }
                    //End(Sort the ownerList)

                    if(contactList2.size() > 0)
                    {
                        List<String> erternalid = new List<String>();
                        if(contactList2.size() > 0)
                        {
                            Account ownerAccount = new Account();
                            //Start(Get Primary Owner Detail)
                            if(property.Title_Owner__c != null)
                            {
                                ownerAccount = [Select Id,Languages__c,Name,Email__c,No_Phone__c,GBD_Status__c,Primary_Phone__c from Account where Id =: property.Title_Owner__c];  
                            }
                            //End(Get Primary Owner Detail)
                            List<String> existingownercheck = new list<String>();
                            //Start(Get Existing owner Detail and change gbdstatus to proceesing)
                            ownerListCount = contactList2.size();
                            for(OwnerJSON2Apex.Contacts maxContacttest : contactList2)
                            {
                                String contactType = maxContacttest.contact_type;
                                if(contactType == 'company' || contactType == 'Company')
                                {
                                    OwnerJSON2Apex.Company company = maxContacttest.company;
                                    if(company.Name != null && company.Name != '' )
                                    {
                                        existingownercheck.add(company.Name);
                                    }
                                }
                                else
                                {
                                    List<OwnerJSON2Apex.Persons> persons = maxContacttest.persons;
                                    for(OwnerJSON2Apex.Persons person : persons)
                                    {
                                        if(person.first_name != null && person.last_name != null)
                                        {
                                            existingownercheck.add(person.first_name + ' ' +person.last_name);
                                        }
                                        else if(person.display != '' && person.display  != null)
                                        {
                                            String displays = person.display;
                                            if(displays.contains(' '))
                                            {
                                                List<String> display = person.display.split(' ', 2);
                                                existingownercheck.add(display[1] + display[0]);
                                            }
                                            else
                                            {
                                                existingownercheck.add(person.display);
                                            }
                                        }
                                        else if(person.first_name != null)
                                        {
                                            existingownercheck.add(person.first_name);
                                        }
                                        else if(person.last_name != null)
                                        {
                                            existingownercheck.add(person.last_name);
                                        }    
                                    }     
                                }
                            }
                            if(existingownercheck != null)
                            {
                                List<Account> acc = new List<Account>();
                                List<Account> existingowner = [Select id,GBD_Status__c from Account where name IN: existingownercheck ];
                                for(Account a : existingowner )
                                {
                                    a.GBD_Status__c = 'Processing';
                                    acc.add(a);
                                }
                                update acc;
                            }
                            //END(Get Existing owner Detail)
                            //Start(Upsert Owner)
                            for(OwnerJSON2Apex.Contacts maxContact : contactList2)
                            {
                                ownerSaleforce = new Account();
                                String emailcheck = '';
                                phoneCounter = 0;
                                Contact contactSaleforce1 = new Contact();
                                String contactType = maxContact.contact_type;
                                if(contactType != null && contactType != '')
                                {
                                    //Start(if contactType = 'company')
                                    if(contactType == 'company' || contactType == 'Company') 
                                    {
                                        Id comRecordTypeId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Company').getRecordTypeId();
                                        ownerSaleforce.RecordTypeId = comRecordTypeId;
                                        if (maxContact.is_signatory != null && maxContact.is_signatory != '') 
                                        {
                                            ownerSaleforce.Reonomy_Signatory__c = maxContact.is_signatory;
                                        }
                                        if (maxContact.id != null && maxContact.id!= '') 
                                        {
                                            ownerSaleforce.Reonomy_Owner_ID__c = maxContact.id;
                                        }
                                        if(maxContact.is_green_match != null)
                                        {
                                            ownerSaleforce.is_green_match__c = maxContact.is_green_match;
                                        }     
                                        ownerSaleforce.Match_Score__c = maxContact.match_score;
                                        if(owner.property_id != null && owner.property_id !='')
                                        {
                                            ownerSaleforce.Property_Id__c = owner.property_id;
                                        } 
                                        OwnerJSON2Apex.Company company = maxContact.company;
                                        if(String.valueof(company.employees_total) != null && String.valueof(company.employees_total) != '' )
                                        {
                                            ownerSaleforce.Reonomy_Employees__c = String.valueof(company.employees_total);
                                        }
                                        if(company.location_type != null && company.location_type != '' )
                                        {
                                            ownerSaleforce.Reonomy_Location_Type__c = company.location_type;
                                        }
                                        if(company.name != null && company.name != '')
                                        {
                                            ownerSaleforce.Name = company.name;
                                        }
                                        if(String.valueOf(company.sales_volume) != null && String.valueOf(company.sales_volume) != '' )
                                        {
                                            ownerSaleforce.Reonomy_Sales_Volume__c = company.sales_volume;
                                        }
                                        if(String.valueOf(company.year_founded) != null && String.valueOf(company.year_founded) != '' )
                                        {
                                            ownerSaleforce.Reonomy_Year_Founded__c = company.year_founded;
                                        }
                                        //Start(Add address)
                                        Integer addressCounter = 0;
                                        List<OwnerJSON2Apex.Addresses> addressDetail =company.addresses;
                                        for(OwnerJSON2Apex.Addresses addressDetail11:addressDetail )
                                        {   
                                            if(addressCounter == 0)
                                            {
                                                if(addressDetail11.city != null && addressDetail11.city !='')
                                                {
                                                    ownerSaleforce.BillingCity = addressDetail11.city;
                                                }
                                                if(addressDetail11.line1 != null && addressDetail11.line1 != '')
                                                {
                                                    ownerSaleforce.BillingStreet = addressDetail11.line1;
                                                }
                                                if(addressDetail11.postal_code != null && addressDetail11.postal_code != '' )
                                                {
                                                    ownerSaleforce.BillingPostalCode = addressDetail11.postal_code;
                                                }
                                                if(addressDetail11.state_code != null && addressDetail11.state_code !='')
                                                {
                                                    ownerSaleforce.BillingState = addressDetail11.state_code;
                                                }
                                            }
                                            else if(addressCounter == 1)
                                            {
                                                if(addressDetail11.city != null && addressDetail11.city !='')
                                                {
                                                    ownerSaleforce.ShippingCity = addressDetail11.city;
                                                }  
                                                if(addressDetail11.line1 != null && addressDetail11.line1 != '')
                                                {
                                                    ownerSaleforce.ShippingStreet = addressDetail11.line1;
                                                }
                                                if(addressDetail11.postal_code != null && addressDetail11.postal_code != '' )
                                                {
                                                    ownerSaleforce.ShippingPostalCode = addressDetail11.postal_code;
                                                }
                                                if(addressDetail11.state_code != null && addressDetail11.state_code !='')
                                                {
                                                    ownerSaleforce.ShippingState = addressDetail11.state_code;
                                                }    
                                            }
                                            else if(addressCounter >1)
                                            {
                                                addressarea = addressarea + ' ' ;
                                                if(addressDetail11.city != null && addressDetail11.city !='')
                                                {
                                                    addressarea = addressarea + 'City:'+' ' +addressDetail11.city + ' ';
                                                }
                                                if(addressDetail11.line1 != null && addressDetail11.line1 != '')
                                                {
                                                    addressarea = addressarea + 'Line1:'+' '+addressDetail11.line1 + ' ';
                                                }
                                                if(addressDetail11.postal_code != null && addressDetail11.postal_code != '' )
                                                {   
                                                    addressarea = addressarea + 'Postal_Code:'+' '+addressDetail11.postal_code + ' ';
                                                }
                                                if(addressDetail11.state_code != null && addressDetail11.state_code !='')
                                                {
                                                    addressarea = addressarea + 'State_Code:'+' '+addressDetail11.state_code + ' '+',';
                                                }    
                                            }
                                            addressCounter++; 
                                            ownerSaleforce.Address__c = addressarea;
                                        }
                                        addressarea = '';
                                        //End(Add address)
                                        List<OwnerJSON2Apex.Phones> phone1 =company.phones;
                                        for(OwnerJSON2Apex.Phones phone : phone1 )
                                        {   
                                            phoneCounter++;
                                        }
                                        if(ownerPhoneCheck == false)
                                        {
                                            if(phoneCounter > 0)
                                            {
                                                ownerPhoneCheck = true;
                                            }
                                        }
                                        if(company.Name != null && company.Name != '' )
                                        {
                                                externalidOwner = company.Name.toUpperCase();
                                        } 
                                        if(resJsonowner != null)
                                        {
                                            if(resJsonowner.length() < 100000)
                                            {
                                                ownerSaleforce.json__c = resJsonowner;
                                            }
                                        }    
                                        ownerSaleforce.Owner_Id__c = externalidOwner;
                                        Account owner_s = new Account();    
                                        upsert ownerSaleforce  Account.Fields.Owner_Id__c;
                                        owner_s = [Select id,GBD_Status__c,Primary_Phone__c  from account where Owner_Id__c =:ownerSaleforce.Owner_Id__c limit 1  ];
                                        if(counter1 == 0)
                                        {
                                            ownerTitlename = owner_s.id;
                                        }
                                        List<Contact> contactlist =  persons(maxContact, ownerSaleforce.id, owner.property_id);
                                        Set<Contact> myset = new Set<Contact>();
                                        List<Contact> result = new List<Contact>();
                                        myset.addAll(contactlist);
                                        result.addAll(myset);
                                        upsert result Contact.Fields.ID__c;

                                        externalidcontact = 0;
                                        if(ownerHint == ''){
                                            if(ownerPhoneCheck == true)
                                            {
                                                property.Title_Owner__c = owner_s.Id;
                                                ownerHint = owner_s.Id; 
                                            }
                                        }
                                        else if(ownerListCount == counter-1 && ownerPhoneCheck == false)
                                        {
                                            String titleownerc = property.Title_Owner__c; 
                                            if(ownerAccount.Name == 'Unknown Owner')
                                            {
                                                property.Title_Owner__c = ownerTitlename;
                                            }
                                            else if(titleownerc == '' || titleownerc == null)
                                            {
                                                property.Title_Owner__c = ownerTitlename;
                                            }
                                            else
                                            {
                                                Account a = new Account();
                                                a.Id = property.Title_Owner__c;
                                                a.GBD_Status__c = 'Completed';
                                                update a;
                                            }
                                        }
                                        erternalid.add(externalidOwner);
                                        owner_s.GBD_Status__c = 'Completed';
                                        ownerAccount.GBD_Status__c = 'Completed';
                                        if(ownerAccount.Languages__c == null || ownerAccount.Languages__c == '')
                                        {
                                            ownerAccount.Languages__c = 'English';
                                        }
                                        update property;
                                        update owner_s;
                                        if(ownerAccount.id != null)
                                        {
                                            update ownerAccount;
                                        }
                                        for(OwnerJSON2Apex.Phones phone : phone1 )
                                        {  
                                            ownerPhone = new Owner_Phone__c();
                                            String jabberPhone = String.valueof(phone.number_Z);
                                            String check = jabberPhone.substring(0,1);
                                            if(check.equals('0'))
                                            {
                                                jabberPhone = jabberPhone.substring(1); 
                                            }
                                            else if(check.equals('+'))
                                            {
                                                jabberPhone = jabberPhone.substring(2);
                                            }
                                            ownerPhone.Phone__c = String.valueof(jabberPhone);
                                            String ownerId =  owner_s.id;
                                            if(ownerId.length() >15)
                                            {
                                                ownerId = ownerId.substring(0,15);
                                            }
                                            ownerPhone.Owner__c = ownerId;
                                            ownerPhone.ISPublic__c = true;
                                            ownerPhone.Origin__c = 'Reonomy';                                                    
                                            ownerPhone.External_ID__c = ownerId + ' ' +  String.valueof(phone.number_Z);
                                            //ownerPhoneList.add(ownerPhone);
                                            ownerPhoneList1.put(ownerPhone.External_ID__c,ownerPhone);
                                        }
                                        //Start(Add emails)
                                        List<OwnerJSON2Apex.Emails> emails = company.emails;
                                        for(OwnerJSON2Apex.Emails emails1 : emails )
                                        {
                                            if(emails1.address != null && emails1.address != '')
                                            {
                                                ownerEmail = new Owner_Email__c();
                                                ownerEmail.Email__c = emails1.address.toLowercase();
                                                String ownerId =  owner_s.id;
                                                if(ownerId.length() >15)
                                                {
                                                    ownerId = ownerId.substring(0,15);
                                                }
                                                ownerEmail.Owner__c = ownerId;
                                                ownerEmail.ISPublic__c = true;
                                                ownerEmail.Origin__c = 'Reonomy';  
                                                ownerEmailList1.put(ownerEmail.Email__c,ownerEmail);
                                                } 
                                        }
                                        //End(Add emails)
                                    }
                                    //End(if contactType = 'company')
                                    //Start(if contactType = 'Individual')
                                    else
                                    {
                                        Id indRecordTypeId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Individual').getRecordTypeId();
                                        ownerSaleforce.RecordTypeId = indRecordTypeId;
                                        if(owner.property_id != null && owner.property_id !='')
                                        {
                                            ownerSaleforce.Property_Id__c = owner.property_id;
                                        } 
                                        if (maxContact.is_signatory != null && maxContact.is_signatory != '') 
                                        {
                                            ownerSaleforce.Reonomy_Signatory__c = maxContact.is_signatory;
                                        }
                                        if (maxContact.id != null && maxContact.id != '') 
                                        {
                                            ownerSaleforce.Reonomy_Owner_ID__c = maxContact.id;
                                        }
                                        if(maxContact.is_green_match != null)
                                        {
                                            ownerSaleforce.is_green_match__c = maxContact.is_green_match;
                                        }  
                                        ownerSaleforce.Match_Score__c = maxContact.match_score;
                                        List<OwnerJSON2Apex.Persons> persons = maxContact.persons;
                                        for(OwnerJSON2Apex.Persons person : persons)
                                        {
                                            if(person.first_name != null && person.last_name != null)
                                            {
                                                ownerSaleforce.Name= person.first_name + ' ' +person.last_name;
                                            }
                                            else if(person.display != '' && person.display  != null)
                                            {
                                                String displays = person.display;
                                                if(displays.contains(' ')){
                                                List<String> display = person.display.split(' ', 2);
                                                ownerSaleforce.Name =display[1] + display[0];
                                                dis = ownerSaleforce.Name;
                                                    
                                                }
                                                else
                                                {
                                                    ownerSaleforce.Name = person.display;
                                                    dis = ownerSaleforce.Name;
                                                }
                                            }
                                            else if(person.first_name != null)
                                            {
                                                ownerSaleforce.Name= person.first_name;
                                            }
                                            else if(person.last_name != null)
                                            {
                                                ownerSaleforce.Name= person.last_name;
                                            } 
                                            List<OwnerJSON2Apex.Addresses> addressDetail12 =person.addresses;
                                            Integer addressCounter = 0;
                                            for(OwnerJSON2Apex.Addresses addressDetails:addressDetail12 )
                                            {
                                                if(addressCounter == 0)
                                                {
                                                    if(addressDetails.city != null && addressDetails.city !='')
                                                    {
                                                    ownerSaleforce.BillingCity = addressDetails.city;
                                                    }
                                                    if(addressDetails.line1 != null && addressDetails.line1 != '')
                                                    {
                                                    ownerSaleforce.BillingStreet = addressDetails.line1;
                                                    }
                                                    if(addressDetails.postal_code != null && addressDetails.postal_code != '' )
                                                    {
                                                    ownerSaleforce.BillingPostalCode = addressDetails.postal_code;
                                                    }
                                                    if(addressDetails.state_code != null && addressDetails.state_code !='')
                                                    {
                                                    ownerSaleforce.BillingState = addressDetails.state_code;
                                                    }
                                                }
                                                else if(addressCounter == 1)
                                                {
                                                    if(addressDetails.city != null && addressDetails.city !='')
                                                    {
                                                        ownerSaleforce.ShippingCity = addressDetails.city;
                                                    }  
                                                    if(addressDetails.line1 != null && addressDetails.line1 != '')
                                                    {
                                                        ownerSaleforce.ShippingStreet = addressDetails.line1;
                                                    }
                                                    if(addressDetails.postal_code != null && addressDetails.postal_code != '' )
                                                    {
                                                        ownerSaleforce.ShippingPostalCode = addressDetails.postal_code;
                                                    }
                                                    if(addressDetails.state_code != null && addressDetails.state_code !='')
                                                    {
                                                        ownerSaleforce.ShippingState = addressDetails.state_code;
                                                    }    
                                                }
                                                else if(addressCounter >1)
                                                {     
                
                                                    addressarea = addressarea + ' ' ;
                                                    if(addressDetails.city != null && addressDetails.city !='')
                                                    {
                                                        addressarea = addressarea + 'City:'+' ' +addressDetails.city + ' ';
                                                    }
                                                    if(addressDetails.line1 != null && addressDetails.line1 != '')
                                                    {
                                                        addressarea = addressarea + 'Line1:'+' '+addressDetails.line1 + ' ';
                                                    }
                                                    if(addressDetails.postal_code != null && addressDetails.postal_code != '' )
                                                    {   
                                                        addressarea = addressarea + 'Postal_Code:'+' '+addressDetails.postal_code + ' ';
                                                    }
                                                    if(addressDetails.state_code != null && addressDetails.state_code !='')
                                                    {
                                                        addressarea = addressarea + 'State_Code:'+' '+addressDetails.state_code + ' '+',';
                                                    }    
                                                }
                                                addressCounter++; 
                                                ownerSaleforce.Address__c = addressarea;
                                            }
                                            addressarea = ''; 
                                            phoneCounter = 0;
                                            List<OwnerJSON2Apex.Phones> phone1 =person.phones;
                                            for(OwnerJSON2Apex.Phones phone : phone1 )
                                            {   
                                                phoneCounter++;
                                            }
                                            if(ownerPhoneCheck == false)
                                            {
                                                if(phoneCounter > 0)
                                                {
                                                    ownerPhoneCheck = true;
                                                }
                                            }
                                            
                                            String a = ownerSaleforce.ID_individual__c;    
                                            if(ownerSaleforce.List_of_Numbers__c != null && ownerSaleforce.List_of_Numbers__c != '')
                                            {
                                                ownerSaleforce.List_of_Numbers__c = ownerSaleforce.List_of_Numbers__c.removeEnd(',');
                                            }
                                            if(person.first_name != null && person.last_name != null && person.first_name !='' && person.last_name != '')
                                            {
                                                externalidOwner= person.first_name.toUpperCase() + ' ' +person.last_name.toUpperCase();
                                            }
                                            else if(person.display != '' && person.display  != null)
                                            {
                                                String displays = person.display;
                                                if(displays.contains(' '))
                                                {
                                                    List<String> display = person.display.split(' ', 2);
                                                    externalidOwner =display[1].toUpperCase() + display[0].toUpperCase();
                                                }
                                                else
                                                {
                                                    externalidOwner =person.display.toUpperCase();   
                                                }
                                            }
                                            else if(person.first_name != null && person.first_name != '')
                                            {
                                                externalidOwner= person.first_name.toUpperCase();  
                                            }
                                            else if(person.last_name != null && person.last_name != '')
                                            {
                                                externalidOwner= person.last_name.toUpperCase();  
                                            }
                                            ownerSaleforce.ID_individual__c = externalidOwner;
                                            
                                            Account owner_s = new Account(); 
                                            ownerSaleforce.json__c = resJsonowner;
                                            upsert ownerSaleforce  Account.Fields.ID_individual__c;
                                            owner_s = [Select id,GBD_Status__c,Primary_Phone__c from account where ID_individual__c =:ownerSaleforce.ID_individual__c limit 1  ];
                                            if(counter1 == 0)
                                            {
                                                ownerTitlename = owner_s.id;
                                            }
                                            List<Contact> contactlist =  persons(maxContact, ownerSaleforce.id, owner.property_id);
                                            Set<Contact> myset = new Set<Contact>();
                                            List<Contact> result = new List<Contact>();
                                            myset.addAll(contactlist);
                                            result.addAll(myset);
                                            upsert result Contact.Fields.ID__c;
                                            externalidcontact = 0;  
                                            if(ownerHint == ''){
                                            	if(ownerPhoneCheck == true)
                                            	{
                                                	property.Title_Owner__c = owner_s.Id;
                                                    ownerHint = owner_s.Id; 
                                                }
                                        	}
                                            else if(ownerPhoneCheck == false && counter1 == ownerListCount)
                                            {
                                                String titleownerc = property.Title_Owner__c; 
                                                if(ownerAccount.Name == 'Unknown Owner')
                                                {
                                                    property.Title_Owner__c = ownerTitlename;
                                                }
                                                else if(titleownerc == '' || titleownerc == null)
                                                {
                                                    property.Title_Owner__c = ownerTitlename;
                                                }
                                                else
                                                {
                                                    Account aa = new Account();
                                                    aa.Id = property.Title_Owner__c;
                                                    aa.GBD_Status__c = 'Completed';
                                                    update aa;    
                                                }
                                            }   
                                            counter1++; 
                                        
                                            erternalid.add(externalidOwner);
                                            owner_s.GBD_Status__c = 'Completed';
                                            ownerAccount.GBD_Status__c = 'Completed';
                                            if(ownerAccount.Languages__c == null || ownerAccount.Languages__c == '')
                                            {
                                                ownerAccount.Languages__c = 'English';
                                            }
                                            update property;
                                            update owner_s;
                                            if(ownerAccount.id != null){
                                                update ownerAccount;
                                            }
                                        
                                            for(OwnerJSON2Apex.Phones phone : phone1 )
                                            {  
                                                ownerPhone = new Owner_Phone__c();
                                                String jabberPhone = String.valueof(phone.number_Z);
                                                String check = jabberPhone.substring(0,1);
                                                if(check.equals('0'))
                                                {
                                                    jabberPhone = jabberPhone.substring(1); 
                                                }
                                                else if(check.equals('+'))
                                                {
                                                    jabberPhone = jabberPhone.substring(2);
                                                }
                                                ownerPhone.Phone__c = String.valueof(jabberPhone);
                                                String ownerId =  owner_s.id;
                                                if(ownerId.length() >15)
                                                {
                                                    ownerId = ownerId.substring(0,15);
                                                }
                                                ownerPhone.Owner__c = ownerId;
                                                ownerPhone.ISPublic__c = true;
                                                ownerPhone.Origin__c = 'Reonomy';
                                                ownerPhone.External_ID__c = ownerId + ' ' +  String.valueof(phone.number_Z);
                                                //ownerPhoneList.add(ownerPhone);
                                                ownerPhoneList1.put(ownerPhone.External_ID__c,ownerPhone);
                                            }
                                            email1 = person.emails;
                                            for(OwnerJSON2Apex.Emails emails : email1 )
                                            {
                                                if(emails.address != null && emails.address != '')
                                                {
                                                    ownerEmail = new Owner_Email__c();
                                                    ownerEmail.Email__c = emails.address.toLowercase();
                                                    String ownerId =  owner_s.id;
                                                    if(ownerId.length() >15){
                                                        ownerId = ownerId.substring(0,15);
                                                    }
                                                    ownerEmail.Owner__c = ownerId;
                                                    ownerEmail.ISPublic__c = true;
                                                    ownerEmail.Origin__c = 'Reonomy';                                                    
                                                    ownerEmailList.add(ownerEmail);
                                                    ownerEmailList1.put(ownerEmail.Email__c,ownerEmail);
                                                } 
                                            }
                                            //End(Add emails)
                                        }
                                    } 
                                    //End(if contactType = 'Individual')
                                }
                            }
                            acc = [Select id,Name,ID_individual__c,Owner_Id__c,Status__c from Account where  ID_individual__c IN : erternalid or Owner_Id__c in : erternalid];
                            List<ID> accountids = new List<ID>();
                            
                            List<Property_Owner__c> PO =new List<Property_Owner__c>(); 
                            
                            for(Account acc1 : acc)
                            {
                                Property_Owner__c property_owner = new Property_Owner__c();
                                property_owner.External_ID__c =  String.valueof(property.id)+' '+String.valueof(acc1.id);
                                property_owner.Property__c= propertyID;
                                property_owner.Owners__c = acc1.Id; 
                                PO.add(property_owner);
                            }
                            upsert PO Property_Owner__c.Fields.External_ID__c;
                            ownerAccount.GBD_Status__c = 'Completed';
                            if(ownerAccount.Languages__c == null || ownerAccount.Languages__c == ''){
                                ownerAccount.Languages__c = 'English';
                            }
                            if(ownerAccount.id != null){
                                update ownerAccount;
                            }     
                        }
                    }
                    else
                    {
                        Account ownerAccount = new Account();
                        if(property.Title_Owner__c != null)
                        {
                            ownerAccount = [Select Id,Languages__c,Name,GBD_Status__c from Account where Id =: property.Title_Owner__c];  
                            ownerAccount.GBD_Status__c = 'Completed';
                            if(ownerAccount.Languages__c == null || ownerAccount.Languages__c == '')
                            {
                                ownerAccount.Languages__c = 'English';
                            }
                            if(ownerAccount.id != null){
                                update ownerAccount;
                            }
                        }       
                    }
                }
                else
                {
                    Account ownerAccount = new Account();
                    if(property.Title_Owner__c != null)
                    {
                        ownerAccount = [Select Id,Languages__c,Name,GBD_Status__c from Account where Id =: property.Title_Owner__c];  
                        ownerAccount.GBD_Status__c = 'Completed';
                        if(ownerAccount.Languages__c == null || ownerAccount.Languages__c == ''){
                            ownerAccount.Languages__c = 'English';
                        }
                        if(ownerAccount.id != null){
                            update ownerAccount;
                        }
                    }       
                }
            }   
            if(ownerPhoneList1 != null && ownerPhoneList1.size() > 0){
                List<Owner_Phone__c> opc = new List<Owner_Phone__c>();
                for(String us : ownerPhoneList1.keySet() ){
                    opc.add( ownerPhoneList1.get(us) );
                }
                upsert opc Owner_Phone__c.External_ID__c;
            }
            if(ownerEmailList1 != null && ownerEmailList1.size() > 0){
                List<Owner_Email__c> oec = new List<Owner_Email__c>();
                for(String us : ownerEmailList1.keySet() ){
                    oec.add( ownerEmailList1.get(us) );
                }
                try {
                  	upsert oec Owner_Email__c.Email__c;
                }
                catch(Exception e) {
                }
                
            }
            if(acc != null && acc.size()>0){
                update acc;
            }
        }
        else
        {
            Account ownerAccount = new Account();
            if(property.Title_Owner__c != null)
            {
                ownerAccount = [Select Id,Languages__c,Name,GBD_Status__c from Account where Id =: property.Title_Owner__c];  
                ownerAccount.GBD_Status__c = 'Completed';
                if(ownerAccount.Languages__c == null || ownerAccount.Languages__c == ''){
                    ownerAccount.Languages__c = 'English';
                }
                if(ownerAccount.id != null){
                    update ownerAccount;
                }
            }
        }
            
    }
    public static List<Contact> persons(OwnerJSON2Apex.Contacts maxContact1 , ID accID , String propertyID)
    {
        ownerPhone1 = new Owner_Phone__c();
        ownerEmail1 = new Owner_Email__c();
         String dis;
         String externalID;
         List<Contact> sfcontacts = new List<Contact>();
         List<OwnerJSON2Apex.Persons> persons = maxContact1.persons;
         for(OwnerJSON2Apex.Persons person : persons)
         {
            ownerSaleforce = new Account();
            Contact contactSaleforce = new Contact();
            contactSaleforce.AccountId = accID;
             if(person.first_name != '' && person.first_name != null )
             {
                 if(person.first_name.length() > 39 ){
                    String a =  person.first_name.substring(0,38);
                    contactSaleforce.FirstName = a; 
                 }else{
                      contactSaleforce.FirstName = person.first_name;

                 }
              }
             if(person.last_name != '' && person.last_name != null )
             {
                 if(person.last_name .length() > 39 ){
                    String a =  person.last_name.substring(0,38);
                    contactSaleforce.LastName = a; 
                 }else{
                      contactSaleforce.LastName = person.last_name;

                 }
                 
             }
             else if(person.first_name != '' && person.first_name != null)
             {
                 if(person.first_name.length() > 39 ){
                    String a =  person.first_name.substring(0,38);
                    contactSaleforce.FirstName = a; 
                 }else{
                      contactSaleforce.FirstName = person.first_name;

                 }
             }
             if(person.display != '' && person.display  != null  )
             {
                 contactSaleforce.Display__c = person.display;
                 if(person.display.contains(' '))
                 {
                     String displays = person.display;
                     if(displays.contains(' ')){
                        List<String> display = person.display.split(' ', 2);
                        if(person.first_name == null )
                        {
                            if(display[1].length() > 39 ){
                                String a =  display[1].substring(0,38);
                                contactSaleforce.FirstName = a; 
                             }else{
                                  contactSaleforce.FirstName = display[1];
            
                             }
                        }
                        if(person.last_name == null )
                        {
                            if(display[0].length() > 39 ){
                                String a =  display[0].substring(0,38);
                                contactSaleforce.LastName = a; 
                             }else{
                                  contactSaleforce.LastName = display[0];
            
                             }
                        }
                        dis =  display[1] +  display[0];
                     }
                     else
                     {
                        if(person.display.length() > 39 ){
                            String a =  person.display.substring(0,38);
                            contactSaleforce.LastName= a; 
                         }else{
                              contactSaleforce.LastName = person.display;
        
                         }
                     }
                 }
                 else
                 {
                    if(person.first_name == null )
                    {
                        if(person.display.length() > 39 ){
                            String a =  person.display.substring(0,38);
                            contactSaleforce.LastName = a; 
                         }else{
                              contactSaleforce.LastName = person.display;
        
                         }
                     dis = person.display;   
                    }    
                 }
                  
             }
             
             addressDetail1 =person.addresses;
             Integer addressCounter = 0;
             for(OwnerJSON2Apex.Addresses addressDetails:addressDetail1 )
             {
                 if(addressCounter == 0)
                 {
                     if(addressDetails.city != null && addressDetails.city !='')
                     {
                         contactSaleforce.MailingCity = addressDetails.city;
                     }
                     if(addressDetails.line1 != null && addressDetails.line1 != '')
                     {
                         contactSaleforce.MailingStreet = addressDetails.line1;
                     }
                     if(addressDetails.postal_code != null && addressDetails.postal_code != '' )
                     {
                         contactSaleforce.MailingPostalCode = addressDetails.postal_code;
                     }
                     if(addressDetails.state_code != null && addressDetails.state_code !='')
                     {
                         contactSaleforce.MailingState = addressDetails.state_code;
                     }
                 }    
                 else if(addressCounter == 1)
                 {
                     if(addressDetails.city != null && addressDetails.city !='')
                     {
                         contactSaleforce.OtherCity = addressDetails.city;
                     }  
                     if(addressDetails.line1 != null && addressDetails.line1 != '')
                     {
                         contactSaleforce.OtherStreet = addressDetails.line1;
                     }
                     if(addressDetails.postal_code != null && addressDetails.postal_code != '' )
                     {
                         contactSaleforce.OtherPostalCode = addressDetails.postal_code;
                     }
                     if(addressDetails.state_code != null && addressDetails.state_code !='')
                     {
                         contactSaleforce.OtherStreet = addressDetails.state_code;
                     }    
                 }
                 else if(addressCounter >1)
                 {     
                    
                     addressarea = addressarea + ' ' ;
                     if(addressDetails.city != null && addressDetails.city !='')
                     {
                         addressarea = addressarea + 'City:'+' ' +addressDetails.city + ' ';
                     }
                     if(addressDetails.line1 != null && addressDetails.line1 != '')
                     {
                         addressarea = addressarea + 'Line1:'+' '+addressDetails.line1 + ' ';
                     }
                     if(addressDetails.postal_code != null && addressDetails.postal_code != '' )
                     {
                         addressarea = addressarea + 'Postal_Code:'+' '+addressDetails.postal_code + ' ';
                     }
                     if(addressDetails.state_code != null && addressDetails.state_code !='')
                     {
                         addressarea = addressarea + 'State_Code:'+' '+addressDetails.state_code + ' '+',';
                     }    
                 }
                 addressCounter++; 
                 contactSaleforce.Address__c = addressarea;
             }
             List<OwnerJSON2Apex.Phones> phone1 =person.phones;
             for(OwnerJSON2Apex.Phones phone : phone1 )
             {  
                 ownerPhone1 = new Owner_Phone__c();
                 String jabberPhone = String.valueof(phone.number_Z);
                 String check = jabberPhone.substring(0,1);
                 if(check.equals('0'))
                 {
                     jabberPhone = jabberPhone.substring(1); 
                 }
                 else if(check.equals('+'))
                 {
                     jabberPhone = jabberPhone.substring(2);
                 }
                 ownerPhone1.Phone__c = String.valueof(jabberPhone);
                 String ownerId =  accID;
                 if(ownerId.length() >15)
                 {
                     ownerId = ownerId.substring(0,15);
                 }
                 ownerPhone1.Owner__c = ownerId;
                 ownerPhone1.ISPublic__c = true;
                 ownerPhone1.Origin__c = 'Reonomy';                                                    
                 ownerPhone1.External_ID__c = ownerId + ' ' +  String.valueof(phone.number_Z);
                 ownerPhoneList1.put(ownerPhone1.External_ID__c,ownerPhone1);
             }
             //Start(Add emails)
             email1 = person.emails;
             for(OwnerJSON2Apex.Emails emails : email1 )
             {
                 if(emails.address != null && emails.address != '')
                 {
                     ownerEmail1 = new Owner_Email__c();
                     ownerEmail1.Email__c = emails.address;
                     String ownerId =  accID;
                     if(ownerId.length() >15)
                     {
                         ownerId = ownerId.substring(0,15);
                     }
                     ownerEmail1.Owner__c = ownerId;
                     ownerEmail1.ISPublic__c = true;
                     ownerEmail1.Origin__c = 'Reonomy';   
                     ownerEmailList1.put(ownerEmail1.Email__c,ownerEmail1);
                 } 
             }
             //End(Add emails)
             phoneCounter = 0;
             List<OwnerJSON2Apex.Phones> phone11 =person.phones;
             for(OwnerJSON2Apex.Phones phone : phone11 )
            {   
                phoneCounter++;
            }
            if(ownerPhoneCheck == false)
            {
                if(phoneCounter > 0)
                {
                    ownerPhoneCheck = true;
                }
            }
           
             nophonecheck = phoneCounter;
            
             /*List<OwnerJSON2Apex.Emails>*/
             for(OwnerJSON2Apex.Emails email : email1 )
             {
                 if(email.address != null && email.address != '')
                 {
                     contactSaleforce.Email =email.address;
                 }  
                 
             }
             
             if( person.match_score != null )
             {
                 contactSaleforce.Match_Score__c = person.match_score;
             }
              if( person.id != null && person.id != '' )
             {
                 contactSaleforce.Reonomy_ID__c = person.id;
             }
           
                 if(person.first_name != '' && person.first_name != null && person.last_name != '' && person.last_name != null )
                 {
                     externalID = person.first_name +person.last_name+String.valueOf(externalidcontact);
                 }
                 else if(person.first_name != '' && person.first_name != null )
                 {
                     externalID = person.first_name+String.valueOf(externalidcontact);
                 }
                 else if(person.last_name != '' && person.last_name != null )
                 {
                     externalID = person.last_name+String.valueOf(externalidcontact);
                 }
                 else if(person.display != '' && person.display  != null  )
                 {
                     
                     contactSaleforce.Display__c = person.display;
                     if(person.display.contains(' '))
                 {
                 List<String> display = person.display.split(' ', 2);
                     externalID =  display[1] +  display[0]+String.valueOf(externalidcontact);    
                 }
                 else
                 {
                    externalID = person.display+String.valueOf(externalidcontact); 
                 }
                 }
            contactSaleforce.ID__c = externalID;
            externalidcontact++; 
            sfcontacts.add(contactSaleforce);
         }
        return sfcontacts;
    }
    @future(callout=true)
    public static void getMortgages(String a2,String propertyid)
    {
        HttpRequest reqmortgages = senerateHTTPRequest('/property/' + a2 + '/mortgages');//new HttpRequest ();
         
            // Create a new http object to send the request object
            // A response object is generated as a result of the request  
           
            Http httpmortgages = new Http ();
            if(!Test.isRunningTest())
            {
              HTTPResponse resmortgages = httpmortgages.send (reqmortgages);
              resJsonmortgages = resmortgages.getBody ();
              mortgagesDetail = MortgagesJSON2Apex.parse (resJsonmortgages);
            }
        if(resJsonmortgages != '' && resJsonmortgages != null && mortgagesDetail!=null)
        {
            if(mortgagesDetail.mortgages != null)
            {
                List<Mortgage__c> mortgages = new List<Mortgage__c>();
                List<MortgagesJSON2Apex.Mortgages> mortgageData = mortgagesDetail.mortgages;
                for(MortgagesJSON2Apex.Mortgages mortgage : mortgageData )
                {
                    mortgageSaleforce = new Mortgage__c();
                    if(mortgagesDetail.mortgages_update_time != null && mortgagesDetail.mortgages_update_time != '' )
                    {
                       mortgageSaleforce.Mortgages_Update_Time__c = date.valueOf(mortgagesDetail.mortgages_update_time); 
                    }
                    if(mortgage.borrower_full_name != null && mortgage.recording_date != null &&
                       mortgage.mortgage_amount != null ||(mortgage.borrower_full_name != ''
                       || mortgage.recording_date != '' || mortgage.mortgage_amount != ''))
                    {
                        String name = mortgage.borrower_full_name +' '+ '|'+' '+mortgage.recording_date+' '+ '|' +' '+'$'+mortgage.mortgage_amount ;
                        if(name.length()>80)
                        {
                            String recordingdatemortgageamountcount =' '+ '|'+' '+mortgage.recording_date+' '+ '|' +' '+'$'+mortgage.mortgage_amount ;
                            Integer stringcount = 80-recordingdatemortgageamountcount.length();
                            String borrower_full_name = mortgage.borrower_full_name;
                            borrower_full_name = borrower_full_name.substring(0,stringcount-7);
                            name = borrower_full_name+'...'+recordingdatemortgageamountcount;    
                           mortgageSaleforce.Name = name; 
                        }else{
                         mortgageSaleforce.Name = mortgage.borrower_full_name +' '+ '|'+' '+mortgage.recording_date+' '+ '|' +' '+'$'+mortgage.mortgage_amount ; 
                        }  
                    }
                    if (mortgage.borrower_full_name != null && mortgage.borrower_full_name != '') 
                    {
                        mortgageSaleforce.Borrower_Full_Name__c = mortgage.borrower_full_name;
                    }
                    if(mortgage.book_page != null && mortgage.book_page != '')
                    {
                        mortgageSaleforce.Book_Page__c = mortgage.book_page;
                    }
                    if(mortgage.cash_mortgage_purchase != null && mortgage.cash_mortgage_purchase != '')
                    {
                        mortgageSaleforce.Cash_Mortgage_Purchase__c = mortgage.cash_mortgage_purchase;
                    }
                    if(mortgage.construction_loan != null && mortgage.construction_loan != '')
                    {
                        mortgageSaleforce.Construction_Loan__c = mortgage.construction_loan;
                    }
                    if(mortgage.crfn_id != null && mortgage.crfn_id != '')
                    {
                        mortgageSaleforce.Crfn_Id__c = mortgage.crfn_id;
                    }
                    if(mortgage.document_number != null && mortgage.document_number != '')
                    {
                        mortgageSaleforce.Document_Number__c= mortgage.document_number;
                    }
                    if(mortgage.document_type != null && mortgage.document_type != '')
                    {
                        mortgageSaleforce.Document_Type__c= mortgage.document_type;
                    }
                    if(mortgage.lender_entity_type != null && mortgage.lender_entity_type != '')
                    {
                        mortgageSaleforce.Lender_Entity_Type__c= mortgage.lender_entity_type;
                    }
                    if(mortgage.lender_name != null && mortgage.lender_name != '')
                    {
                        mortgageSaleforce.Lender_Name__c= mortgage.lender_name;
                    }
                    if(mortgage.mortgage_amount != null && mortgage.mortgage_amount != '')
                    {
                        mortgageSaleforce.Mortgage_Amount__c= decimal.valueOf(mortgage.mortgage_amount);
                    }
                    if(mortgage.mortgage_id != null && mortgage.mortgage_id != '')
                    {
                        mortgageSaleforce.Mortgage_Id__c = mortgage.mortgage_id;
                    }
                    if(mortgage.mortgage_interest_rate_type != null && mortgage.mortgage_interest_rate_type != '')
                    {
                        mortgageSaleforce.Mortgage_Interest_Rate_Type__c = mortgage.mortgage_interest_rate_type;
                    }
                    if(mortgage.mortgage_interest_rate_type != null && mortgage.mortgage_interest_rate_type != '')
                    {
                        mortgageSaleforce.Mortgage_Interest_Rate_Type__c = mortgage.mortgage_interest_rate_type;
                    }
                    if(mortgage.mortgage_interest_rate_type != null && mortgage.mortgage_interest_rate_type != '')
                    {
                        mortgageSaleforce.Mortgage_Interest_Rate_Type__c = mortgage.mortgage_interest_rate_type;
                    }
                    if(mortgage.mortgage_type != null && mortgage.mortgage_type != '')
                    {
                        mortgageSaleforce.Mortgage_Type__c = mortgage.mortgage_type;
                    }
                    if(mortgage.note_holder != null && mortgage.note_holder != '')
                    {
                        mortgageSaleforce.Note_Holder__c = mortgage.note_holder;
                    }
                    if(mortgage.recording_date != null && mortgage.recording_date != '')
                    {
                        mortgageSaleforce.Recording_Date__c = date.valueof(mortgage.recording_date);
                    }
                    if(mortgage.refi_flag != null && mortgage.refi_flag != '')
                    {
                        mortgageSaleforce.Refi_Flag__c = mortgage.refi_flag;
                    }
                    if(mortgage.seller_carry_back != null && mortgage.seller_carry_back != '')
                    {
                        mortgageSaleforce.Seller_Carry_Back__c = mortgage.seller_carry_back;
                    }
                    if(mortgage.signatory1 != null && mortgage.signatory1 != '')
                    {
                        mortgageSaleforce.Signatory1__c = mortgage.signatory1;
                    }
                    if(mortgage.signatory1_title != null && mortgage.signatory1_title != '')
                    {
                        mortgageSaleforce.Signatory1_Title__c = mortgage.signatory1_title;
                    }
                    if(mortgage.signatory2 != null && mortgage.signatory2 != '')
                    {
                        mortgageSaleforce.Signatory2__c = mortgage.signatory2;
                    }
                    if(mortgage.source_doc != null && mortgage.source_doc != '')
                    {
                        mortgageSaleforce.Source_Doc__c = mortgage.source_doc;
                    }
                    if(mortgage.transaction_type != null && mortgage.transaction_type != '')
                    {
                        mortgageSaleforce.Transaction_Type__c = mortgage.transaction_type;
                    }
                    if(mortgage.due_date!= null && mortgage.due_date != '')
                    {
                        mortgageSaleforce.Due_Date__c = date.valueof(mortgage.due_date);
                    }
                    if(mortgage.foreclosure!= null && mortgage.foreclosure != '')
                    {
                        mortgageSaleforce.Foreclosure__c = mortgage.foreclosure;
                    }
                    if(mortgage.rate!= null && mortgage.rate != '')
                    {
                        mortgageSaleforce.Rate__c = mortgage.rate;
                    }
                    if(mortgage.rate!= null && mortgage.rate != '')
                    {
                        mortgageSaleforce.Rate__c = mortgage.rate;
                    }
                    if(mortgage.signatory2_title!= null && mortgage.signatory2_title != '')
                    {
                        mortgageSaleforce.Signatory2_Title__c = mortgage.signatory2_title;
                    }
                    if(mortgage.term_months != null && mortgage.term_months != '')
                    {
                        mortgageSaleforce.Term_Months__c = decimal.valueOf(mortgage.term_months);
                    }
                    if(propertyid != null && propertyid != '')
                    {
                        mortgageSaleforce.Property__c = propertyid;
                    }
                    mortgages.add(mortgageSaleforce);                  
                } 
              
                Database.UpsertResult[] srList = Database.upsert(mortgages,Mortgage__c.Fields.Mortgage_Id__c,false);
            }
        }
    }
    @future(callout=true)
    public static void getSales(String a3,String propertyid)
    {
        HttpRequest reqsales = senerateHTTPRequest('/property/' + a3 + '/sales');// new HttpRequest ();
            
            Http httpsales = new Http ();
            if(!Test.isRunningTest())
            {
              HTTPResponse ressales = httpsales.send(reqsales);
              resJsonsales = ressales.getBody ();
              salesDetail = SalesJSON2Apex.parse (resJsonsales);
            }
            if(resJsonsales != '' && salesDetail != null && resJsonsales != null)
            {
                List<Sale__c> sales = new List<Sale__c>();
               if(salesDetail.sales != null){
                List<SalesJSON2Apex.Sales> saleData = salesDetail.sales;
                for(SalesJSON2Apex.Sales sale : saleData )
                {  
                    saleSaleforce = new Sale__c();
                    if(salesDetail.sale_update_time != null && salesDetail.sale_update_time != '')
                    {
                        saleSaleforce.Sale_Update_Time__c = date.valueOf(salesDetail.sale_update_time);
                    }
                    if(sale.sellers != null && sale.sale_date != null && sale.sale_amount != null
                       ||( sale.sale_date != ''|| sale.sale_amount !=''))
                    {
                        String name = string.join(sale.sellers,',')+' '+'|'+' '+sale.sale_date+' '+'|'+' '+'$'+sale.sale_amount ;
                        
                        if(name.length()>80)
                        {
                            String saledatesaleamountcount = ' '+'|'+' '+sale.sale_date+' '+'|'+' '+'$'+sale.sale_amount ;
                            
                            Integer stringcount = 80-saledatesaleamountcount.length();
                            String sellers = string.join(sale.sellers,',');
                            
                            sellers = sellers.substring(0,stringcount-5);
                            name = sellers+'...'+saledatesaleamountcount;    
                           saleSaleforce.Name = name;
                        }else{
                            saleSaleforce.Name = string.join(sale.sellers,',')+' '+'|'+' '+sale.sale_date+' '+'|'+' '+'$'+sale.sale_amount ; 
                        }
                        
                    }
                    if(propertyid != null && propertyid !='')
                    {
                        saleSaleforce.Property__c = propertyid;
                    }
                    if(sale.book_page != null && sale.book_page !='')
                    {
                        saleSaleforce.Book_page__c = sale.book_page;
                    }
                    if(sale.buyers != null)
                    {
                        saleSaleforce.Buyers__c = string.join(sale.buyers,',');
                    }
                    if(sale.cash_mortgage_purchase != null && sale.cash_mortgage_purchase !='')
                    {
                        saleSaleforce.Cash_Mortgage_Purchase__c = boolean.valueof(sale.cash_mortgage_purchase);
                    }
                    if(sale.document_number != null && sale.document_number != '')
                    {
                        saleSaleforce.Document_Number__c = sale.document_number;
                    }
                    if(sale.document_type != null && sale.document_type != '')
                    {
                        saleSaleforce.Document_Type__c = sale.document_type;
                    }
                    if(sale.multi_properties_sale_flag != null && sale.multi_properties_sale_flag != '')
                    {
                        saleSaleforce.Multi_Properties_Sale_Flag__c = boolean.valueOf(sale.multi_properties_sale_flag);
                    }
                    if(sale.recording_date != null && sale.recording_date != '')
                    {
                        saleSaleforce.Recording_Date__c = date.valueOf(sale.recording_date);
                    }
                    if(sale.sale_amount != null && sale.sale_amount != '')
                    {
                        saleSaleforce.Sale_Amount__c = decimal.valueOf(sale.sale_amount);
                    }
                    if(sale.sale_date != null && sale.sale_date != '')
                    {
                        saleSaleforce.Sale_Date__c = date.valueOf(sale.sale_date);
                    }
                    if(sale.sales_id != null && sale.sales_id != '')
                    {
                        saleSaleforce.Sales_Id__c = sale.sales_id;
                    }
                    if(sale.sellers != null)
                    {
                        saleSaleforce.Seller__c = string.join(sale.sellers,',');
                    }
                    if(sale.sf_of_building_area != null && sale.sf_of_building_area != '')
                    {
                        saleSaleforce.Sf_Of_Building_Area__c = decimal.valueOf(sale.sf_of_building_area);
                    } 
                    if(sale.sf_of_lot_area != null && sale.sf_of_lot_area  != '')
                    {
                        saleSaleforce.Sf_Of_Lot_Area__c = decimal.valueOf(sale.sf_of_lot_area );
                    }
                    if(sale.source_doc != null && sale.source_doc  != '')
                    {
                        saleSaleforce.Source_Doc__c = sale.source_doc;
                    }
                    if(sale.transaction_type != null && sale.transaction_type  != '')
                    {
                        saleSaleforce.Transaction_Type__c = sale.transaction_type;
                    }
                    if(sale.acris_id != null && sale.acris_id  != '')
                    {
                        saleSaleforce.Acris_Id__c = sale.acris_id;
                    }
                    if(sale.foreclosed != null && sale.foreclosed  != '')
                    {
                        saleSaleforce.Foreclosed__c = boolean.valueOf(sale.foreclosed) ;
                    }
                    if(sale.per_residential_unit != null && sale.per_residential_unit  != '')
                    {
                        saleSaleforce.Per_Residential_Unit__c = decimal.valueOf(sale.per_residential_unit) ;
                    }
                    if(sale.percent_transferred != null && sale.percent_transferred  != '')
                    {
                        saleSaleforce.Percent_Transferred__c = decimal.valueOf(sale.percent_transferred) ;
                    } 
                    if(sale.buyers_formatted != null){
                        List<SalesJSON2Apex.Buyers_formatted> buyerformatted = sale.buyers_formatted;
                        for(SalesJSON2Apex.Buyers_formatted buyerfor :buyerformatted )
                        {
                            if(buyerfor.name != null && buyerfor.name != '')
                            {
                                saleSaleforce.Buyers_Formatted_Name__c = buyerfor.name;
                            }
                            if(buyerfor.type_Z != null && buyerfor.type_Z  != '')
                            {
                                saleSaleforce.Buyers_Formatted_Type__c = buyerfor.type_Z ;
                            }
                            
                        }   
                    }                    
                    if(sale.sellers_formatted != null){
                        List<SalesJSON2Apex.Buyers_formatted> sellerformatted = sale.sellers_formatted;
                        for(SalesJSON2Apex.Buyers_formatted sellerfor :sellerformatted )
                        {
                            if(sellerfor.name != null && sellerfor.name != '')
                            {
                                saleSaleforce.Sellers_Formatted_Name__c = sellerfor.name;
                            }
                            if(sellerfor.type_Z != null && sellerfor.type_Z  != '')
                            {
                                saleSaleforce.Sellers_Formatted_Type__c = sellerfor.type_Z ;
                            }
                            
                        }    
                    }
                    sales.add(saleSaleforce);
                    
                } 
                upsert sales Sale__c.Fields.Sales_Id__c;    
               }
                
            }
    }
    @future(callout=true)
    public static void getTaxes(String a4, String propertyid)
    {
         HttpRequest reqtaxes = senerateHTTPRequest('/property/' + a4 + '/taxes');//new HttpRequest ();
            Http httptaxes = new Http ();
            if(!Test.isRunningTest())
            {
              HTTPResponse restaxes = httptaxes.send (reqtaxes);
              resJsontaxes = restaxes.getBody ();
              taxesDetail = TaxesJSON2Apex.parse (resJsontaxes);
            }
            
        if(resJsontaxes != '' && taxesDetail != null && resJsontaxes != null )
        {
           if(taxesDetail.taxes != null)
           {
               List<Taxe__c> taxes = new List<Taxe__c>();
                List<TaxesJSON2Apex.Taxes> taxData = taxesDetail.taxes;
            for(TaxesJSON2Apex.Taxes tax : taxData )
            {
                taxSaleforce = new Taxe__c();
                if(propertyid != null && propertyid != '' )
                {
                   taxSaleforce.Property__c = propertyid; 
                }
                if(propertyid != null && propertyid != '' || tax.amount != null && tax.amount != '' || tax.year != null && tax.year !='')
                {
                   taxSaleforce.External_ID__c = propertyid + tax.amount + tax.year ;
                }
                if(taxesDetail.tax_update_time != null && taxesDetail.tax_update_time != '' )
                {
                   taxSaleforce.Tax_update_time__c = date.valueOf(taxesDetail.tax_update_time); 
                }
                if(tax.amount != null && tax.amount != '' )
                {
                   taxSaleforce.Amount__c = decimal.valueOf(tax.amount); 
                }
                if(tax.assessed_improvement_value != null && tax.assessed_improvement_value != '' )
                {
                   taxSaleforce.Assessed_Improvement_Value__c = decimal.valueOf(tax.assessed_improvement_value); 
                }
                if(tax.improvement_market_value != null && tax.improvement_market_value != '' )
                {
                   taxSaleforce.Improvement_Market_Value__c = decimal.valueOf(tax.improvement_market_value ); 
                }
                if(tax.land_market_value != null && tax.land_market_value != '' )
                {
                   taxSaleforce.Land_Market_Value__c = decimal.valueOf(tax.land_market_value ); 
                }
                if(tax.tax_change_percentage != null && tax.tax_change_percentage != '' )
                {
                   taxSaleforce.Tax_Change_Percentage__c = tax.tax_change_percentage; 
                }
                if(tax.total_assessed_value != null && tax.total_assessed_value != '' )
                {
                   taxSaleforce.Total_Assessed_Value__c = decimal.valueOf(tax.total_assessed_value ); 
                }  
                if(tax.total_market_value != null && tax.total_market_value != '' )
                {
                   taxSaleforce.Total_Market_Value__c = decimal.valueOf(tax.total_market_value ); 
                }
                if(tax.total_market_value != null && tax.total_market_value != '' )
                {
                   taxSaleforce.Total_Market_Value__c = decimal.valueOf(tax.total_market_value ); 
                }
                if(tax.year != null && tax.year !='')
                {
                    taxSaleforce.Year__c = tax.year;
                }
                if(tax.year != null && tax.total_assessed_value != null && tax.amount != null ||(tax.year !=''  || tax.amount != ''  || tax.total_assessed_value != '' ))
                {
                    taxSaleforce.Name = tax.year+' '+'|'+' '+'$'+tax.amount+' '+'|'+' '+'$'+tax.total_assessed_value; 
                }
                taxes.add(taxSaleforce);
                
             }
            upsert taxes Taxe__c.Fields.External_ID__c;   
           }
            
        }
    }
}