trigger PropertyTrigger on Property__c (after update,before update) {
    if(trigger.isAfter && Trigger.Isupdate)
    {    
        List<Id> PropertyIds = new List<Id>();
        for(Property__c P: Trigger.New){
            //P.Name = P.Name.replace('   ', ' ');
            //P.Name = P.Name.replace('  ', ' ');
            if(P.Is_All_Owner_Bad__c == True){
                PropertyIds.add(P.Id);
            }
        }
        if(PropertyIds.size() > 0){
            if(System.IsBatch() == false && System.isFuture() == false){
                system.debug('future called>>>>>>');
                AccountPropertyFutureClass.UpdateOwners(PropertyIds);
            }
        }
    }
        if(Trigger.isBefore && Trigger.Isupdate)
    {    
        
        for (Property__c Prop: Trigger.new) { 
        if ((Prop.Title_Geolocation__Latitude__s == Null && Prop.Title_Geolocation__Longitude__s == Null) && (Prop.Reonomy_GeoLocation__Latitude__s != Null && Prop.Reonomy_GeoLocation__Longitude__s!= Null) && Prop.new_property__c=='yes' ) { 
        Prop.Title_Geolocation__Longitude__s=Prop.Reonomy_GeoLocation__Longitude__s;
        Prop.Title_Geolocation__Latitude__s=Prop.Reonomy_GeoLocation__Latitude__s;
        } 
    } 

        for(property__c property: Trigger.new){
        property__c oldRecord= Trigger.oldMap.get(property.Id);
        if(oldRecord != Null)
        {
        if(oldRecord.Title_Address_Number__c != property.Title_Address_Number__c || oldRecord.Title_Street_Prefix__c != property.Title_Street_Prefix__c || oldRecord.Title_Street__c != property.Title_Street__c || oldRecord.Title_City__c != property.Title_City__c || oldRecord.Title_Number_of_Units__c!= property.Title_Number_of_Units__c || oldRecord.Title_Building_Area__c != property.Title_Building_Area__c || oldRecord.Title_Year_built__c != property.Title_Year_built__c)
        {
        string customName='';
            if(property.Title_Address_Number__c != Null)
            {
                customName=property.Title_Address_Number__c +' ';
            }
            if(property.Title_Street_Prefix__c != Null)
            {
            customName+=property.Title_Street_Prefix__c +' ';
            }
            if(property.Title_Street__c != Null)
            {
            customName+=property.Title_Street__c;
            }
            if(property.Title_City__c != Null)
            {
            customName+=(property.Title_Street__c != Null ? ' - '+property.Title_City__c : property.Title_City__c);
            }
    if(property.Title_Number_of_Units__c != Null || property.Title_Building_Area__c != Null || property.Title_Year_built__c != Null)
    {
    customName+='(';
        if(property.Title_Number_of_Units__c != Null)
            {
            customName+=property.Title_Number_of_Units__c + ' Unit' ;
            }   

        if(property.Title_Building_Area__c != Null)
            {
            customName+=property.Title_Number_of_Units__c!= Null ? ', '+ property.Title_Building_Area__c+' SF':property.Title_Building_Area__c+' SF';
            }

        if(property.Title_Year_built__c!= Null)
            {
            
            customName+=property.Title_Building_Area__c!= Null || property.Title_Number_of_Units__c!= Null ? ', '+property.Title_Year_built__c : property.Title_Year_built__c;
            }
    customName+=')';
    }           
    property.Name = customName;     
        
        }
        }
        }
    }
    }