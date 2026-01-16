public class OwnerStatusController {

   public static Integer DoPropertySearchOnlyCount(String Keyword, String City, String ZipCode, String NoOfUnits, String NoOfUnitsTo, String YearBuilt,
                                String YearBuiltTo, String Zoning, String BuildingRSF,String BuildingRSFTo, String Status, String AttemptedDate, String AttemptedDateTo,
                                 String LastContactDate,String LastContactDateTo, String NoOfPropertyOwned, String NoOfPropertyOwnedTo, String NoOfPropertyInResult, String OutofAreaOwned, 
                                 String NoOfMonthsOwned, String Market, String Neighborhood, String pageNo, Set<String> ownersId,Set<String> ownersAttemptId,
                                boolean isPhone,boolean isSpanish,boolean isBeach, String sorfFieldName, String sortType, boolean isOnwerAttemptInclude , boolean isOnwerStatusInclude )
    {
        try{
            String subq = ''; String query = '';          
            if(Keyword!=null && Keyword!=''){
                subq += ' AND (Name LIKE ' + '\'%' + Keyword + '%\'';
                subq += ' OR  Title_Street__c     Like ' + '\'%' + Keyword + '%\'';
                subq += ' OR  Title_State__c      Like ' + '\'%' + Keyword + '%\'';
                subq += ' OR  FullAddressTitle__c Like ' + '\'%' + Keyword + '%\'';
                subq += ' OR  Title_Owner__r.Name     Like ' + '\'%' + Keyword + '%\'';
                subq += ' ) ';
            }   
            if(City!=null && City!=''){              
                List<String> ListofCities =  City.split(',');
                subq += ' AND Title_City__c IN ( '; 
                for(string s: ListofCities){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                system.debug(subq + ' subq  cityies <><><>');
                
            }
            if(ZipCode!=null && ZipCode!=''){    
                List<String> ListofZipCodes =  ZipCode.split(',');
                subq += ' AND Title_Zip_Code__c  IN ( '; 
                for(string s: ListofZipCodes){
                   subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                system.debug(subq + ' subq zipcodes <><><>');
            }
            
            if(ownersAttemptId != null && ownersAttemptId.size() > 0 && isOnwerAttemptInclude){
                subq += ' AND Title_Owner__c ';
                subq += ' IN ( ';                
                for(string s: ownersAttemptId ){
                    subq +=  '\'' + s + '\'' + ',';
                }
                subq = subq.removeEnd(',');
                subq += ' ) ';
                
            }
            if(Status!=null && Status!='')
            {
                if(Status == 'Unreachable w/ Provided Info'){
                    subq += ' AND Title_Owner__r.Status__c = ' + '\'' + Status + '\'' ;                    

                }else{
                    if(ownersId.size() > 0){
                        subq += ' AND Title_Owner__c ';
                        if(Status == 'Open'){
                            subq += ' Not ';
                        }
                        subq += ' IN ( '; 
                        System.debug('ownersId????'+ownersId);
                        if(ownersAttemptId.size() > 0){
                            System.debug('ownersAttemptId????'+ownersAttemptId);
                            for(string s: ownersId ){
                                for(string s1: ownersAttemptId ){                                   
                                    subq +=  '\'' + s + '\'' + ',';                                                  
                                }
                            }                                                      
                        } 
                        else{
                            for(string s: ownersId ){
                                subq +=  '\'' + s + '\'' + ',';
                            }
                        }                       
                        subq = subq.removeEnd(',');
                        subq += ' ) ';
                        if(Status == 'Open'){
                            subq += ' AND Title_Owner__r.Status__c <> \'Unreachable w/ Provided Info\' ';
                        }
                    }
                    else{
                        subq += ' AND Title_Owner__r.Status__c = ' + '\'' + Status + '\' AND Title_Owner__r.Status__c <> \'Unreachable w/ Provided Info\'' ;
                    }
                }                             
            }
            else{
                if(ownersId.size() > 0 && isOnwerStatusInclude){subq += ' AND Title_Owner__c ';subq += ' IN ( '; if(ownersAttemptId.size() > 0){for(string s: ownersId ){for(string s1: ownersAttemptId ){if(s == s1){subq +=  '\'' + s + '\'' + ',';
                                    }                                       
                                }
                            }                                       
                        } 
                        else{for(string s: ownersId ){subq +=  '\'' + s + '\'' + ',';
                           }
                        }subq = subq.removeEnd(',');subq += ' ) ';
                    
                }
                
            }
            
            
            if(NoOfUnits!=null && NoOfUnits!=''){
                NoOfUnits = NoOfUnits.replace(',' , '');subq += ' AND Title_Number_of_Units__c >= ' + NoOfUnits;
                }
            if(NoOfUnitsTo!=null && NoOfUnitsTo!=''){
                NoOfUnitsTo = NoOfUnitsTo.replace(',' , '');subq += ' AND  Title_Number_of_Units__c <= ' + NoOfUnitsTo;
            }
            if(YearBuilt!=null && YearBuilt!=''){
                YearBuilt = YearBuilt.replace(',' , '');subq += ' AND Formula_Title_Year_built__c>= ' + YearBuilt;
            }
            if(YearBuiltTo!=null && YearBuiltTo!=''){    
                YearBuiltTo= YearBuiltTo.replace(',' , '');subq += ' AND Formula_Title_Year_built__c<= ' + YearBuiltTo;
                }
            if(Zoning!=null && Zoning!=''){
                subq += ' AND Title_Zoning__c = ' + '\'' +Zoning + '\'';
                            }
            if(BuildingRSF!=null && BuildingRSF!=''){BuildingRSF = BuildingRSF.replace(',' , '');subq += ' AND Reonomy_Sf_of_Building_Area__c >= ' + BuildingRSF;
            }
            if(BuildingRSFTo!=null && BuildingRSFTo!=''){BuildingRSFTo = BuildingRSFTo.replace(',' , '');subq += ' AND Reonomy_Sf_of_Building_Area__c <= ' + BuildingRSFTo;
            }
            if(NoOfPropertyOwned!=null && NoOfPropertyOwned!=''){NoOfPropertyOwned = NoOfPropertyOwned.replace(',' , '');subq += ' AND Title_Owner__r.Title_of_Properties_Owned__c >= ' + NoOfPropertyOwned;
            }
            if(NoOfPropertyOwnedTo !=null && NoOfPropertyOwnedTo !=''){NoOfPropertyOwnedTo= NoOfPropertyOwnedTo.replace(',' , '');subq += ' AND Title_Owner__r.Title_of_Properties_Owned__c <= ' + NoOfPropertyOwnedTo;
            }
            
            if(isPhone == true){subq += ' AND ((Title_Owner__r.Phone <> null) OR (Title_Owner__r.Title_Phone2__c <> null) OR (Title_Owner__r.Title_Phone3__c <> null) OR (Title_Owner__r.Title_Phone4__c <> null))';
            }
            if(isSpanish == true){subq += ' AND (Title_Owner__r.Languages__c = \'Spanish\')';
            }
            else if(isSpanish == false){
                subq += ' AND (Title_Owner__r.Languages__c = \'English\')';
            }
            
            if(isBeach == true){subq += ' AND (Adjacent_to_Beach__c = \'Yes\')';
            }
            if(Market!=null && Market!=''){Market = Market.replace('&#124;','|');List<String> ListofMarkets =  Market.split(',');subq += ' AND Market__c IN ( ';for(string s: ListofMarkets ){subq +=  '\'' + s + '\'' + ',';}subq = subq.removeEnd(',');subq += ' )';
                system.debug(subq + ' subq markets <><><>');
            }
            if(Neighborhood!=null && Neighborhood!=''){Neighborhood = Neighborhood.replace('&#124;','|');List<String> ListofNeighborhood =  Neighborhood.split(',');subq += ' AND Neighborhood__c IN ( ';for(string s: ListofNeighborhood){subq +=  '\'' + s + '\'' + ',';}subq = subq.removeEnd(',');subq += ' )';
                system.debug(subq + ' subq Neighborhood <><><>');
                
            }
            Integer pNo = 0;
            if(pageNo != null && pageNo != ''){pNo = Integer.valueof(pageNo.trim());pNo = pNo * 100;
            }
            if(sorfFieldName != null && sorfFieldName != '' && sorfFieldName != 'LastContacted'){if( sorfFieldName == 'PropertyNameURL'){sorfFieldName = 'Name'; }else if( sorfFieldName == 'PrimaryOwnerURL'){sorfFieldName = 'Title_Owner__r.Name';}else if( sorfFieldName == 'NoOfUnits'){sorfFieldName = 'Title_Number_of_Units__c';}else if( sorfFieldName == 'NoPropinOwned'){sorfFieldName = 'Title_Owner__r.Title_of_Properties_Owned__c';}subq += ' ORDER BY ' + sorfFieldName + ' ' + sortType + ' ';
            }
            
            query = 'Select Count(Id)oCount from Property__c ';
            query += ' Where Title_Owner__c!=null ' + subq ;
            system.debug(query  + ' query ???');
            AggregateResult[] groupedResults = Database.query(query);
            integer avgAmount = Integer.valueOf(groupedResults[0].get('oCount'));
            system.debug(avgAmount + ' avgAmount ???');
            
            /***********************************************************************************************************************************/
            Integer TotalProperties = avgAmount ;
            Integer TotalLVM = 0;
            Integer TotalFollowup = 0;
            Integer TotalMeaningful = 0;
            Integer TotalAttempted = 0 ;
            
            try{
                AggregateResult[] groupedResultsFU = [SELECT count(Id)oCount, status__c  from Owner_status__c  
                    where status__c = 'Follow up'
                    AND OwnerId=:UserInfo.getUserId()  group by status__c  ];
                    TotalFollowup  = Integer.valueOf(groupedResultsFU [0].get('oCount'));
                    system.debug(TotalFollowup + ' TotalFollowup ???');
            }catch(Exception e){}        
                
            try{
                AggregateResult[] groupedResultsLW = [SELECT count(Id)oCount, status__c  from Owner_status__c  
                    where status__c = 'Left Message'
                    AND OwnerId=:UserInfo.getUserId()  group by status__c  ];
                    TotalLVM = Integer.valueOf(groupedResultsLW [0].get('oCount'));
                    system.debug(TotalLVM + ' TotalLVM ???');
            }catch(Exception e){}        
                    
            try{
                AggregateResult[] groupedResultsMD = [SELECT count(Id)oCount, status__c  from Owner_status__c  
                    where status__c = 'Meaningful Discussion'
                    AND OwnerId=:UserInfo.getUserId() group by status__c];
                    TotalMeaningful= Integer.valueOf(groupedResultsMD [0].get('oCount'));
                    system.debug(TotalMeaningful+ ' TotalMeaningful???');                               
            }catch(Exception e){}        
            
            return avgAmount;                      
        }catch(Exception e){
            system.debug(e.getMessage());
        }
        return 0;
    }

}