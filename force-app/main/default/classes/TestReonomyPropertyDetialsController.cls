@isTest
class TestReonomyPropertyDetialsController {
    static testMethod void test(){
        //Create new expense and insert it into the database 
        Test.startTest();       
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c ='longbeach@gmail.com';  
        acc.Primary_Phone__c = '123456';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    //'            \"display\": \"BRYSON RICHARD W\",'+
    '            \"first_name\": \"BRYSON\",'+          
    '            \"last_name\": \"RICHARD W\",'+    
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394908\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394909\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394910\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394911\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394912\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        System.debug('obj5'+obj5);     
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);

        Test.stopTest();
    }
    static testMethod void test1(){
        //Create new expense and insert it into the database 
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'LongBeach@gmail.com';
        acc.Primary_Phone__c = '123456';
        insert acc;
        con.LastName = 'BRYSON RICHARD W';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
            String json = '{'+
        '  \"zip5\": \"string\",'+
        '  \"lot_size_frontage_feet\": 89.42,'+
        '  \"zoning_district_2\": \"string\",'+
        '  \"commercial_overlay_2\": \"string\",'+
        '  \"ownership\": {'+
        '    \"has_grey_addresses\": true,'+
        '    \"has_grey_emails\": true,'+
        '    \"grey_matches_count\": 0,'+
        '    \"has_green_phones\": true,'+
        '    \"has_green_emails\": true,'+
        '    \"has_grey_phones\": true,'+
        '    \"has_green_addresses\": true,'+
        '    \"green_matches_count\": 0,'+
        '    \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '  },'+
        '  \"mcd_name\": \"Cambridge\",'+
        '  \"direction_right\": \"E\",'+
        '  \"street\": \"string\",'+
        '  \"commercial_overlay_1\": \"string\",'+
        '  \"building_update_time\": \"2010-05-22\",'+
        '  \"assemblage_id\": \"4c210edf-27af-5524-8ba1-2a106213fa91\",'+
        '  \"msa_name\": \"Boston-Cambridge-Newton, MA-NH\",'+
        '  \"frontage\": 16,'+
        '  \"owner_update_time\": \"2010-05-22\",'+
        '  \"total_units\": 10,'+
        '  \"sum_building_sqft\": 2495,'+
        '  \"year_built\": 2018,'+
        '  \"active\": true,'+
        '  \"residential_usable_area\": 0,'+
        '  \"direction_left\": \"N\",'+
        '  \"historic_district\": \"string\",'+
        '  \"zip4\": \"string\",'+
        '  \"mode\": \"string\",'+
        '  \"census_tract\": 250173541003344,'+
        '  \"neighborhood_name\": \"Porter Square\",'+
        '  \"residential_units\": 5,'+
        '  \"fips\": \"25025\",'+
        '  \"legal_description\": \"\",'+
        '  \"floors\": 2,'+
        '  \"garage_usable_area\": 0,'+
        '  \"zoning_district_2_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"lot_size_sqft\": 14880,'+
        '  \"zoning_district_1\": \"string\",'+
        '  \"commercial_usable_area\": 0,'+
        '  \"retail_usable_area\": 0,'+
        '  \"zoning_district_1_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"asset_category\": \"string\",'+
        '  \"subway_entrances_and_distances\": \"string\",'+
        '  \"location\": {'+
        '    \"lon\": -73.178235641,'+
        '    \"lat\": 40.283745746'+
        '  },'+
        '  \"city\": \"string\",'+
        '  \"state\": \"string\",'+
        '  \"std_land_use_code\": \"601\",'+
        '  \"apn\": \"string\",'+
        '  \"sanborn_map_number\": \"string\",'+
        '  \"lot_size_depth_feet\": 153,'+
        '  \"mtg_update_time\": \"2010-05-22\",'+
        '  \"std_land_use_code_description\": \"Hotel\",'+
        '  \"landmark\": \"string\",'+
        '  \"existing_far\": 0,'+
        '  \"municipality\": \"Cambridge\",'+
        '  \"depth\": 45,'+
        '  \"max_floor_plate\": 150,'+
        '  \"existing_square_footage\": 0,'+
        '  \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\",'+
        '  \"split_boundary\": true,'+
        '  \"existing_floor_area_ratio\": 18.53,'+
        '  \"fips_county\": \"Middlesex County\",'+
        '  \"tax_update_time\": \"2010-05-22\",'+
        '  \"commercial_units\": 15,'+
        '  \"zoning\": \"BC\",'+
        '  \"year_renovated\": 2010,'+
        '  \"building_class\": \"string\",'+
        '  \"other_usable_area\": 0,'+
        '  \"parcel_shape_ids\": ['+
        '    \"1037845900\"'+
        '  ],'+
        '  \"sale_update_time\": \"2010-05-22\",'+
        '  \"house_nbr\": \"string\",'+
        '  \"master_update_time\": \"2010-05-22\",'+
        '  \"zoning_map_number\": \"string\",'+
        '  \"factory_usable_area\": 0,'+
        '  \"sum_buildings_nbr\": 1,'+
        '  \"storage_usable_area\": 0,'+
        '  \"opp_zone\": true,'+
        '  \"lot_size_acres\": 0.3416,'+
        '  \"shape_update_time\": \"2010-05-22\",'+
        '  \"sf_of_building_area\": 2495,'+
        '  \"deprecation_date\": \"2010-05-22\",'+
        '  \"special_purpose_district\": \"string\",'+
        '  \"building_area\": 2495,'+
        '  \"office_usable_area\": 0'+
        '}';
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"display\": \"BRYSON RICHARD W\",'+
        '            \"last_name\": \"BRYSON RICHARD W\",'+ 
        '            \"first_name\": \"BRYSON RICHARD W\",'+ 
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394913\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394914\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394915\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394916\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394917\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 1/2 Pomona Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"715250e0-a235-5678-a34b-75931dc7c4ca\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 49,'+
    '          \"name\": \"Johnson, Glenn & Assoc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394918\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 190000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1990'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 49,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Glenn Johnson\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Johnson, Glenn & Assoc\",'+
    '                \"title\": \"OWNER\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624394919\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Park Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"4c6131f4-8d44-577b-a240-2c3ba5f13537\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 47,'+
    '          \"name\": \"Ocean Maid Seafoods, Inc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624381718\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 570000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1991'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 47,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"J D Aguilar\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Ocean Maid Seafoods, Inc\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624381718\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"efe35b44-dbfb-53ee-912c-0419ce92ed37\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 45,'+
    '          \"name\": \"Tempting Films US LLC\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624778920\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 38339,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2014'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 45,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Timothy Stickler\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Tempting Films US LLC\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624778920\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 6\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"3f3bf6f2-3ffc-5855-a6a6-93645a9d7dbb\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 43,'+
    '          \"name\": \"Jon Nickson Photography\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624368885\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 104025,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2007'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 43,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Traci Nicksory\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Jon Nickson Photography\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624368885\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bay Shore Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 0,'+
    '          \"id\": \"33e5d2dd-c81f-523d-8519-1709b4d04a1c\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 42,'+
    '          \"name\": \"Dorcas Baldwin\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624342306\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 0,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2010'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 42,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Dorcas Baldwin\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Dorcas Baldwin\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624342306\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bennett Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"7823434d-941e-5309-94aa-b5d336c2731d\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 40,'+
    '          \"name\": \"Pismo Consulting LLC\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 34328,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2017'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 40,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Roger Blakely\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Pismo Consulting LLC\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": [],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 38,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 38,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 37,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 37,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        String json3 = '{'+
    '  \"mortgages\": ['+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"57381\",'+
    '      \"document_type\": \"Modification of Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 66004000,'+
    '      \"mortgage_id\": \"mid-55d63c18-6ee6-574f-9baf-0edea61ab1c4\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2016-02-22\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"382494\",'+
    '      \"document_type\": \"Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 4000000,'+
    '      \"mortgage_id\": \"mid-3aa88a71-89ac-54e1-ad07-20c64c4f62f9\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2010-11-15\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"430383\",'+
    '      \"document_type\": \"Deed of Trust\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"BANK OF SCOTLAND\",'+
    '      \"mortgage_amount\": 24648023,'+
    '      \"mortgage_id\": \"mid-cb91388b-6f3d-5f59-a833-b48b32ee0fdf\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2003-10-21\",'+
    '      \"refi_flag\": \"Yes\",'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": null,'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-43403213-569e-5ae4-9441-b02e6a5d4c82\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": null,'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"borrower_full_name\": \"767 3 AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": \"Deed\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ],'+
    '  \"mortgages_update_time\": \"2019-11-08\"'+
    '}';
        String json4 = '{'+
    '  \"sale_update_time\": \"2019-12-15\",'+
    '  \"sales\": ['+
    '    {'+
    '      \"book_page\": \"26530212\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
        '      \"source_doc\": \"Deed\",'+
        '      \"acris_id\": \"Deed\",'+
        '      \"foreclosed\": \"Deed\",'+
        '      \"document_number\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\":\"202522520\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8074b057-f2ab-5e88-9e85-ca269cde64f4\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET LEASEHOLD LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000197\",'+
    '      \"buyers\": ['+
    '        \"K-767 CO\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"K-767 CO\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-e32257b8-7fb6-56d4-95d1-40c3887304f8\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN MELVYN\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN MELVYN\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"26530207\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\": 0,'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8aa95716-020b-54c0-8a06-a94058879df9\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET FEE LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET FEE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"buyers\": ['+
    '        \"767 3 AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 3 AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"cash_mortgage_purchase\": true,'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN JOHN ST FEE L L C ROBE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN JOHN ST FEE L L C ROBE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC && /EA\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC && /EA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 30901000,'+
    '      \"sale_date\": \"1997-11-14\",'+
    '      \"sales_id\": \"sid-b11b7f31-fc79-58c6-a022-9043a8945c1d\",'+
    '      \"sellers\": [],'+
    '      \"sf_of_building_area\": 122.46556015281939,'+
    '      \"sf_of_lot_area\": 2269.295733274583,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000789\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST LEASEHOLD LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 13287500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-25e7fd98-04f4-5616-bdd7-8c747cf9da68\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E L P XI JULI\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E L P XI JULI\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 52.66046828680585,'+
    '      \"sf_of_lot_area\": 975.802305941103,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000785\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 17613500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-acbb64b9-bc67-5318-929f-e329c0b30dce\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E LP XI JULIE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E LP XI JULIE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 69.80509186601354,'+
    '      \"sf_of_lot_area\": 1293.4934273334802,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002506001821\",'+
    '      \"buyers\": ['+
    '        \"CARLYL R E LTD PARTNERSHIP\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"CARLYL R E LTD PARTNERSHIP\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-10-16\",'+
    '      \"sale_date\": \"1997-07-31\",'+
    '      \"sales_id\": \"sid-ac838f69-f4cc-53fc-856f-6647723968d4\",'+
    '      \"sellers\": ['+
    '        \"767 THIRD AVE ASSOCS ROBERT KA\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVE ASSOCS ROBERT KA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ]'+
    '}';
        String json5 = '{'+
    '  \"tax_update_time\": \"2019-11-08\",'+
    '  \"taxes\": ['+
    '    {'+
    '      \"amount\": 4863097.2,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": \"test\",'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2019'+
    '    },'+
    '    {'+
    '      \"amount\": 4873754.16,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2018'+
    '    },'+
    '    {'+
    '      \"amount\": 4923489.6,'+
    '      \"assessed_improvement_value\": 39005100,'+
    '      \"improvement_market_value\": 86678000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49805100,'+
    '      \"total_market_value\": 110678000,'+
    '      \"year\": 2017'+
    '    },'+
    '    {'+
    '      \"amount\": 4762596.22,'+
    '      \"assessed_improvement_value\": 38390850,'+
    '      \"improvement_market_value\": 85313000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49190850,'+
    '      \"total_market_value\": 109313000,'+
    '      \"year\": 2016'+
    '    }'+
    '  ]'+
    '}';
        
        ReonomyPropertyDetialsController.resJson = json;
        PropertyDetailJSON2Apex obj = PropertyDetailJSON2Apex.parse(json);
        
        MortgagesJSON2Apex obj2 = MortgagesJSON2Apex.parse (json3);
        SalesJSON2Apex obj3 = SalesJSON2Apex.parse(json4);
        TaxesJSON2Apex obj4 = TaxesJSON2Apex.parse(json5);
        System.assert(obj != null);
        System.assert(obj2 != null);
        System.assert(obj3 != null);
        System.assert(obj4 != null);
        
        
        ReonomyPropertyDetialsController.propertyDetail = obj;
        ReonomyPropertyDetialsController.mortgagesDetail = obj2;
        ReonomyPropertyDetialsController.salesDetail = obj3;
        ReonomyPropertyDetialsController.taxesDetail = obj4;
        ReonomyPropertyDetialsController.resJson = json;
        ReonomyPropertyDetialsController.apiResponse ='OK';
        
        String res = ReonomyPropertyDetialsController.getPropertyID(property.id);
        try{
            // individual
             system.debug('individual ???');
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        }catch(Exception e){}

        ReonomyPropertyDetialsController.getMortgages(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getSales(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getTaxes(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getReonomyLWCPropertyID(property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);
        
        
        //Assert the name field and saved expense
      //  System.assertEquals('Data Updated',res );
        Test.stopTest();
    }
    static testMethod void test2(){
        //Create new expense and insert it into the database 
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'test1';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Primary_Phone__c = '123456';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
            String json = '{'+
        '  \"zip5\": \"string\",'+
        '  \"lot_size_frontage_feet\": 89.42,'+
        '  \"zoning_district_2\": \"string\",'+
        '  \"commercial_overlay_2\": \"string\",'+
        '  \"ownership\": {'+
        '    \"has_grey_addresses\": true,'+
        '    \"has_grey_emails\": true,'+
        '    \"grey_matches_count\": 0,'+
        '    \"has_green_phones\": true,'+
        '    \"has_green_emails\": true,'+
        '    \"has_grey_phones\": true,'+
        '    \"has_green_addresses\": true,'+
        '    \"green_matches_count\": 0,'+
        '    \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '  },'+
        '  \"mcd_name\": \"Cambridge\",'+
        '  \"direction_right\": \"E\",'+
        '  \"street\": \"string\",'+
        '  \"commercial_overlay_1\": \"string\",'+
        '  \"building_update_time\": \"2010-05-22\",'+
        '  \"assemblage_id\": \"4c210edf-27af-5524-8ba1-2a106213fa91\",'+
        '  \"msa_name\": \"Boston-Cambridge-Newton, MA-NH\",'+
        '  \"frontage\": 16,'+
        '  \"owner_update_time\": \"2010-05-22\",'+
        '  \"total_units\": 10,'+
        '  \"sum_building_sqft\": 2495,'+
        '  \"year_built\": 2018,'+
        '  \"active\": true,'+
        '  \"residential_usable_area\": 0,'+
        '  \"direction_left\": \"N\",'+
        '  \"historic_district\": \"string\",'+
        '  \"zip4\": \"string\",'+
        '  \"mode\": \"string\",'+
        '  \"census_tract\": 250173541003344,'+
        '  \"neighborhood_name\": \"Porter Square\",'+
        '  \"residential_units\": 5,'+
        '  \"fips\": \"25025\",'+
        '  \"legal_description\": \"\",'+
        '  \"floors\": 2,'+
        '  \"garage_usable_area\": 0,'+
        '  \"zoning_district_2_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"lot_size_sqft\": 14880,'+
        '  \"zoning_district_1\": \"string\",'+
        '  \"commercial_usable_area\": 0,'+
        '  \"retail_usable_area\": 0,'+
        '  \"zoning_district_1_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"asset_category\": \"string\",'+
        '  \"subway_entrances_and_distances\": \"string\",'+
        '  \"location\": {'+
        '    \"lon\": -73.178235641,'+
        '    \"lat\": 40.283745746'+
        '  },'+
        '  \"city\": \"string\",'+
        '  \"state\": \"string\",'+
        '  \"std_land_use_code\": \"601\",'+
        '  \"apn\": \"string\",'+
        '  \"sanborn_map_number\": \"string\",'+
        '  \"lot_size_depth_feet\": 153,'+
        '  \"mtg_update_time\": \"2010-05-22\",'+
        '  \"std_land_use_code_description\": \"Hotel\",'+
        '  \"landmark\": \"string\",'+
        '  \"existing_far\": 0,'+
        '  \"municipality\": \"Cambridge\",'+
        '  \"depth\": 45,'+
        '  \"max_floor_plate\": 150,'+
        '  \"existing_square_footage\": 0,'+
        '  \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\",'+
        '  \"split_boundary\": true,'+
        '  \"existing_floor_area_ratio\": 18.53,'+
        '  \"fips_county\": \"Middlesex County\",'+
        '  \"tax_update_time\": \"2010-05-22\",'+
        '  \"commercial_units\": 15,'+
        '  \"zoning\": \"BC\",'+
        '  \"year_renovated\": 2010,'+
        '  \"building_class\": \"string\",'+
        '  \"other_usable_area\": 0,'+
        '  \"parcel_shape_ids\": ['+
        '    \"1037845900\"'+
        '  ],'+
        '  \"sale_update_time\": \"2010-05-22\",'+
        '  \"house_nbr\": \"string\",'+
        '  \"master_update_time\": \"2010-05-22\",'+
        '  \"zoning_map_number\": \"string\",'+
        '  \"factory_usable_area\": 0,'+
        '  \"sum_buildings_nbr\": 1,'+
        '  \"storage_usable_area\": 0,'+
        '  \"opp_zone\": true,'+
        '  \"lot_size_acres\": 0.3416,'+
        '  \"shape_update_time\": \"2010-05-22\",'+
        '  \"sf_of_building_area\": 2495,'+
        '  \"deprecation_date\": \"2010-05-22\",'+
        '  \"special_purpose_district\": \"string\",'+
        '  \"building_area\": 2495,'+
        '  \"office_usable_area\": 0'+
        '}';
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"display\": \"BRYSON RICHARD W\",'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394920\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394921\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394922\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394923\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394924\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 1/2 Pomona Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"715250e0-a235-5678-a34b-75931dc7c4ca\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 49,'+
    '          \"name\": \"Johnson, Glenn & Assoc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394925\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 190000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1990'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 49,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Glenn Johnson\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Johnson, Glenn & Assoc\",'+
    '                \"title\": \"OWNER\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624394926\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Park Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"4c6131f4-8d44-577b-a240-2c3ba5f13537\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 47,'+
    '          \"name\": \"Ocean Maid Seafoods, Inc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624381718\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 570000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1991'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 47,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"J D Aguilar\",'+
        '            \"first_name\": \"J D Aguilar\",'+    
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Ocean Maid Seafoods, Inc\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624381718\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"efe35b44-dbfb-53ee-912c-0419ce92ed37\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 45,'+
    '          \"name\": \"Tempting Films US LLC\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624778920\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 38339,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2014'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 45,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Timothy Stickler\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Tempting Films US LLC\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624778920\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 6\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"3f3bf6f2-3ffc-5855-a6a6-93645a9d7dbb\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 43,'+
    '          \"name\": \"Jon Nickson Photography\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624368885\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 104025,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2007'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 43,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Traci Nicksory\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Jon Nickson Photography\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624368885\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bay Shore Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 0,'+
    '          \"id\": \"33e5d2dd-c81f-523d-8519-1709b4d04a1c\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 42,'+
    '          \"name\": \"Dorcas Baldwin\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624342306\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 0,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2010'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 42,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Dorcas Baldwin\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Dorcas Baldwin\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624342306\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bennett Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"7823434d-941e-5309-94aa-b5d336c2731d\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 40,'+
    '          \"name\": \"Pismo Consulting LLC\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 34328,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2017'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 40,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Roger Blakely\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Pismo Consulting LLC\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": [],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 38,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 38,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 37,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 37,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        String json3 = '{'+
    '  \"mortgages\": ['+
    '    {'+
    '      \"borrower_full_name\": \"VENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLCVENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": \"767 THIRD AVENUE LLC\",'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": \"57381\",'+
    '      \"document_number\": \"57381\",'+
        '      \"term_months\": \"57381\",'+    
    '      \"foreclosure\": \"Modification of Mortgage\",'+
        '      \"rate\": \"Modification of Mortgage\",'+    
        '      \"document_type\": \"Modification of Mortgage\",'+    
    '      \"signatory2_title\": \"business entity\",'+
        '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"morhttps://bigrealestate--developerp.my.salesforce.com/s.giftgage_amount\": 66004000,'+
    '      \"mortgage_id\": \"mid-55d63c18-6ee6-574f-9baf-0edea61ab1c4\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
        '      \"source_doc\": \"CONVENTIONAL\",'+    
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2016-02-22\",'+
        '      \"due_date\": \"2016-02-22\",'+    
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"transaction_type\": \"REFINANCE\",'+
        '      \"seller_carry_back\": \"REFINANCE\",'+
        '      \"note_holder\": \"REFINANCE\"'+      
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"382494\",'+
    '      \"document_type\": \"Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 4000000,'+
    '      \"mortgage_id\": \"mid-3aa88a71-89ac-54e1-ad07-20c64c4f62f9\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2010-11-15\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"430383\",'+
    '      \"document_type\": \"Deed of Trust\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"BANK OF SCOTLAND\",'+
    '      \"mortgage_amount\": 24648023,'+
    '      \"mortgage_id\": \"mid-cb91388b-6f3d-5f59-a833-b48b32ee0fdf\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2003-10-21\",'+
    '      \"refi_flag\": \"Yes\",'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": null,'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-43403213-569e-5ae4-9441-b02e6a5d4c82\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": null,'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"borrower_full_name\": \"767 3 AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": \"Deed\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ],'+
    '  \"mortgages_update_time\": \"2019-11-08\"'+
    '}';
        String json4 = '{'+
    '  \"sale_update_time\": \"2019-12-15\",'+
    '  \"sales\": ['+
    '    {'+
    '      \"book_page\": \"26530212\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
        '      \"per_residential_unit\": \"123\",'+
        '      \"percent_transferred\": \"123\",'+    
        '      \"source_doc\": \"Deed\",'+
        '      \"acris_id\": \"Deed\",'+
        '      \"foreclosed\": \"Deed\",'+
        '      \"document_number\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\":\"20252252\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8074b057-f2ab-5e88-9e85-ca269cde64f4\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000197\",'+
    '      \"buyers\": ['+
    '        \"K-767 CO\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"K-767 CO\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-e32257b8-7fb6-56d4-95d1-40c3887304f8\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN MELVYN\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN MELVYN\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"26530207\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\": 0,'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8aa95716-020b-54c0-8a06-a94058879df9\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET FEE LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET FEE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"buyers\": ['+
    '        \"767 3 AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 3 AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"cash_mortgage_purchase\": true,'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN JOHN ST FEE L L C ROBE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN JOHN ST FEE L L C ROBE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC && /EA\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC && /EA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 30901000,'+
    '      \"sale_date\": \"1997-11-14\",'+
    '      \"sales_id\": \"sid-b11b7f31-fc79-58c6-a022-9043a8945c1d\",'+
    '      \"sellers\": [],'+
    '      \"sf_of_building_area\": 122.46556015281939,'+
    '      \"sf_of_lot_area\": 2269.295733274583,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000789\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST LEASEHOLD LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 13287500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-25e7fd98-04f4-5616-bdd7-8c747cf9da68\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E L P XI JULI\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E L P XI JULI\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 52.66046828680585,'+
    '      \"sf_of_lot_area\": 975.802305941103,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000785\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 17613500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-acbb64b9-bc67-5318-929f-e329c0b30dce\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E LP XI JULIE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E LP XI JULIE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 69.80509186601354,'+
    '      \"sf_of_lot_area\": 1293.4934273334802,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002506001821\",'+
    '      \"buyers\": ['+
    '        \"CARLYL R E LTD PARTNERSHIP\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"CARLYL R E LTD PARTNERSHIP\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-10-16\",'+
    '      \"sale_date\": \"1997-07-31\",'+
    '      \"sales_id\": \"sid-ac838f69-f4cc-53fc-856f-6647723968d4\",'+
    '      \"sellers\": ['+
    '        \"767 THIRD AVE ASSOCS ROBERT KA\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVE ASSOCS ROBERT KA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ]'+
    '}';
        String json5 = '{'+
    '  \"tax_update_time\": \"2019-11-08\",'+
    '  \"taxes\": ['+
    '    {'+
    '      \"amount\": 4863097.2,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": \"test\",'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2019'+
    '    },'+
    '    {'+
    '      \"amount\": 4873754.16,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2018'+
    '    },'+
    '    {'+
    '      \"amount\": 4923489.6,'+
    '      \"assessed_improvement_value\": 39005100,'+
    '      \"improvement_market_value\": 86678000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49805100,'+
    '      \"total_market_value\": 110678000,'+
    '      \"year\": 2017'+
    '    },'+
    '    {'+
    '      \"amount\": 4762596.22,'+
    '      \"assessed_improvement_value\": 38390850,'+
    '      \"improvement_market_value\": 85313000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49190850,'+
    '      \"total_market_value\": 109313000,'+
    '      \"year\": 2016'+
    '    }'+
    '  ]'+
    '}';
        
        ReonomyPropertyDetialsController.resJson = json; 
        ReonomyPropertyDetialsController.resJsonmortgages =  json3;
        ReonomyPropertyDetialsController.resJsonsales =  json4;
        ReonomyPropertyDetialsController.resJsontaxes =  json5;
        PropertyDetailJSON2Apex obj = PropertyDetailJSON2Apex.parse(json);
        
        MortgagesJSON2Apex obj2 = MortgagesJSON2Apex.parse (json3);
        SalesJSON2Apex obj3 = SalesJSON2Apex.parse(json4);
        TaxesJSON2Apex obj4 = TaxesJSON2Apex.parse(json5);
        System.assert(obj != null);
        System.assert(obj2 != null);
        System.assert(obj3 != null);
        System.assert(obj4 != null);
        
        
        ReonomyPropertyDetialsController.propertyDetail = obj;
        ReonomyPropertyDetialsController.mortgagesDetail = obj2;
        ReonomyPropertyDetialsController.salesDetail = obj3;
        ReonomyPropertyDetialsController.taxesDetail = obj4;
        ReonomyPropertyDetialsController.resJson = json;
        ReonomyPropertyDetialsController.apiResponse ='OK';
        
        String res = ReonomyPropertyDetialsController.getPropertyID(property.id);
        try{
            // individual
             system.debug('individual ???');
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        }catch(Exception e){}

        ReonomyPropertyDetialsController.getMortgages(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getSales(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getTaxes(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getReonomyLWCPropertyID(property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);
        
        
        //Assert the name field and saved expense
      //  System.assertEquals('Data Updated',res );
        Test.stopTest();
    }
    static testMethod void test3(){
        Test.startTest();    
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 1, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'Elite Coffee Service';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'LongBeach@gmail.com';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
        String json1 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 102,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394927\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394928\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394929\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394930\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394931\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '          \"id\": 120000,'+        
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+

            '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 138,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 105,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394932\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394933\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394934\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394935\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394936\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 137,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
            
    try{
            // company 
          system.debug('company ???' + json1);
            List<OwnerJSON2Apex> obj1 = OwnerJSON2Apex.parse(json1);
            system.debug('json1 ???' + json1);
            //System.assert(obj1 != null);
            ReonomyPropertyDetialsController.ownerDetail = obj1;
            system.debug('ReonomyPropertyDetialsController.ownerDetail ???' + ReonomyPropertyDetialsController.ownerDetail);
            ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
            system.debug('test test test <><>');
        }catch(Exception e){}
        
    }
    static testMethod void test4(){
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();    
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 1, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'Elite Coffee Service';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
        String json1 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 102,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+

            '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 138,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 105,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394937\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394938\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394939\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394940\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394941\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 137,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
            
    try{
            // company 
          system.debug('company ???' + json1);
            List<OwnerJSON2Apex> obj1 = OwnerJSON2Apex.parse(json1);
            system.debug('json1 ???' + json1);
            //System.assert(obj1 != null);
            ReonomyPropertyDetialsController.ownerDetail = obj1;
            system.debug('ReonomyPropertyDetialsController.ownerDetail ???' + ReonomyPropertyDetialsController.ownerDetail);
            ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
            system.debug('test test test <><>');
        }catch(Exception e){}
        
    }
    static testMethod void test5(){
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();    
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 1, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'Elite Coffee Service';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
        String json1 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 102,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+

            '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 138,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 105,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394942\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394943\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394944\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394945\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394946\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 137,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
            
    try{
            // company 
          system.debug('company ???' + json1);
            List<OwnerJSON2Apex> obj1 = OwnerJSON2Apex.parse(json1);
            system.debug('json1 ???' + json1);
            //System.assert(obj1 != null);
            ReonomyPropertyDetialsController.ownerDetail = obj1;
            system.debug('ReonomyPropertyDetialsController.ownerDetail ???' + ReonomyPropertyDetialsController.ownerDetail);
            ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
            system.debug('test test test <><>');
        }catch(Exception e){}
        
    }
    static testMethod void test6(){
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        //Create new expense and insert it into the database 
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'LongBeach@gmail.com'; 
        acc.Primary_Phone__c = '123456';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
            String json = '{'+
        '  \"zip5\": \"string\",'+
        '  \"lot_size_frontage_feet\": 89.42,'+
        '  \"zoning_district_2\": \"string\",'+
        '  \"commercial_overlay_2\": \"string\",'+
        '  \"ownership\": {'+
        '    \"has_grey_addresses\": true,'+
        '    \"has_grey_emails\": true,'+
        '    \"grey_matches_count\": 0,'+
        '    \"has_green_phones\": true,'+
        '    \"has_green_emails\": true,'+
        '    \"has_grey_phones\": true,'+
        '    \"has_green_addresses\": true,'+
        '    \"green_matches_count\": 0,'+
        '    \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '  },'+
        '  \"mcd_name\": \"Cambridge\",'+
        '  \"direction_right\": \"E\",'+
        '  \"street\": \"string\",'+
        '  \"commercial_overlay_1\": \"string\",'+
        '  \"building_update_time\": \"2010-05-22\",'+
        '  \"assemblage_id\": \"4c210edf-27af-5524-8ba1-2a106213fa91\",'+
        '  \"msa_name\": \"Boston-Cambridge-Newton, MA-NH\",'+
        '  \"frontage\": 16,'+
        '  \"owner_update_time\": \"2010-05-22\",'+
        '  \"total_units\": 10,'+
        '  \"sum_building_sqft\": 2495,'+
        '  \"year_built\": 2018,'+
        '  \"active\": true,'+
        '  \"residential_usable_area\": 0,'+
        '  \"direction_left\": \"N\",'+
        '  \"historic_district\": \"string\",'+
        '  \"zip4\": \"string\",'+
        '  \"mode\": \"string\",'+
        '  \"census_tract\": 250173541003344,'+
        '  \"neighborhood_name\": \"Porter Square\",'+
        '  \"residential_units\": 5,'+
        '  \"fips\": \"25025\",'+
        '  \"legal_description\": \"\",'+
        '  \"floors\": 2,'+
        '  \"garage_usable_area\": 0,'+
        '  \"zoning_district_2_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"lot_size_sqft\": 14880,'+
        '  \"zoning_district_1\": \"string\",'+
        '  \"commercial_usable_area\": 0,'+
        '  \"retail_usable_area\": 0,'+
        '  \"zoning_district_1_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"asset_category\": \"string\",'+
        '  \"subway_entrances_and_distances\": \"string\",'+
        '  \"location\": {'+
        '    \"lon\": -73.178235641,'+
        '    \"lat\": 40.283745746'+
        '  },'+
        '  \"city\": \"string\",'+
        '  \"state\": \"string\",'+
        '  \"std_land_use_code\": \"601\",'+
        '  \"apn\": \"string\",'+
        '  \"sanborn_map_number\": \"string\",'+
        '  \"lot_size_depth_feet\": 153,'+
        '  \"mtg_update_time\": \"2010-05-22\",'+
        '  \"std_land_use_code_description\": \"Hotel\",'+
        '  \"landmark\": \"string\",'+
        '  \"existing_far\": 0,'+
        '  \"municipality\": \"Cambridge\",'+
        '  \"depth\": 45,'+
        '  \"max_floor_plate\": 150,'+
        '  \"existing_square_footage\": 0,'+
        '  \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\",'+
        '  \"split_boundary\": true,'+
        '  \"existing_floor_area_ratio\": 18.53,'+
        '  \"fips_county\": \"Middlesex County\",'+
        '  \"tax_update_time\": \"2010-05-22\",'+
        '  \"commercial_units\": 15,'+
        '  \"zoning\": \"BC\",'+
        '  \"year_renovated\": 2010,'+
        '  \"building_class\": \"string\",'+
        '  \"other_usable_area\": 0,'+
        '  \"parcel_shape_ids\": ['+
        '    \"1037845900\"'+
        '  ],'+
        '  \"sale_update_time\": \"2010-05-22\",'+
        '  \"house_nbr\": \"string\",'+
        '  \"master_update_time\": \"2010-05-22\",'+
        '  \"zoning_map_number\": \"string\",'+
        '  \"factory_usable_area\": 0,'+
        '  \"sum_buildings_nbr\": 1,'+
        '  \"storage_usable_area\": 0,'+
        '  \"opp_zone\": true,'+
        '  \"lot_size_acres\": 0.3416,'+
        '  \"shape_update_time\": \"2010-05-22\",'+
        '  \"sf_of_building_area\": 2495,'+
        '  \"deprecation_date\": \"2010-05-22\",'+
        '  \"special_purpose_district\": \"string\",'+
        '  \"building_area\": 2495,'+
        '  \"office_usable_area\": 0'+
        '}';
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"display\": \"BRYSON RICHARD W\",'+
    '            \"first_name\": \"BRYSON\",'+
    '            \"last_name\": \"RICHARD W\",'+        
            
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394947\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394948\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394949\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394950\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394951\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 1/2 Pomona Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"715250e0-a235-5678-a34b-75931dc7c4ca\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 49,'+
    '          \"name\": \"Johnson, Glenn & Assoc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394952\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 190000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1990'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 49,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Glenn Johnson\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Johnson, Glenn & Assoc\",'+
    '                \"title\": \"OWNER\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624394953\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Park Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"4c6131f4-8d44-577b-a240-2c3ba5f13537\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 47,'+
    '          \"name\": \"Ocean Maid Seafoods, Inc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624381718\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 570000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1991'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 47,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"J D Aguilar\",'+
        '            \"first_name\": \"J D Aguilar\",'+    
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Ocean Maid Seafoods, Inc\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624381718\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"efe35b44-dbfb-53ee-912c-0419ce92ed37\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 45,'+
    '          \"name\": \"Tempting Films US LLC\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624778920\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 38339,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2014'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 45,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Timothy Stickler\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Tempting Films US LLC\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624778920\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 6\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"3f3bf6f2-3ffc-5855-a6a6-93645a9d7dbb\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 43,'+
    '          \"name\": \"Jon Nickson Photography\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624368885\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 104025,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2007'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 43,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Traci Nicksory\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Jon Nickson Photography\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624368885\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bay Shore Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 0,'+
    '          \"id\": \"33e5d2dd-c81f-523d-8519-1709b4d04a1c\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 42,'+
    '          \"name\": \"Dorcas Baldwin\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624342306\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 0,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2010'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 42,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Dorcas Baldwin\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Dorcas Baldwin\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624342306\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bennett Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"7823434d-941e-5309-94aa-b5d336c2731d\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 40,'+
    '          \"name\": \"Pismo Consulting LLC\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 34328,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2017'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 40,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Roger Blakely\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Pismo Consulting LLC\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": [],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 38,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 38,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 37,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 37,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        String json3 = '{'+
    '  \"mortgages\": ['+
    '    {'+
    '      \"borrower_full_name\": \"VENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLCVENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": \"767 THIRD AVENUE LLC\",'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": \"57381\",'+
    '      \"document_number\": \"57381\",'+
        '      \"term_months\": \"57381\",'+    
    '      \"foreclosure\": \"Modification of Mortgage\",'+
        '      \"rate\": \"Modification of Mortgage\",'+    
        '      \"document_type\": \"Modification of Mortgage\",'+    
    '      \"signatory2_title\": \"business entity\",'+
        '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"morhttps://bigrealestate--developerp.my.salesforce.com/s.giftgage_amount\": 66004000,'+
    '      \"mortgage_id\": \"mid-55d63c18-6ee6-574f-9baf-0edea61ab1c4\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
        '      \"source_doc\": \"CONVENTIONAL\",'+    
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2016-02-22\",'+
        '      \"due_date\": \"2016-02-22\",'+    
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"transaction_type\": \"REFINANCE\",'+
        '      \"seller_carry_back\": \"REFINANCE\",'+
        '      \"note_holder\": \"REFINANCE\"'+      
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"382494\",'+
    '      \"document_type\": \"Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 4000000,'+
    '      \"mortgage_id\": \"mid-3aa88a71-89ac-54e1-ad07-20c64c4f62f9\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2010-11-15\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"430383\",'+
    '      \"document_type\": \"Deed of Trust\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"BANK OF SCOTLAND\",'+
    '      \"mortgage_amount\": 24648023,'+
    '      \"mortgage_id\": \"mid-cb91388b-6f3d-5f59-a833-b48b32ee0fdf\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2003-10-21\",'+
    '      \"refi_flag\": \"Yes\",'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": null,'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-43403213-569e-5ae4-9441-b02e6a5d4c82\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": null,'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"borrower_full_name\": \"767 3 AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": \"Deed\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ],'+
    '  \"mortgages_update_time\": \"2019-11-08\"'+
    '}';
        String json4 = '{'+
    '  \"sale_update_time\": \"2019-12-15\",'+
    '  \"sales\": ['+
    '    {'+
    '      \"book_page\": \"26530212\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
        '      \"per_residential_unit\": \"123\",'+
        '      \"percent_transferred\": \"123\",'+    
        '      \"source_doc\": \"Deed\",'+
        '      \"acris_id\": \"Deed\",'+
        '      \"foreclosed\": \"Deed\",'+
        '      \"document_number\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\":\"20252252\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8074b057-f2ab-5e88-9e85-ca269cde64f4\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000197\",'+
    '      \"buyers\": ['+
    '        \"K-767 CO\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"K-767 CO\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-e32257b8-7fb6-56d4-95d1-40c3887304f8\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN MELVYN\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN MELVYN\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"26530207\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\": 0,'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8aa95716-020b-54c0-8a06-a94058879df9\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET FEE LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET FEE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"buyers\": ['+
    '        \"767 3 AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 3 AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"cash_mortgage_purchase\": true,'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN JOHN ST FEE L L C ROBE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN JOHN ST FEE L L C ROBE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC && /EA\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC && /EA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 30901000,'+
    '      \"sale_date\": \"1997-11-14\",'+
    '      \"sales_id\": \"sid-b11b7f31-fc79-58c6-a022-9043a8945c1d\",'+
    '      \"sellers\": [],'+
    '      \"sf_of_building_area\": 122.46556015281939,'+
    '      \"sf_of_lot_area\": 2269.295733274583,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000789\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST LEASEHOLD LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 13287500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-25e7fd98-04f4-5616-bdd7-8c747cf9da68\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E L P XI JULI\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E L P XI JULI\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 52.66046828680585,'+
    '      \"sf_of_lot_area\": 975.802305941103,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000785\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 17613500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-acbb64b9-bc67-5318-929f-e329c0b30dce\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E LP XI JULIE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E LP XI JULIE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 69.80509186601354,'+
    '      \"sf_of_lot_area\": 1293.4934273334802,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002506001821\",'+
    '      \"buyers\": ['+
    '        \"CARLYL R E LTD PARTNERSHIP\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"CARLYL R E LTD PARTNERSHIP\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-10-16\",'+
    '      \"sale_date\": \"1997-07-31\",'+
    '      \"sales_id\": \"sid-ac838f69-f4cc-53fc-856f-6647723968d4\",'+
    '      \"sellers\": ['+
    '        \"767 THIRD AVE ASSOCS ROBERT KA\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVE ASSOCS ROBERT KA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ]'+
    '}';
        String json5 = '{'+
    '  \"tax_update_time\": \"2019-11-08\",'+
    '  \"taxes\": ['+
    '    {'+
    '      \"amount\": 4863097.2,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": \"test\",'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2019'+
    '    },'+
    '    {'+
    '      \"amount\": 4873754.16,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2018'+
    '    },'+
    '    {'+
    '      \"amount\": 4923489.6,'+
    '      \"assessed_improvement_value\": 39005100,'+
    '      \"improvement_market_value\": 86678000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49805100,'+
    '      \"total_market_value\": 110678000,'+
    '      \"year\": 2017'+
    '    },'+
    '    {'+
    '      \"amount\": 4762596.22,'+
    '      \"assessed_improvement_value\": 38390850,'+
    '      \"improvement_market_value\": 85313000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49190850,'+
    '      \"total_market_value\": 109313000,'+
    '      \"year\": 2016'+
    '    }'+
    '  ]'+
    '}';
        
        ReonomyPropertyDetialsController.resJson = json; 
        ReonomyPropertyDetialsController.resJsonmortgages =  json3;
        ReonomyPropertyDetialsController.resJsonsales =  json4;
        ReonomyPropertyDetialsController.resJsontaxes =  json5;
        PropertyDetailJSON2Apex obj = PropertyDetailJSON2Apex.parse(json);
        
        MortgagesJSON2Apex obj2 = MortgagesJSON2Apex.parse (json3);
        SalesJSON2Apex obj3 = SalesJSON2Apex.parse(json4);
        TaxesJSON2Apex obj4 = TaxesJSON2Apex.parse(json5);
        System.assert(obj != null);
        System.assert(obj2 != null);
        System.assert(obj3 != null);
        System.assert(obj4 != null);
        
        
        ReonomyPropertyDetialsController.propertyDetail = obj;
        ReonomyPropertyDetialsController.mortgagesDetail = obj2;
        ReonomyPropertyDetialsController.salesDetail = obj3;
        ReonomyPropertyDetialsController.taxesDetail = obj4;
        ReonomyPropertyDetialsController.resJson = json;
        ReonomyPropertyDetialsController.apiResponse ='OK';
        
        String res = ReonomyPropertyDetialsController.getPropertyID(property.id);
        try{
            // individual
             system.debug('individual ???');
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        }catch(Exception e){}

        ReonomyPropertyDetialsController.getMortgages(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getSales(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getTaxes(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getReonomyLWCPropertyID(property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);
        
        
        //Assert the name field and saved expense
      //  System.assertEquals('Data Updated',res );
        Test.stopTest();
    }
    static testMethod void test7(){
        //Create new expense and insert it into the database 
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'LongBeach@gmail.com';   
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
            String json = '{'+
        '  \"zip5\": \"string\",'+
        '  \"lot_size_frontage_feet\": 89.42,'+
        '  \"zoning_district_2\": \"string\",'+
        '  \"commercial_overlay_2\": \"string\",'+
        '  \"ownership\": {'+
        '    \"has_grey_addresses\": true,'+
        '    \"has_grey_emails\": true,'+
        '    \"grey_matches_count\": 0,'+
        '    \"has_green_phones\": true,'+
        '    \"has_green_emails\": true,'+
        '    \"has_grey_phones\": true,'+
        '    \"has_green_addresses\": true,'+
        '    \"green_matches_count\": 0,'+
        '    \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '  },'+
        '  \"mcd_name\": \"Cambridge\",'+
        '  \"direction_right\": \"E\",'+
        '  \"street\": \"string\",'+
        '  \"commercial_overlay_1\": \"string\",'+
        '  \"building_update_time\": \"2010-05-22\",'+
        '  \"assemblage_id\": \"4c210edf-27af-5524-8ba1-2a106213fa91\",'+
        '  \"msa_name\": \"Boston-Cambridge-Newton, MA-NH\",'+
        '  \"frontage\": 16,'+
        '  \"owner_update_time\": \"2010-05-22\",'+
        '  \"total_units\": 10,'+
        '  \"sum_building_sqft\": 2495,'+
        '  \"year_built\": 2018,'+
        '  \"active\": true,'+
        '  \"residential_usable_area\": 0,'+
        '  \"direction_left\": \"N\",'+
        '  \"historic_district\": \"string\",'+
        '  \"zip4\": \"string\",'+
        '  \"mode\": \"string\",'+
        '  \"census_tract\": 250173541003344,'+
        '  \"neighborhood_name\": \"Porter Square\",'+
        '  \"residential_units\": 5,'+
        '  \"fips\": \"25025\",'+
        '  \"legal_description\": \"\",'+
        '  \"floors\": 2,'+
        '  \"garage_usable_area\": 0,'+
        '  \"zoning_district_2_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"lot_size_sqft\": 14880,'+
        '  \"zoning_district_1\": \"string\",'+
        '  \"commercial_usable_area\": 0,'+
        '  \"retail_usable_area\": 0,'+
        '  \"zoning_district_1_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"asset_category\": \"string\",'+
        '  \"subway_entrances_and_distances\": \"string\",'+
        '  \"location\": {'+
        '    \"lon\": -73.178235641,'+
        '    \"lat\": 40.283745746'+
        '  },'+
        '  \"city\": \"string\",'+
        '  \"state\": \"string\",'+
        '  \"std_land_use_code\": \"601\",'+
        '  \"apn\": \"string\",'+
        '  \"sanborn_map_number\": \"string\",'+
        '  \"lot_size_depth_feet\": 153,'+
        '  \"mtg_update_time\": \"2010-05-22\",'+
        '  \"std_land_use_code_description\": \"Hotel\",'+
        '  \"landmark\": \"string\",'+
        '  \"existing_far\": 0,'+
        '  \"municipality\": \"Cambridge\",'+
        '  \"depth\": 45,'+
        '  \"max_floor_plate\": 150,'+
        '  \"existing_square_footage\": 0,'+
        '  \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\",'+
        '  \"split_boundary\": true,'+
        '  \"existing_floor_area_ratio\": 18.53,'+
        '  \"fips_county\": \"Middlesex County\",'+
        '  \"tax_update_time\": \"2010-05-22\",'+
        '  \"commercial_units\": 15,'+
        '  \"zoning\": \"BC\",'+
        '  \"year_renovated\": 2010,'+
        '  \"building_class\": \"string\",'+
        '  \"other_usable_area\": 0,'+
        '  \"parcel_shape_ids\": ['+
        '    \"1037845900\"'+
        '  ],'+
        '  \"sale_update_time\": \"2010-05-22\",'+
        '  \"house_nbr\": \"string\",'+
        '  \"master_update_time\": \"2010-05-22\",'+
        '  \"zoning_map_number\": \"string\",'+
        '  \"factory_usable_area\": 0,'+
        '  \"sum_buildings_nbr\": 1,'+
        '  \"storage_usable_area\": 0,'+
        '  \"opp_zone\": true,'+
        '  \"lot_size_acres\": 0.3416,'+
        '  \"shape_update_time\": \"2010-05-22\",'+
        '  \"sf_of_building_area\": 2495,'+
        '  \"deprecation_date\": \"2010-05-22\",'+
        '  \"special_purpose_district\": \"string\",'+
        '  \"building_area\": 2495,'+
        '  \"office_usable_area\": 0'+
        '}';
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"display\": \"BRYSONRICHARDW\",'+        
            
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+
    
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 1/2 Pomona Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"715250e0-a235-5678-a34b-75931dc7c4ca\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 49,'+
    '          \"name\": \"Johnson, Glenn & Assoc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394954\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 190000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1990'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 49,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Glenn Johnson\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Johnson, Glenn & Assoc\",'+
    '                \"title\": \"OWNER\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624394955\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Park Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"4c6131f4-8d44-577b-a240-2c3ba5f13537\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 47,'+
    '          \"name\": \"Ocean Maid Seafoods, Inc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624381718\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 570000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1991'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 47,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"J D Aguilar\",'+
        '            \"first_name\": \"J D Aguilar\",'+    
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Ocean Maid Seafoods, Inc\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624381718\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"efe35b44-dbfb-53ee-912c-0419ce92ed37\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 45,'+
    '          \"name\": \"Tempting Films US LLC\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624778920\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 38339,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2014'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 45,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Timothy Stickler\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Tempting Films US LLC\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624778920\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 6\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"3f3bf6f2-3ffc-5855-a6a6-93645a9d7dbb\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 43,'+
    '          \"name\": \"Jon Nickson Photography\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624368885\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 104025,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2007'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 43,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Traci Nicksory\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Jon Nickson Photography\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624368885\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bay Shore Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 0,'+
    '          \"id\": \"33e5d2dd-c81f-523d-8519-1709b4d04a1c\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 42,'+
    '          \"name\": \"Dorcas Baldwin\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624342306\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 0,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2010'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 42,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Dorcas Baldwin\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Dorcas Baldwin\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624342306\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bennett Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"7823434d-941e-5309-94aa-b5d336c2731d\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 40,'+
    '          \"name\": \"Pismo Consulting LLC\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 34328,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2017'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 40,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Roger Blakely\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Pismo Consulting LLC\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": [],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 38,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 38,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 37,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 37,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        String json3 = '{'+
    '  \"mortgages\": ['+
    '    {'+
    '      \"borrower_full_name\": \"VENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLCVENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": \"767 THIRD AVENUE LLC\",'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": \"57381\",'+
    '      \"document_number\": \"57381\",'+
        '      \"term_months\": \"57381\",'+    
    '      \"foreclosure\": \"Modification of Mortgage\",'+
        '      \"rate\": \"Modification of Mortgage\",'+    
        '      \"document_type\": \"Modification of Mortgage\",'+    
    '      \"signatory2_title\": \"business entity\",'+
        '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"morhttps://bigrealestate--developerp.my.salesforce.com/s.giftgage_amount\": 66004000,'+
    '      \"mortgage_id\": \"mid-55d63c18-6ee6-574f-9baf-0edea61ab1c4\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
        '      \"source_doc\": \"CONVENTIONAL\",'+    
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2016-02-22\",'+
        '      \"due_date\": \"2016-02-22\",'+    
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"transaction_type\": \"REFINANCE\",'+
        '      \"seller_carry_back\": \"REFINANCE\",'+
        '      \"note_holder\": \"REFINANCE\"'+      
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"382494\",'+
    '      \"document_type\": \"Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 4000000,'+
    '      \"mortgage_id\": \"mid-3aa88a71-89ac-54e1-ad07-20c64c4f62f9\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2010-11-15\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"430383\",'+
    '      \"document_type\": \"Deed of Trust\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"BANK OF SCOTLAND\",'+
    '      \"mortgage_amount\": 24648023,'+
    '      \"mortgage_id\": \"mid-cb91388b-6f3d-5f59-a833-b48b32ee0fdf\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2003-10-21\",'+
    '      \"refi_flag\": \"Yes\",'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": null,'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-43403213-569e-5ae4-9441-b02e6a5d4c82\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": null,'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"borrower_full_name\": \"767 3 AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": \"Deed\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ],'+
    '  \"mortgages_update_time\": \"2019-11-08\"'+
    '}';
        String json4 = '{'+
    '  \"sale_update_time\": \"2019-12-15\",'+
    '  \"sales\": ['+
    '    {'+
    '      \"book_page\": \"26530212\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
        '      \"per_residential_unit\": \"123\",'+
        '      \"percent_transferred\": \"123\",'+    
        '      \"source_doc\": \"Deed\",'+
        '      \"acris_id\": \"Deed\",'+
        '      \"foreclosed\": \"Deed\",'+
        '      \"document_number\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\":\"20252252\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8074b057-f2ab-5e88-9e85-ca269cde64f4\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000197\",'+
    '      \"buyers\": ['+
    '        \"K-767 CO\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"K-767 CO\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-e32257b8-7fb6-56d4-95d1-40c3887304f8\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN MELVYN\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN MELVYN\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"26530207\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\": 0,'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8aa95716-020b-54c0-8a06-a94058879df9\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET FEE LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET FEE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"buyers\": ['+
    '        \"767 3 AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 3 AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"cash_mortgage_purchase\": true,'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN JOHN ST FEE L L C ROBE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN JOHN ST FEE L L C ROBE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC && /EA\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC && /EA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 30901000,'+
    '      \"sale_date\": \"1997-11-14\",'+
    '      \"sales_id\": \"sid-b11b7f31-fc79-58c6-a022-9043a8945c1d\",'+
    '      \"sellers\": [],'+
    '      \"sf_of_building_area\": 122.46556015281939,'+
    '      \"sf_of_lot_area\": 2269.295733274583,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000789\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST LEASEHOLD LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 13287500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-25e7fd98-04f4-5616-bdd7-8c747cf9da68\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E L P XI JULI\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E L P XI JULI\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 52.66046828680585,'+
    '      \"sf_of_lot_area\": 975.802305941103,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000785\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 17613500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-acbb64b9-bc67-5318-929f-e329c0b30dce\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E LP XI JULIE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E LP XI JULIE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 69.80509186601354,'+
    '      \"sf_of_lot_area\": 1293.4934273334802,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002506001821\",'+
    '      \"buyers\": ['+
    '        \"CARLYL R E LTD PARTNERSHIP\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"CARLYL R E LTD PARTNERSHIP\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-10-16\",'+
    '      \"sale_date\": \"1997-07-31\",'+
    '      \"sales_id\": \"sid-ac838f69-f4cc-53fc-856f-6647723968d4\",'+
    '      \"sellers\": ['+
    '        \"767 THIRD AVE ASSOCS ROBERT KA\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVE ASSOCS ROBERT KA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ]'+
    '}';
        String json5 = '{'+
    '  \"tax_update_time\": \"2019-11-08\",'+
    '  \"taxes\": ['+
    '    {'+
    '      \"amount\": 4863097.2,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": \"test\",'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2019'+
    '    },'+
    '    {'+
    '      \"amount\": 4873754.16,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2018'+
    '    },'+
    '    {'+
    '      \"amount\": 4923489.6,'+
    '      \"assessed_improvement_value\": 39005100,'+
    '      \"improvement_market_value\": 86678000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49805100,'+
    '      \"total_market_value\": 110678000,'+
    '      \"year\": 2017'+
    '    },'+
    '    {'+
    '      \"amount\": 4762596.22,'+
    '      \"assessed_improvement_value\": 38390850,'+
    '      \"improvement_market_value\": 85313000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49190850,'+
    '      \"total_market_value\": 109313000,'+
    '      \"year\": 2016'+
    '    }'+
    '  ]'+
    '}';
        
        ReonomyPropertyDetialsController.resJson = json; 
        ReonomyPropertyDetialsController.resJsonmortgages =  json3;
        ReonomyPropertyDetialsController.resJsonsales =  json4;
        ReonomyPropertyDetialsController.resJsontaxes =  json5;
        PropertyDetailJSON2Apex obj = PropertyDetailJSON2Apex.parse(json);
        
        MortgagesJSON2Apex obj2 = MortgagesJSON2Apex.parse (json3);
        SalesJSON2Apex obj3 = SalesJSON2Apex.parse(json4);
        TaxesJSON2Apex obj4 = TaxesJSON2Apex.parse(json5);
        System.assert(obj != null);
        System.assert(obj2 != null);
        System.assert(obj3 != null);
        System.assert(obj4 != null);
        
        
        ReonomyPropertyDetialsController.propertyDetail = obj;
        ReonomyPropertyDetialsController.mortgagesDetail = obj2;
        ReonomyPropertyDetialsController.salesDetail = obj3;
        ReonomyPropertyDetialsController.taxesDetail = obj4;
        ReonomyPropertyDetialsController.resJson = json;
        ReonomyPropertyDetialsController.apiResponse ='OK';
        
        String res = ReonomyPropertyDetialsController.getPropertyID(property.id);
        try{
            // individual
             system.debug('individual ???');
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        }catch(Exception e){}

        ReonomyPropertyDetialsController.getMortgages(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getSales(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getTaxes(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getReonomyLWCPropertyID(property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);
        
        
        //Assert the name field and saved expense
      //  System.assertEquals('Data Updated',res );
        Test.stopTest();
    }
    static testMethod void test8(){
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        //Create new expense and insert it into the database 
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'LongBeach@gmail.com';   
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
            String json = '{'+
        '  \"zip5\": \"string\",'+
        '  \"lot_size_frontage_feet\": 89.42,'+
        '  \"zoning_district_2\": \"string\",'+
        '  \"commercial_overlay_2\": \"string\",'+
        '  \"ownership\": {'+
        '    \"has_grey_addresses\": true,'+
        '    \"has_grey_emails\": true,'+
        '    \"grey_matches_count\": 0,'+
        '    \"has_green_phones\": true,'+
        '    \"has_green_emails\": true,'+
        '    \"has_grey_phones\": true,'+
        '    \"has_green_addresses\": true,'+
        '    \"green_matches_count\": 0,'+
        '    \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '  },'+
        '  \"mcd_name\": \"Cambridge\",'+
        '  \"direction_right\": \"E\",'+
        '  \"street\": \"string\",'+
        '  \"commercial_overlay_1\": \"string\",'+
        '  \"building_update_time\": \"2010-05-22\",'+
        '  \"assemblage_id\": \"4c210edf-27af-5524-8ba1-2a106213fa91\",'+
        '  \"msa_name\": \"Boston-Cambridge-Newton, MA-NH\",'+
        '  \"frontage\": 16,'+
        '  \"owner_update_time\": \"2010-05-22\",'+
        '  \"total_units\": 10,'+
        '  \"sum_building_sqft\": 2495,'+
        '  \"year_built\": 2018,'+
        '  \"active\": true,'+
        '  \"residential_usable_area\": 0,'+
        '  \"direction_left\": \"N\",'+
        '  \"historic_district\": \"string\",'+
        '  \"zip4\": \"string\",'+
        '  \"mode\": \"string\",'+
        '  \"census_tract\": 250173541003344,'+
        '  \"neighborhood_name\": \"Porter Square\",'+
        '  \"residential_units\": 5,'+
        '  \"fips\": \"25025\",'+
        '  \"legal_description\": \"\",'+
        '  \"floors\": 2,'+
        '  \"garage_usable_area\": 0,'+
        '  \"zoning_district_2_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"lot_size_sqft\": 14880,'+
        '  \"zoning_district_1\": \"string\",'+
        '  \"commercial_usable_area\": 0,'+
        '  \"retail_usable_area\": 0,'+
        '  \"zoning_district_1_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"asset_category\": \"string\",'+
        '  \"subway_entrances_and_distances\": \"string\",'+
        '  \"location\": {'+
        '    \"lon\": -73.178235641,'+
        '    \"lat\": 40.283745746'+
        '  },'+
        '  \"city\": \"string\",'+
        '  \"state\": \"string\",'+
        '  \"std_land_use_code\": \"601\",'+
        '  \"apn\": \"string\",'+
        '  \"sanborn_map_number\": \"string\",'+
        '  \"lot_size_depth_feet\": 153,'+
        '  \"mtg_update_time\": \"2010-05-22\",'+
        '  \"std_land_use_code_description\": \"Hotel\",'+
        '  \"landmark\": \"string\",'+
        '  \"existing_far\": 0,'+
        '  \"municipality\": \"Cambridge\",'+
        '  \"depth\": 45,'+
        '  \"max_floor_plate\": 150,'+
        '  \"existing_square_footage\": 0,'+
        '  \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\",'+
        '  \"split_boundary\": true,'+
        '  \"existing_floor_area_ratio\": 18.53,'+
        '  \"fips_county\": \"Middlesex County\",'+
        '  \"tax_update_time\": \"2010-05-22\",'+
        '  \"commercial_units\": 15,'+
        '  \"zoning\": \"BC\",'+
        '  \"year_renovated\": 2010,'+
        '  \"building_class\": \"string\",'+
        '  \"other_usable_area\": 0,'+
        '  \"parcel_shape_ids\": ['+
        '    \"1037845900\"'+
        '  ],'+
        '  \"sale_update_time\": \"2010-05-22\",'+
        '  \"house_nbr\": \"string\",'+
        '  \"master_update_time\": \"2010-05-22\",'+
        '  \"zoning_map_number\": \"string\",'+
        '  \"factory_usable_area\": 0,'+
        '  \"sum_buildings_nbr\": 1,'+
        '  \"storage_usable_area\": 0,'+
        '  \"opp_zone\": true,'+
        '  \"lot_size_acres\": 0.3416,'+
        '  \"shape_update_time\": \"2010-05-22\",'+
        '  \"sf_of_building_area\": 2495,'+
        '  \"deprecation_date\": \"2010-05-22\",'+
        '  \"special_purpose_district\": \"string\",'+
        '  \"building_area\": 2495,'+
        '  \"office_usable_area\": 0'+
        '}';
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"first_name\": \"BRYSON\",'+
    '            \"last_name\": \"RICHARD W\",'+        
            
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+    
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 1/2 Pomona Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"715250e0-a235-5678-a34b-75931dc7c4ca\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 49,'+
    '          \"name\": \"Johnson, Glenn & Assoc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394956\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 190000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1990'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 49,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Glenn Johnson\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Johnson, Glenn & Assoc\",'+
    '                \"title\": \"OWNER\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624394957\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Park Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"4c6131f4-8d44-577b-a240-2c3ba5f13537\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 47,'+
    '          \"name\": \"Ocean Maid Seafoods, Inc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624381718\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 570000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1991'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 47,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"J D Aguilar\",'+
        '            \"first_name\": \"J D Aguilar\",'+    
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Ocean Maid Seafoods, Inc\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624381718\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"efe35b44-dbfb-53ee-912c-0419ce92ed37\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 45,'+
    '          \"name\": \"Tempting Films US LLC\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624778920\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 38339,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2014'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 45,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Timothy Stickler\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Tempting Films US LLC\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624778920\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 6\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"3f3bf6f2-3ffc-5855-a6a6-93645a9d7dbb\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 43,'+
    '          \"name\": \"Jon Nickson Photography\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624368885\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 104025,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2007'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 43,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Traci Nicksory\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Jon Nickson Photography\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624368885\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bay Shore Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 0,'+
    '          \"id\": \"33e5d2dd-c81f-523d-8519-1709b4d04a1c\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 42,'+
    '          \"name\": \"Dorcas Baldwin\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624342306\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 0,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2010'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 42,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Dorcas Baldwin\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Dorcas Baldwin\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624342306\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bennett Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"7823434d-941e-5309-94aa-b5d336c2731d\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 40,'+
    '          \"name\": \"Pismo Consulting LLC\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 34328,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2017'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 40,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Roger Blakely\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Pismo Consulting LLC\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": [],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 38,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 38,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 37,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 37,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        String json3 = '{'+
    '  \"mortgages\": ['+
    '    {'+
    '      \"borrower_full_name\": \"VENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLCVENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": \"767 THIRD AVENUE LLC\",'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": \"57381\",'+
    '      \"document_number\": \"57381\",'+
        '      \"term_months\": \"57381\",'+    
    '      \"foreclosure\": \"Modification of Mortgage\",'+
        '      \"rate\": \"Modification of Mortgage\",'+    
        '      \"document_type\": \"Modification of Mortgage\",'+    
    '      \"signatory2_title\": \"business entity\",'+
        '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"morhttps://bigrealestate--developerp.my.salesforce.com/s.giftgage_amount\": 66004000,'+
    '      \"mortgage_id\": \"mid-55d63c18-6ee6-574f-9baf-0edea61ab1c4\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
        '      \"source_doc\": \"CONVENTIONAL\",'+    
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2016-02-22\",'+
        '      \"due_date\": \"2016-02-22\",'+    
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"transaction_type\": \"REFINANCE\",'+
        '      \"seller_carry_back\": \"REFINANCE\",'+
        '      \"note_holder\": \"REFINANCE\"'+      
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"382494\",'+
    '      \"document_type\": \"Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 4000000,'+
    '      \"mortgage_id\": \"mid-3aa88a71-89ac-54e1-ad07-20c64c4f62f9\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2010-11-15\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"430383\",'+
    '      \"document_type\": \"Deed of Trust\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"BANK OF SCOTLAND\",'+
    '      \"mortgage_amount\": 24648023,'+
    '      \"mortgage_id\": \"mid-cb91388b-6f3d-5f59-a833-b48b32ee0fdf\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2003-10-21\",'+
    '      \"refi_flag\": \"Yes\",'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": null,'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-43403213-569e-5ae4-9441-b02e6a5d4c82\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": null,'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"borrower_full_name\": \"767 3 AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": \"Deed\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ],'+
    '  \"mortgages_update_time\": \"2019-11-08\"'+
    '}';
        String json4 = '{'+
    '  \"sale_update_time\": \"2019-12-15\",'+
    '  \"sales\": ['+
    '    {'+
    '      \"book_page\": \"26530212\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
        '      \"per_residential_unit\": \"123\",'+
        '      \"percent_transferred\": \"123\",'+    
        '      \"source_doc\": \"Deed\",'+
        '      \"acris_id\": \"Deed\",'+
        '      \"foreclosed\": \"Deed\",'+
        '      \"document_number\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\":\"20252252\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8074b057-f2ab-5e88-9e85-ca269cde64f4\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000197\",'+
    '      \"buyers\": ['+
    '        \"K-767 CO\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"K-767 CO\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-e32257b8-7fb6-56d4-95d1-40c3887304f8\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN MELVYN\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN MELVYN\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"26530207\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\": 0,'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8aa95716-020b-54c0-8a06-a94058879df9\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET FEE LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET FEE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"buyers\": ['+
    '        \"767 3 AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 3 AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"cash_mortgage_purchase\": true,'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN JOHN ST FEE L L C ROBE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN JOHN ST FEE L L C ROBE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC && /EA\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC && /EA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 30901000,'+
    '      \"sale_date\": \"1997-11-14\",'+
    '      \"sales_id\": \"sid-b11b7f31-fc79-58c6-a022-9043a8945c1d\",'+
    '      \"sellers\": [],'+
    '      \"sf_of_building_area\": 122.46556015281939,'+
    '      \"sf_of_lot_area\": 2269.295733274583,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000789\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST LEASEHOLD LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 13287500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-25e7fd98-04f4-5616-bdd7-8c747cf9da68\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E L P XI JULI\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E L P XI JULI\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 52.66046828680585,'+
    '      \"sf_of_lot_area\": 975.802305941103,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000785\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 17613500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-acbb64b9-bc67-5318-929f-e329c0b30dce\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E LP XI JULIE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E LP XI JULIE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 69.80509186601354,'+
    '      \"sf_of_lot_area\": 1293.4934273334802,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002506001821\",'+
    '      \"buyers\": ['+
    '        \"CARLYL R E LTD PARTNERSHIP\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"CARLYL R E LTD PARTNERSHIP\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-10-16\",'+
    '      \"sale_date\": \"1997-07-31\",'+
    '      \"sales_id\": \"sid-ac838f69-f4cc-53fc-856f-6647723968d4\",'+
    '      \"sellers\": ['+
    '        \"767 THIRD AVE ASSOCS ROBERT KA\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVE ASSOCS ROBERT KA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ]'+
    '}';
        String json5 = '{'+
    '  \"tax_update_time\": \"2019-11-08\",'+
    '  \"taxes\": ['+
    '    {'+
    '      \"amount\": 4863097.2,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": \"test\",'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2019'+
    '    },'+
    '    {'+
    '      \"amount\": 4873754.16,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2018'+
    '    },'+
    '    {'+
    '      \"amount\": 4923489.6,'+
    '      \"assessed_improvement_value\": 39005100,'+
    '      \"improvement_market_value\": 86678000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49805100,'+
    '      \"total_market_value\": 110678000,'+
    '      \"year\": 2017'+
    '    },'+
    '    {'+
    '      \"amount\": 4762596.22,'+
    '      \"assessed_improvement_value\": 38390850,'+
    '      \"improvement_market_value\": 85313000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49190850,'+
    '      \"total_market_value\": 109313000,'+
    '      \"year\": 2016'+
    '    }'+
    '  ]'+
    '}';
        
        ReonomyPropertyDetialsController.resJson = json; 
        ReonomyPropertyDetialsController.resJsonmortgages =  json3;
        ReonomyPropertyDetialsController.resJsonsales =  json4;
        ReonomyPropertyDetialsController.resJsontaxes =  json5;
        PropertyDetailJSON2Apex obj = PropertyDetailJSON2Apex.parse(json);
        
        MortgagesJSON2Apex obj2 = MortgagesJSON2Apex.parse (json3);
        SalesJSON2Apex obj3 = SalesJSON2Apex.parse(json4);
        TaxesJSON2Apex obj4 = TaxesJSON2Apex.parse(json5);
        System.assert(obj != null);
        System.assert(obj2 != null);
        System.assert(obj3 != null);
        System.assert(obj4 != null);
        
        
        ReonomyPropertyDetialsController.propertyDetail = obj;
        ReonomyPropertyDetialsController.mortgagesDetail = obj2;
        ReonomyPropertyDetialsController.salesDetail = obj3;
        ReonomyPropertyDetialsController.taxesDetail = obj4;
        ReonomyPropertyDetialsController.resJson = json;
        ReonomyPropertyDetialsController.apiResponse ='OK';
        
        String res = ReonomyPropertyDetialsController.getPropertyID(property.id);
        try{
            // individual
             system.debug('individual ???');
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        }catch(Exception e){}

        ReonomyPropertyDetialsController.getMortgages(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getSales(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getTaxes(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getReonomyLWCPropertyID(property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);
        
        
        //Assert the name field and saved expense
      //  System.assertEquals('Data Updated',res );
        Test.stopTest();
    }
    /*static testMethod void test9(){
        //Create new expense and insert it into the database 
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'LongBeach@gmail.com';   
        insert acc;
        con.LastName = 'test2';
        
        property.Name = 'test';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
            String json = '{'+
        '  \"zip5\": \"string\",'+
        '  \"lot_size_frontage_feet\": 89.42,'+
        '  \"zoning_district_2\": \"string\",'+
        '  \"commercial_overlay_2\": \"string\",'+
        '  \"ownership\": {'+
        '    \"has_grey_addresses\": true,'+
        '    \"has_grey_emails\": true,'+
        '    \"grey_matches_count\": 0,'+
        '    \"has_green_phones\": true,'+
        '    \"has_green_emails\": true,'+
        '    \"has_grey_phones\": true,'+
        '    \"has_green_addresses\": true,'+
        '    \"green_matches_count\": 0,'+
        '    \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '  },'+
        '  \"mcd_name\": \"Cambridge\",'+
        '  \"direction_right\": \"E\",'+
        '  \"street\": \"string\",'+
        '  \"commercial_overlay_1\": \"string\",'+
        '  \"building_update_time\": \"2010-05-22\",'+
        '  \"assemblage_id\": \"4c210edf-27af-5524-8ba1-2a106213fa91\",'+
        '  \"msa_name\": \"Boston-Cambridge-Newton, MA-NH\",'+
        '  \"frontage\": 16,'+
        '  \"owner_update_time\": \"2010-05-22\",'+
        '  \"total_units\": 10,'+
        '  \"sum_building_sqft\": 2495,'+
        '  \"year_built\": 2018,'+
        '  \"active\": true,'+
        '  \"residential_usable_area\": 0,'+
        '  \"direction_left\": \"N\",'+
        '  \"historic_district\": \"string\",'+
        '  \"zip4\": \"string\",'+
        '  \"mode\": \"string\",'+
        '  \"census_tract\": 250173541003344,'+
        '  \"neighborhood_name\": \"Porter Square\",'+
        '  \"residential_units\": 5,'+
        '  \"fips\": \"25025\",'+
        '  \"legal_description\": \"\",'+
        '  \"floors\": 2,'+
        '  \"garage_usable_area\": 0,'+
        '  \"zoning_district_2_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"lot_size_sqft\": 14880,'+
        '  \"zoning_district_1\": \"string\",'+
        '  \"commercial_usable_area\": 0,'+
        '  \"retail_usable_area\": 0,'+
        '  \"zoning_district_1_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"asset_category\": \"string\",'+
        '  \"subway_entrances_and_distances\": \"string\",'+
        '  \"location\": {'+
        '    \"lon\": -73.178235641,'+
        '    \"lat\": 40.283745746'+
        '  },'+
        '  \"city\": \"string\",'+
        '  \"state\": \"string\",'+
        '  \"std_land_use_code\": \"601\",'+
        '  \"apn\": \"string\",'+
        '  \"sanborn_map_number\": \"string\",'+
        '  \"lot_size_depth_feet\": 153,'+
        '  \"mtg_update_time\": \"2010-05-22\",'+
        '  \"std_land_use_code_description\": \"Hotel\",'+
        '  \"landmark\": \"string\",'+
        '  \"existing_far\": 0,'+
        '  \"municipality\": \"Cambridge\",'+
        '  \"depth\": 45,'+
        '  \"max_floor_plate\": 150,'+
        '  \"existing_square_footage\": 0,'+
        '  \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\",'+
        '  \"split_boundary\": true,'+
        '  \"existing_floor_area_ratio\": 18.53,'+
        '  \"fips_county\": \"Middlesex County\",'+
        '  \"tax_update_time\": \"2010-05-22\",'+
        '  \"commercial_units\": 15,'+
        '  \"zoning\": \"BC\",'+
        '  \"year_renovated\": 2010,'+
        '  \"building_class\": \"string\",'+
        '  \"other_usable_area\": 0,'+
        '  \"parcel_shape_ids\": ['+
        '    \"1037845900\"'+
        '  ],'+
        '  \"sale_update_time\": \"2010-05-22\",'+
        '  \"house_nbr\": \"string\",'+
        '  \"master_update_time\": \"2010-05-22\",'+
        '  \"zoning_map_number\": \"string\",'+
        '  \"factory_usable_area\": 0,'+
        '  \"sum_buildings_nbr\": 1,'+
        '  \"storage_usable_area\": 0,'+
        '  \"opp_zone\": true,'+
        '  \"lot_size_acres\": 0.3416,'+
        '  \"shape_update_time\": \"2010-05-22\",'+
        '  \"sf_of_building_area\": 2495,'+
        '  \"deprecation_date\": \"2010-05-22\",'+
        '  \"special_purpose_district\": \"string\",'+
        '  \"building_area\": 2495,'+
        '  \"office_usable_area\": 0'+
        '}';
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"first_name\": \"BRYSON RICHARD W\",'+       
            
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394958\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394959\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394960\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394961\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394966\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 1/2 Pomona Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"715250e0-a235-5678-a34b-75931dc7c4ca\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 49,'+
    '          \"name\": \"Johnson, Glenn & Assoc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394963\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 190000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1990'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 49,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Glenn Johnson\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Johnson, Glenn & Assoc\",'+
    '                \"title\": \"OWNER\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624394964\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Park Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"4c6131f4-8d44-577b-a240-2c3ba5f13537\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 47,'+
    '          \"name\": \"Ocean Maid Seafoods, Inc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624381718\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 570000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1991'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 47,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"J D Aguilar\",'+
        '            \"first_name\": \"J D Aguilar\",'+    
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Ocean Maid Seafoods, Inc\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624381718\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"efe35b44-dbfb-53ee-912c-0419ce92ed37\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 45,'+
    '          \"name\": \"Tempting Films US LLC\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624778920\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 38339,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2014'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 45,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Timothy Stickler\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Tempting Films US LLC\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624778920\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 6\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"3f3bf6f2-3ffc-5855-a6a6-93645a9d7dbb\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 43,'+
    '          \"name\": \"Jon Nickson Photography\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624368885\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 104025,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2007'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 43,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Traci Nicksory\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Jon Nickson Photography\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624368885\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bay Shore Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 0,'+
    '          \"id\": \"33e5d2dd-c81f-523d-8519-1709b4d04a1c\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 42,'+
    '          \"name\": \"Dorcas Baldwin\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624342306\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 0,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2010'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 42,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Dorcas Baldwin\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Dorcas Baldwin\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624342306\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bennett Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"7823434d-941e-5309-94aa-b5d336c2731d\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 40,'+
    '          \"name\": \"Pismo Consulting LLC\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 34328,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2017'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 40,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Roger Blakely\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Pismo Consulting LLC\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": [],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 38,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 38,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 37,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 37,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        String json3 = '{'+
    '  \"mortgages\": ['+
    '    {'+
    '      \"borrower_full_name\": \"VENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLCVENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": \"767 THIRD AVENUE LLC\",'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": \"57381\",'+
    '      \"document_number\": \"57381\",'+
        '      \"term_months\": \"57381\",'+    
    '      \"foreclosure\": \"Modification of Mortgage\",'+
        '      \"rate\": \"Modification of Mortgage\",'+    
        '      \"document_type\": \"Modification of Mortgage\",'+    
    '      \"signatory2_title\": \"business entity\",'+
        '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"morhttps://bigrealestate--developerp.my.salesforce.com/s.giftgage_amount\": 66004000,'+
    '      \"mortgage_id\": \"mid-55d63c18-6ee6-574f-9baf-0edea61ab1c4\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
        '      \"source_doc\": \"CONVENTIONAL\",'+    
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2016-02-22\",'+
        '      \"due_date\": \"2016-02-22\",'+    
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"transaction_type\": \"REFINANCE\",'+
        '      \"seller_carry_back\": \"REFINANCE\",'+
        '      \"note_holder\": \"REFINANCE\"'+      
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"382494\",'+
    '      \"document_type\": \"Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 4000000,'+
    '      \"mortgage_id\": \"mid-3aa88a71-89ac-54e1-ad07-20c64c4f62f9\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2010-11-15\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"430383\",'+
    '      \"document_type\": \"Deed of Trust\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"BANK OF SCOTLAND\",'+
    '      \"mortgage_amount\": 24648023,'+
    '      \"mortgage_id\": \"mid-cb91388b-6f3d-5f59-a833-b48b32ee0fdf\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2003-10-21\",'+
    '      \"refi_flag\": \"Yes\",'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": null,'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-43403213-569e-5ae4-9441-b02e6a5d4c82\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": null,'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"borrower_full_name\": \"767 3 AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": \"Deed\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ],'+
    '  \"mortgages_update_time\": \"2019-11-08\"'+
    '}';
        String json4 = '{'+
    '  \"sale_update_time\": \"2019-12-15\",'+
    '  \"sales\": ['+
    '    {'+
    '      \"book_page\": \"26530212\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
        '      \"per_residential_unit\": \"123\",'+
        '      \"percent_transferred\": \"123\",'+    
        '      \"source_doc\": \"Deed\",'+
        '      \"acris_id\": \"Deed\",'+
        '      \"foreclosed\": \"Deed\",'+
        '      \"document_number\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\":\"20252252\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8074b057-f2ab-5e88-9e85-ca269cde64f4\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000197\",'+
    '      \"buyers\": ['+
    '        \"K-767 CO\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"K-767 CO\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-e32257b8-7fb6-56d4-95d1-40c3887304f8\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN MELVYN\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN MELVYN\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"26530207\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\": 0,'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8aa95716-020b-54c0-8a06-a94058879df9\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET FEE LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET FEE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"buyers\": ['+
    '        \"767 3 AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 3 AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"cash_mortgage_purchase\": true,'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN JOHN ST FEE L L C ROBE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN JOHN ST FEE L L C ROBE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC && /EA\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC && /EA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 30901000,'+
    '      \"sale_date\": \"1997-11-14\",'+
    '      \"sales_id\": \"sid-b11b7f31-fc79-58c6-a022-9043a8945c1d\",'+
    '      \"sellers\": [],'+
    '      \"sf_of_building_area\": 122.46556015281939,'+
    '      \"sf_of_lot_area\": 2269.295733274583,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000789\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST LEASEHOLD LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 13287500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-25e7fd98-04f4-5616-bdd7-8c747cf9da68\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E L P XI JULI\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E L P XI JULI\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 52.66046828680585,'+
    '      \"sf_of_lot_area\": 975.802305941103,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000785\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 17613500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-acbb64b9-bc67-5318-929f-e329c0b30dce\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E LP XI JULIE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E LP XI JULIE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 69.80509186601354,'+
    '      \"sf_of_lot_area\": 1293.4934273334802,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002506001821\",'+
    '      \"buyers\": ['+
    '        \"CARLYL R E LTD PARTNERSHIP\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"CARLYL R E LTD PARTNERSHIP\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-10-16\",'+
    '      \"sale_date\": \"1997-07-31\",'+
    '      \"sales_id\": \"sid-ac838f69-f4cc-53fc-856f-6647723968d4\",'+
    '      \"sellers\": ['+
    '        \"767 THIRD AVE ASSOCS ROBERT KA\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVE ASSOCS ROBERT KA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ]'+
    '}';
        String json5 = '{'+
    '  \"tax_update_time\": \"2019-11-08\",'+
    '  \"taxes\": ['+
    '    {'+
    '      \"amount\": 4863097.2,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": \"test\",'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2019'+
    '    },'+
    '    {'+
    '      \"amount\": 4873754.16,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2018'+
    '    },'+
    '    {'+
    '      \"amount\": 4923489.6,'+
    '      \"assessed_improvement_value\": 39005100,'+
    '      \"improvement_market_value\": 86678000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49805100,'+
    '      \"total_market_value\": 110678000,'+
    '      \"year\": 2017'+
    '    },'+
    '    {'+
    '      \"amount\": 4762596.22,'+
    '      \"assessed_improvement_value\": 38390850,'+
    '      \"improvement_market_value\": 85313000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49190850,'+
    '      \"total_market_value\": 109313000,'+
    '      \"year\": 2016'+
    '    }'+
    '  ]'+
    '}';
        
        ReonomyPropertyDetialsController.resJson = json; 
        ReonomyPropertyDetialsController.resJsonmortgages =  json3;
        ReonomyPropertyDetialsController.resJsonsales =  json4;
        ReonomyPropertyDetialsController.resJsontaxes =  json5;
        PropertyDetailJSON2Apex obj = PropertyDetailJSON2Apex.parse(json);
        
        MortgagesJSON2Apex obj2 = MortgagesJSON2Apex.parse (json3);
        SalesJSON2Apex obj3 = SalesJSON2Apex.parse(json4);
        TaxesJSON2Apex obj4 = TaxesJSON2Apex.parse(json5);
        System.assert(obj != null);
        System.assert(obj2 != null);
        System.assert(obj3 != null);
        System.assert(obj4 != null);
        
        
        ReonomyPropertyDetialsController.propertyDetail = obj;
        ReonomyPropertyDetialsController.mortgagesDetail = obj2;
        ReonomyPropertyDetialsController.salesDetail = obj3;
        ReonomyPropertyDetialsController.taxesDetail = obj4;
        ReonomyPropertyDetialsController.resJson = json;
        ReonomyPropertyDetialsController.apiResponse ='OK';
        
        String res = ReonomyPropertyDetialsController.getPropertyID(property.id);
        try{
            // individual
             system.debug('individual ???');
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        }catch(Exception e){}

        ReonomyPropertyDetialsController.getMortgages(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getSales(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getTaxes(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getReonomyLWCPropertyID(property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);
        
        
        //Assert the name field and saved expense
      //  System.assertEquals('Data Updated',res );
        Test.stopTest();
    }*/
    static testMethod void test10(){
        //Create new expense and insert it into the database 
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'LongBeach@gmail.com';   
        acc.Primary_Phone__c = '123456';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
            String json = '{'+
        '  \"zip5\": \"string\",'+
        '  \"lot_size_frontage_feet\": 89.42,'+
        '  \"zoning_district_2\": \"string\",'+
        '  \"commercial_overlay_2\": \"string\",'+
        '  \"ownership\": {'+
        '    \"has_grey_addresses\": true,'+
        '    \"has_grey_emails\": true,'+
        '    \"grey_matches_count\": 0,'+
        '    \"has_green_phones\": true,'+
        '    \"has_green_emails\": true,'+
        '    \"has_grey_phones\": true,'+
        '    \"has_green_addresses\": true,'+
        '    \"green_matches_count\": 0,'+
        '    \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '  },'+
        '  \"mcd_name\": \"Cambridge\",'+
        '  \"direction_right\": \"E\",'+
        '  \"street\": \"string\",'+
        '  \"commercial_overlay_1\": \"string\",'+
        '  \"building_update_time\": \"2010-05-22\",'+
        '  \"assemblage_id\": \"4c210edf-27af-5524-8ba1-2a106213fa91\",'+
        '  \"msa_name\": \"Boston-Cambridge-Newton, MA-NH\",'+
        '  \"frontage\": 16,'+
        '  \"owner_update_time\": \"2010-05-22\",'+
        '  \"total_units\": 10,'+
        '  \"sum_building_sqft\": 2495,'+
        '  \"year_built\": 2018,'+
        '  \"active\": true,'+
        '  \"residential_usable_area\": 0,'+
        '  \"direction_left\": \"N\",'+
        '  \"historic_district\": \"string\",'+
        '  \"zip4\": \"string\",'+
        '  \"mode\": \"string\",'+
        '  \"census_tract\": 250173541003344,'+
        '  \"neighborhood_name\": \"Porter Square\",'+
        '  \"residential_units\": 5,'+
        '  \"fips\": \"25025\",'+
        '  \"legal_description\": \"\",'+
        '  \"floors\": 2,'+
        '  \"garage_usable_area\": 0,'+
        '  \"zoning_district_2_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"lot_size_sqft\": 14880,'+
        '  \"zoning_district_1\": \"string\",'+
        '  \"commercial_usable_area\": 0,'+
        '  \"retail_usable_area\": 0,'+
        '  \"zoning_district_1_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"asset_category\": \"string\",'+
        '  \"subway_entrances_and_distances\": \"string\",'+
        '  \"location\": {'+
        '    \"lon\": -73.178235641,'+
        '    \"lat\": 40.283745746'+
        '  },'+
        '  \"city\": \"string\",'+
        '  \"state\": \"string\",'+
        '  \"std_land_use_code\": \"601\",'+
        '  \"apn\": \"string\",'+
        '  \"sanborn_map_number\": \"string\",'+
        '  \"lot_size_depth_feet\": 153,'+
        '  \"mtg_update_time\": \"2010-05-22\",'+
        '  \"std_land_use_code_description\": \"Hotel\",'+
        '  \"landmark\": \"string\",'+
        '  \"existing_far\": 0,'+
        '  \"municipality\": \"Cambridge\",'+
        '  \"depth\": 45,'+
        '  \"max_floor_plate\": 150,'+
        '  \"existing_square_footage\": 0,'+
        '  \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\",'+
        '  \"split_boundary\": true,'+
        '  \"existing_floor_area_ratio\": 18.53,'+
        '  \"fips_county\": \"Middlesex County\",'+
        '  \"tax_update_time\": \"2010-05-22\",'+
        '  \"commercial_units\": 15,'+
        '  \"zoning\": \"BC\",'+
        '  \"year_renovated\": 2010,'+
        '  \"building_class\": \"string\",'+
        '  \"other_usable_area\": 0,'+
        '  \"parcel_shape_ids\": ['+
        '    \"1037845900\"'+
        '  ],'+
        '  \"sale_update_time\": \"2010-05-22\",'+
        '  \"house_nbr\": \"string\",'+
        '  \"master_update_time\": \"2010-05-22\",'+
        '  \"zoning_map_number\": \"string\",'+
        '  \"factory_usable_area\": 0,'+
        '  \"sum_buildings_nbr\": 1,'+
        '  \"storage_usable_area\": 0,'+
        '  \"opp_zone\": true,'+
        '  \"lot_size_acres\": 0.3416,'+
        '  \"shape_update_time\": \"2010-05-22\",'+
        '  \"sf_of_building_area\": 2495,'+
        '  \"deprecation_date\": \"2010-05-22\",'+
        '  \"special_purpose_district\": \"string\",'+
        '  \"building_area\": 2495,'+
        '  \"office_usable_area\": 0'+
        '}';
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"last_name\": \"BRYSON RICHARD W\",'+               
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394806\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394706\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394606\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394506\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394406\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 1/2 Pomona Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"715250e0-a235-5678-a34b-75931dc7c4ca\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 49,'+
    '          \"name\": \"Johnson, Glenn & Assoc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624393906\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 190000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1990'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 49,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Glenn Johnson\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Johnson, Glenn & Assoc\",'+
    '                \"title\": \"OWNER\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624392906\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Park Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"4c6131f4-8d44-577b-a240-2c3ba5f13537\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 47,'+
    '          \"name\": \"Ocean Maid Seafoods, Inc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624381718\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 570000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1991'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 47,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"J D Aguilar\",'+
        '            \"first_name\": \"J D Aguilar\",'+    
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Ocean Maid Seafoods, Inc\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624381718\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"efe35b44-dbfb-53ee-912c-0419ce92ed37\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 45,'+
    '          \"name\": \"Tempting Films US LLC\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624778920\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 38339,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2014'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 45,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Timothy Stickler\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Tempting Films US LLC\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624778920\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 6\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"3f3bf6f2-3ffc-5855-a6a6-93645a9d7dbb\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 43,'+
    '          \"name\": \"Jon Nickson Photography\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624368885\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 104025,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2007'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 43,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Traci Nicksory\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Jon Nickson Photography\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624368885\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bay Shore Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 0,'+
    '          \"id\": \"33e5d2dd-c81f-523d-8519-1709b4d04a1c\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 42,'+
    '          \"name\": \"Dorcas Baldwin\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624342306\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 0,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2010'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 42,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Dorcas Baldwin\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Dorcas Baldwin\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624342306\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bennett Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"7823434d-941e-5309-94aa-b5d336c2731d\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 40,'+
    '          \"name\": \"Pismo Consulting LLC\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 34328,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2017'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 40,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Roger Blakely\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Pismo Consulting LLC\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": [],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 38,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 38,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 37,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 37,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        String json3 = '{'+
    '  \"mortgages\": ['+
    '    {'+
    '      \"borrower_full_name\": \"VENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLCVENUE 123LLC767 THIRD AVENUE LLC767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": \"767 THIRD AVENUE LLC\",'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": \"57381\",'+
    '      \"document_number\": \"57381\",'+
        '      \"term_months\": \"57381\",'+    
    '      \"foreclosure\": \"Modification of Mortgage\",'+
        '      \"rate\": \"Modification of Mortgage\",'+    
        '      \"document_type\": \"Modification of Mortgage\",'+    
    '      \"signatory2_title\": \"business entity\",'+
        '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"morhttps://bigrealestate--developerp.my.salesforce.com/s.giftgage_amount\": 66004000,'+
    '      \"mortgage_id\": \"mid-55d63c18-6ee6-574f-9baf-0edea61ab1c4\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
        '      \"source_doc\": \"CONVENTIONAL\",'+    
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2016-02-22\",'+
        '      \"due_date\": \"2016-02-22\",'+    
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"transaction_type\": \"REFINANCE\",'+
        '      \"seller_carry_back\": \"REFINANCE\",'+
        '      \"note_holder\": \"REFINANCE\"'+      
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"382494\",'+
    '      \"document_type\": \"Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 4000000,'+
    '      \"mortgage_id\": \"mid-3aa88a71-89ac-54e1-ad07-20c64c4f62f9\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2010-11-15\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"430383\",'+
    '      \"document_type\": \"Deed of Trust\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"BANK OF SCOTLAND\",'+
    '      \"mortgage_amount\": 24648023,'+
    '      \"mortgage_id\": \"mid-cb91388b-6f3d-5f59-a833-b48b32ee0fdf\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2003-10-21\",'+
    '      \"refi_flag\": \"Yes\",'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": null,'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-43403213-569e-5ae4-9441-b02e6a5d4c82\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": null,'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"borrower_full_name\": \"767 3 AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": \"Deed\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ],'+
    '  \"mortgages_update_time\": \"2019-11-08\"'+
    '}';
        String json4 = '{'+
    '  \"sale_update_time\": \"2019-12-15\",'+
    '  \"sales\": ['+
    '    {'+
    '      \"book_page\": \"26530212\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
        '      \"per_residential_unit\": \"123\",'+
        '      \"percent_transferred\": \"123\",'+    
        '      \"source_doc\": \"Deed\",'+
        '      \"acris_id\": \"Deed\",'+
        '      \"foreclosed\": \"Deed\",'+
        '      \"document_number\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\":\"20252252\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8074b057-f2ab-5e88-9e85-ca269cde64f4\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLCJOHN STREET LEASEHOLD LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000197\",'+
    '      \"buyers\": ['+
    '        \"K-767 CO\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"K-767 CO\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-e32257b8-7fb6-56d4-95d1-40c3887304f8\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN MELVYN\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN MELVYN\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"26530207\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\": 0,'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8aa95716-020b-54c0-8a06-a94058879df9\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET FEE LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET FEE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"buyers\": ['+
    '        \"767 3 AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 3 AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"cash_mortgage_purchase\": true,'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN JOHN ST FEE L L C ROBE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN JOHN ST FEE L L C ROBE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC && /EA\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC && /EA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 30901000,'+
    '      \"sale_date\": \"1997-11-14\",'+
    '      \"sales_id\": \"sid-b11b7f31-fc79-58c6-a022-9043a8945c1d\",'+
    '      \"sellers\": [],'+
    '      \"sf_of_building_area\": 122.46556015281939,'+
    '      \"sf_of_lot_area\": 2269.295733274583,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000789\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST LEASEHOLD LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 13287500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-25e7fd98-04f4-5616-bdd7-8c747cf9da68\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E L P XI JULI\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E L P XI JULI\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 52.66046828680585,'+
    '      \"sf_of_lot_area\": 975.802305941103,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000785\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 17613500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-acbb64b9-bc67-5318-929f-e329c0b30dce\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E LP XI JULIE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E LP XI JULIE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 69.80509186601354,'+
    '      \"sf_of_lot_area\": 1293.4934273334802,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002506001821\",'+
    '      \"buyers\": ['+
    '        \"CARLYL R E LTD PARTNERSHIP\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"CARLYL R E LTD PARTNERSHIP\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-10-16\",'+
    '      \"sale_date\": \"1997-07-31\",'+
    '      \"sales_id\": \"sid-ac838f69-f4cc-53fc-856f-6647723968d4\",'+
    '      \"sellers\": ['+
    '        \"767 THIRD AVE ASSOCS ROBERT KA\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVE ASSOCS ROBERT KA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ]'+
    '}';
        String json5 = '{'+
    '  \"tax_update_time\": \"2019-11-08\",'+
    '  \"taxes\": ['+
    '    {'+
    '      \"amount\": 4863097.2,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": \"test\",'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2019'+
    '    },'+
    '    {'+
    '      \"amount\": 4873754.16,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2018'+
    '    },'+
    '    {'+
    '      \"amount\": 4923489.6,'+
    '      \"assessed_improvement_value\": 39005100,'+
    '      \"improvement_market_value\": 86678000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49805100,'+
    '      \"total_market_value\": 110678000,'+
    '      \"year\": 2017'+
    '    },'+
    '    {'+
    '      \"amount\": 4762596.22,'+
    '      \"assessed_improvement_value\": 38390850,'+
    '      \"improvement_market_value\": 85313000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49190850,'+
    '      \"total_market_value\": 109313000,'+
    '      \"year\": 2016'+
    '    }'+
    '  ]'+
    '}';
        
        ReonomyPropertyDetialsController.resJson = json; 
        ReonomyPropertyDetialsController.resJsonmortgages =  json3;
        ReonomyPropertyDetialsController.resJsonsales =  json4;
        ReonomyPropertyDetialsController.resJsontaxes =  json5;
        PropertyDetailJSON2Apex obj = PropertyDetailJSON2Apex.parse(json);
        
        MortgagesJSON2Apex obj2 = MortgagesJSON2Apex.parse (json3);
        SalesJSON2Apex obj3 = SalesJSON2Apex.parse(json4);
        TaxesJSON2Apex obj4 = TaxesJSON2Apex.parse(json5);
        System.assert(obj != null);
        System.assert(obj2 != null);
        System.assert(obj3 != null);
        System.assert(obj4 != null);
        
        
        ReonomyPropertyDetialsController.propertyDetail = obj;
        ReonomyPropertyDetialsController.mortgagesDetail = obj2;
        ReonomyPropertyDetialsController.salesDetail = obj3;
        ReonomyPropertyDetialsController.taxesDetail = obj4;
        ReonomyPropertyDetialsController.resJson = json;
        ReonomyPropertyDetialsController.apiResponse ='OK';
        
        String res = ReonomyPropertyDetialsController.getPropertyID(property.id);
        try{
            // individual
             system.debug('individual ???');
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        }catch(Exception e){}

        ReonomyPropertyDetialsController.getMortgages(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getSales(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getTaxes(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getReonomyLWCPropertyID(property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);
        
        
        //Assert the name field and saved expense
      //  System.assertEquals('Data Updated',res );
        Test.stopTest();
    }
	static testMethod void test11(){
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();    
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 1, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'Elite Coffee Service';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'LongBeach@gmail.com';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
        String json1 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 102,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": ['+   
    '          ],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+

            '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 138,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 105,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5634394906\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5644394906\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5654394906\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5664394906\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5674394906\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 130,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
            
    try{
            // company 
          system.debug('company ???' + json1);
            List<OwnerJSON2Apex> obj1 = OwnerJSON2Apex.parse(json1);
            system.debug('json1 ???' + json1);
            //System.assert(obj1 != null);
            ReonomyPropertyDetialsController.ownerDetail = obj1;
            system.debug('ReonomyPropertyDetialsController.ownerDetail ???' + ReonomyPropertyDetialsController.ownerDetail);
            ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
            system.debug('test test test <><>');
        }catch(Exception e){}
        
    }
    static testMethod void test12(){
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();    
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 1, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'United Seniors of America (usa)';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'longbeach@gmail.com';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
        String json1 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 105,'+
    '          \"name\": \"UNITED SENIORS OF AMERICA (USA)\",'+
    '          \"phones\": ['+
    '          ],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 130,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
            
    try{
            // company 
          system.debug('company ???' + json1);
            List<OwnerJSON2Apex> obj1 = OwnerJSON2Apex.parse(json1);
            system.debug('json1 ???' + json1);
            //System.assert(obj1 != null);
            ReonomyPropertyDetialsController.ownerDetail = obj1;
            system.debug('ReonomyPropertyDetialsController.ownerDetail ???' + ReonomyPropertyDetialsController.ownerDetail);
            ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
            system.debug('test test test <><>');
        }catch(Exception e){}
        
    }
    static testMethod void test13(){
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();    
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 1, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'United Seniors of Americ (usa)';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c = 'longbeach@gmail.com';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
        String json1 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 105,'+
    '          \"name\": \"UNITED SENIORS OF AMERICA (USA)\",'+
    '          \"phones\": ['+
    '          ],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 130,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
            
    try{
            // company 
          system.debug('company ???' + json1);
            List<OwnerJSON2Apex> obj1 = OwnerJSON2Apex.parse(json1);
            system.debug('json1 ???' + json1);
            //System.assert(obj1 != null);
            ReonomyPropertyDetialsController.ownerDetail = obj1;
            system.debug('ReonomyPropertyDetialsController.ownerDetail ???' + ReonomyPropertyDetialsController.ownerDetail);
            ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
            system.debug('test test test <><>');
        }catch(Exception e){}
        
    }
    static testMethod void test14(){
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();    
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 1, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'United Seniors of America (usa)';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
        String json1 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 105,'+
    '          \"name\": \"UNITED SENIORS OF AMERICA (USA)\",'+
    '          \"phones\": ['+
    '          ],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 130,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
            
    try{
            // company 
          system.debug('company ???' + json1);
            List<OwnerJSON2Apex> obj1 = OwnerJSON2Apex.parse(json1);
            system.debug('json1 ???' + json1);
            //System.assert(obj1 != null);
            ReonomyPropertyDetialsController.ownerDetail = obj1;
            system.debug('ReonomyPropertyDetialsController.ownerDetail ???' + ReonomyPropertyDetialsController.ownerDetail);
            ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
            system.debug('test test test <><>');
        }catch(Exception e){}
        
    }
	static testMethod void test15(){
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();    
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 1, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'United Seniors of Americ(usa)';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
        String json1 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 105,'+
    '          \"name\": \"UNITED SENIORS OF AMERICA (USA)\",'+
    '          \"phones\": ['+
    '          ],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 130,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
            
    try{
            // company 
          system.debug('company ???' + json1);
            List<OwnerJSON2Apex> obj1 = OwnerJSON2Apex.parse(json1);
            system.debug('json1 ???' + json1);
            //System.assert(obj1 != null);
            ReonomyPropertyDetialsController.ownerDetail = obj1;
            system.debug('ReonomyPropertyDetialsController.ownerDetail ???' + ReonomyPropertyDetialsController.ownerDetail);
            ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
            system.debug('test test test <><>');
        }catch(Exception e){}
        
    }
    /*static testMethod void test16(){
        Test.startTest();    
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 1, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        acc.Name = 'United Seniors of Americ(usa)';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        insert acc;
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        con.LastName = 'test2';
        
        property.Name = 'test';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
        String json1 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 105,'+
    '          \"name\": \"UNITED SENIORS OF AMERICA (USA)\",'+
    '          \"phones\": ['+
    '          ],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 130,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
            
    try{
            // company 
          system.debug('company ???' + json1);
            List<OwnerJSON2Apex> obj1 = OwnerJSON2Apex.parse(json1);
            system.debug('json1 ???' + json1);
            //System.assert(obj1 != null);
            ReonomyPropertyDetialsController.ownerDetail = obj1;
            system.debug('ReonomyPropertyDetialsController.ownerDetail ???' + ReonomyPropertyDetialsController.ownerDetail);
            ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
            system.debug('test test test <><>');
        }catch(Exception e){}
        
    }*/
    static testMethod void test17(){
        //Create new expense and insert it into the database 
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c ='longbeach@gmail.com';    
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    //'            \"display\": \"BRYSON RICHARD W\",'+
    '            \"first_name\": \"BRYSON\",'+          
    '            \"last_name\": \"RICHARD W\",'+    
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+   
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);

        Test.stopTest();
    }
    static testMethod void test18(){
        //Create new expense and insert it into the database 
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'W BRYSONRICHARD';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c ='longbeach@gmail.com';    
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"display\": \"RICHARD W BRYSON\",'+   
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+   
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);

        Test.stopTest();
    }
    /*static testMethod void test19(){
        //Create new expense and insert it into the database 
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c ='longbeach@gmail.com';    
        insert acc;
        con.LastName = 'test2';
        
        property.Name = 'test';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"first_name\": \"BRYSON RICHARD W\",'+    
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+   
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);

        Test.stopTest();
    }*/
    static testMethod void test20(){
        //Create new expense and insert it into the database 
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c ='longbeach@gmail.com';    
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"last_name\": \"BRYSON RICHARD W\",'+
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+   
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);

        Test.stopTest();
    }
    static testMethod void test21(){
        //Create new expense and insert it into the database 
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'BRYSON RICHARD W';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Primary_Phone__c = '123456';
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        
            String json = '{'+
        '  \"zip5\": \"string\",'+
        '  \"lot_size_frontage_feet\": 89.42,'+
        '  \"zoning_district_2\": \"string\",'+
        '  \"commercial_overlay_2\": \"string\",'+
        '  \"ownership\": {'+
        '    \"has_grey_addresses\": true,'+
        '    \"has_grey_emails\": true,'+
        '    \"grey_matches_count\": 0,'+
        '    \"has_green_phones\": true,'+
        '    \"has_green_emails\": true,'+
        '    \"has_grey_phones\": true,'+
        '    \"has_green_addresses\": true,'+
        '    \"green_matches_count\": 0,'+
        '    \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '  },'+
        '  \"mcd_name\": \"Cambridge\",'+
        '  \"direction_right\": \"E\",'+
        '  \"street\": \"string\",'+
        '  \"commercial_overlay_1\": \"string\",'+
        '  \"building_update_time\": \"2010-05-22\",'+
        '  \"assemblage_id\": \"4c210edf-27af-5524-8ba1-2a106213fa91\",'+
        '  \"msa_name\": \"Boston-Cambridge-Newton, MA-NH\",'+
        '  \"frontage\": 16,'+
        '  \"owner_update_time\": \"2010-05-22\",'+
        '  \"total_units\": 10,'+
        '  \"sum_building_sqft\": 2495,'+
        '  \"year_built\": 2018,'+
        '  \"active\": true,'+
        '  \"residential_usable_area\": 0,'+
        '  \"direction_left\": \"N\",'+
        '  \"historic_district\": \"string\",'+
        '  \"zip4\": \"string\",'+
        '  \"mode\": \"string\",'+
        '  \"census_tract\": 250173541003344,'+
        '  \"neighborhood_name\": \"Porter Square\",'+
        '  \"residential_units\": 5,'+
        '  \"fips\": \"25025\",'+
        '  \"legal_description\": \"\",'+
        '  \"floors\": 2,'+
        '  \"garage_usable_area\": 0,'+
        '  \"zoning_district_2_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"lot_size_sqft\": 14880,'+
        '  \"zoning_district_1\": \"string\",'+
        '  \"commercial_usable_area\": 0,'+
        '  \"retail_usable_area\": 0,'+
        '  \"zoning_district_1_far_mapping\": ['+
        '    {'+
        '      \"high_max_allowable_far\": 0,'+
        '      \"far_category_id\": 0,'+
        '      \"low_max_allowable_far\": 0,'+
        '      \"subdistrict_code\": \"string\",'+
        '      \"is_commerical_overlay\": true,'+
        '      \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\"'+
        '    }'+
        '  ],'+
        '  \"asset_category\": \"string\",'+
        '  \"subway_entrances_and_distances\": \"string\",'+
        '  \"location\": {'+
        '    \"lon\": -73.178235641,'+
        '    \"lat\": 40.283745746'+
        '  },'+
        '  \"city\": \"string\",'+
        '  \"state\": \"string\",'+
        '  \"std_land_use_code\": \"601\",'+
        '  \"apn\": \"string\",'+
        '  \"sanborn_map_number\": \"string\",'+
        '  \"lot_size_depth_feet\": 153,'+
        '  \"mtg_update_time\": \"2010-05-22\",'+
        '  \"std_land_use_code_description\": \"Hotel\",'+
        '  \"landmark\": \"string\",'+
        '  \"existing_far\": 0,'+
        '  \"municipality\": \"Cambridge\",'+
        '  \"depth\": 45,'+
        '  \"max_floor_plate\": 150,'+
        '  \"existing_square_footage\": 0,'+
        '  \"id\": \"3fa85f64-5717-4562-b3fc-2c963f66afa6\",'+
        '  \"split_boundary\": true,'+
        '  \"existing_floor_area_ratio\": 18.53,'+
        '  \"fips_county\": \"Middlesex County\",'+
        '  \"tax_update_time\": \"2010-05-22\",'+
        '  \"commercial_units\": 15,'+
        '  \"zoning\": \"BC\",'+
        '  \"year_renovated\": 2010,'+
        '  \"building_class\": \"string\",'+
        '  \"other_usable_area\": 0,'+
        '  \"parcel_shape_ids\": ['+
        '    \"1037845900\"'+
        '  ],'+
        '  \"sale_update_time\": \"2010-05-22\",'+
        '  \"house_nbr\": \"string\",'+
        '  \"master_update_time\": \"2010-05-22\",'+
        '  \"zoning_map_number\": \"string\",'+
        '  \"factory_usable_area\": 0,'+
        '  \"sum_buildings_nbr\": 1,'+
        '  \"storage_usable_area\": 0,'+
        '  \"opp_zone\": true,'+
        '  \"lot_size_acres\": 0.3416,'+
        '  \"shape_update_time\": \"2010-05-22\",'+
        '  \"sf_of_building_area\": 2495,'+
        '  \"deprecation_date\": \"2010-05-22\",'+
        '  \"special_purpose_district\": \"string\",'+
        '  \"building_area\": 2495,'+
        '  \"office_usable_area\": 0'+
        '}';
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '            \"display\": \"BRYSON RICHARD W\",'+
        '            \"last_name\": \"BRYSON RICHARD W\",'+    
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"LongBeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624398906\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394901\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394902\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394903\",'+
        '              \"type\": \"mobile\"'+    
    '            },'+
        '            {'+
    '              \"number\": \"5624394904\",'+
        '              \"type\": \"mobile\"'+    
    '            }'+    
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 1/2 Pomona Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"715250e0-a235-5678-a34b-75931dc7c4ca\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 49,'+
    '          \"name\": \"Johnson, Glenn & Assoc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624394905\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 190000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1990'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 49,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Glenn Johnson\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Johnson, Glenn & Assoc\",'+
    '                \"title\": \"OWNER\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624394907\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Park Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"4c6131f4-8d44-577b-a240-2c3ba5f13537\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 47,'+
    '          \"name\": \"Ocean Maid Seafoods, Inc\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624381718\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 570000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 1991'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 47,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"J D Aguilar\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Ocean Maid Seafoods, Inc\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624381718\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"efe35b44-dbfb-53ee-912c-0419ce92ed37\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 45,'+
    '          \"name\": \"Tempting Films US LLC\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624778920\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 38339,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2014'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 45,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Timothy Stickler\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Tempting Films US LLC\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624778920\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 6\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"3f3bf6f2-3ffc-5855-a6a6-93645a9d7dbb\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 43,'+
    '          \"name\": \"Jon Nickson Photography\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624368885\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 104025,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2007'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 43,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Traci Nicksory\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Jon Nickson Photography\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624368885\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bay Shore Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 0,'+
    '          \"id\": \"33e5d2dd-c81f-523d-8519-1709b4d04a1c\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 42,'+
    '          \"name\": \"Dorcas Baldwin\",'+
    '          \"phones\": ['+
    '            {'+
    '              \"number\": \"5624342306\"'+
    '            }'+
    '          ],'+
    '          \"sales_volume\": 0,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2010'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 42,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Dorcas Baldwin\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Dorcas Baldwin\",'+
    '                \"title\": \"PRINCIPAL\"'+
    '              }'+
    '            ],'+
    '            \"phones\": ['+
    '              {'+
    '                \"number\": \"5624342306\"'+
    '              }'+
    '            ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Bennett Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 1,'+
    '          \"id\": \"7823434d-941e-5309-94aa-b5d336c2731d\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 40,'+
    '          \"name\": \"Pismo Consulting LLC\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 34328,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2017'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 40,'+
    '        \"persons\": ['+
    '          {'+
    '            \"addresses\": [],'+
    '            \"display\": \"Roger Blakely\",'+
    '            \"emails\": [],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"organization\": \"Pismo Consulting LLC\",'+
    '                \"title\": \"PRESIDENT\"'+
    '              }'+
    '            ],'+
    '            \"phones\": [],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Roycroft Ave\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 2,'+
    '          \"id\": \"e161d6e8-50f4-5a2e-b164-f9da496a500b\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 38,'+
    '          \"name\": \"Elite Coffee Service\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 120000,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2008'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 38,'+
    '        \"persons\": []'+
    '      },'+
    '      {'+
    '        \"company\": {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
    '          ],'+
    '          \"emails\": [],'+
    '          \"employees_total\": 7,'+
    '          \"id\": \"bc04ef93-172d-5cea-970b-198f5e6e2ef2\",'+
    '          \"location_type\": \"singleLocation\",'+
    '          \"match_score\": 37,'+
    '          \"name\": \"United Seniors of America (usa)\",'+
    '          \"phones\": [],'+
    '          \"sales_volume\": 94459,'+
    '          \"urls\": [],'+
    '          \"year_founded\": 2019'+
    '        },'+
    '        \"contact_type\": \"company\",'+
    '        \"is_green_match\": false,'+
    '        \"is_signatory\": false,'+
    '        \"match_score\": 37,'+
    '        \"persons\": []'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        String json3 = '{'+
    '  \"mortgages\": ['+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"57381\",'+
    '      \"document_type\": \"Modification of Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 66004000,'+
    '      \"mortgage_id\": \"mid-55d63c18-6ee6-574f-9baf-0edea61ab1c4\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2016-02-22\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"382494\",'+
    '      \"document_type\": \"Mortgage\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"APPLE BK FOR SVGS\",'+
    '      \"mortgage_amount\": 4000000,'+
    '      \"mortgage_id\": \"mid-3aa88a71-89ac-54e1-ad07-20c64c4f62f9\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2010-11-15\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"signatory1\": \"NAME REDACTED\",'+
    '      \"signatory1_title\": \"MEMBER\",'+
    '      \"signatory2\": \"NAME REDACTED\",'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"borrower_full_name\": \"767 THIRD AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_number\": \"430383\",'+
    '      \"document_type\": \"Deed of Trust\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"BANK OF SCOTLAND\",'+
    '      \"mortgage_amount\": 24648023,'+
    '      \"mortgage_id\": \"mid-cb91388b-6f3d-5f59-a833-b48b32ee0fdf\",'+
    '      \"mortgage_interest_rate_type\": \"FIXED\",'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"2003-10-21\",'+
    '      \"refi_flag\": \"Yes\",'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"REFINANCE\"'+
    '    },'+
    '    {'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": null,'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-43403213-569e-5ae4-9441-b02e6a5d4c82\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": null,'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"borrower_full_name\": \"767 3 AVENUE LLC\",'+
    '      \"cash_mortgage_purchase\": null,'+
    '      \"construction_loan\": \"0\",'+
    '      \"crfn_id\": null,'+
    '      \"document_type\": \"Deed\",'+
    '      \"lender_entity_type\": \"business entity\",'+
    '      \"lender_name\": \"CREDIT SUISSE FIRST BOSTON MTG\",'+
    '      \"mortgage_amount\": 3513469,'+
    '      \"mortgage_id\": \"mid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"mortgage_interest_rate_type\": null,'+
    '      \"mortgage_type\": \"CONVENTIONAL\",'+
    '      \"note_holder\": null,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"refi_flag\": null,'+
    '      \"seller_carry_back\": null,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ],'+
    '  \"mortgages_update_time\": \"2019-11-08\"'+
    '}';
        String json4 = '{'+
    '  \"sale_update_time\": \"2019-12-15\",'+
    '  \"sales\": ['+
    '    {'+
    '      \"book_page\": \"26530212\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
        '      \"source_doc\": \"Deed\",'+
        '      \"acris_id\": \"Deed\",'+
        '      \"foreclosed\": \"Deed\",'+
        '      \"document_number\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\":\"202522520\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8074b057-f2ab-5e88-9e85-ca269cde64f4\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET LEASEHOLD LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000197\",'+
    '      \"buyers\": ['+
    '        \"K-767 CO\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"K-767 CO\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-e32257b8-7fb6-56d4-95d1-40c3887304f8\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN MELVYN\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN MELVYN\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"26530207\",'+
    '      \"buyers\": ['+
    '        \"767 THIRD AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_amount\": 0,'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-8aa95716-020b-54c0-8a06-a94058879df9\",'+
    '      \"sellers\": ['+
    '        \"JOHN STREET FEE LLC\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN STREET FEE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 0,'+
    '      \"sf_of_lot_area\": 0,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": null'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002653000207\",'+
    '      \"buyers\": ['+
    '        \"767 3 AVENUE LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 3 AVENUE LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"cash_mortgage_purchase\": true,'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1998-08-05\",'+
    '      \"sale_date\": \"1998-05-06\",'+
    '      \"sales_id\": \"sid-78ad45ae-e9a4-50ac-8dfc-6fb7d6e0560c\",'+
    '      \"sellers\": ['+
    '        \"KAUFMAN JOHN ST FEE L L C ROBE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"KAUFMAN JOHN ST FEE L L C ROBE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC && /EA\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC && /EA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 30901000,'+
    '      \"sale_date\": \"1997-11-14\",'+
    '      \"sales_id\": \"sid-b11b7f31-fc79-58c6-a022-9043a8945c1d\",'+
    '      \"sellers\": [],'+
    '      \"sf_of_building_area\": 122.46556015281939,'+
    '      \"sf_of_lot_area\": 2269.295733274583,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000789\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST LEASEHOLD LLC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST LEASEHOLD LLC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 13287500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-25e7fd98-04f4-5616-bdd7-8c747cf9da68\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E L P XI JULI\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E L P XI JULI\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 52.66046828680585,'+
    '      \"sf_of_lot_area\": 975.802305941103,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002514000785\",'+
    '      \"buyers\": ['+
    '        \"JOHN ST FEES INC\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"JOHN ST FEES INC\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-11-14\",'+
    '      \"sale_amount\": 17613500,'+
    '      \"sale_date\": \"1997-10-31\",'+
    '      \"sales_id\": \"sid-acbb64b9-bc67-5318-929f-e329c0b30dce\",'+
    '      \"sellers\": ['+
    '        \"WALNER CARLYLE R E LP XI JULIE\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"WALNER CARLYLE R E LP XI JULIE\",'+
    '          \"type\": \"person\"'+
    '        }'+
    '      ],'+
    '      \"sf_of_building_area\": 69.80509186601354,'+
    '      \"sf_of_lot_area\": 1293.4934273334802,'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    },'+
    '    {'+
    '      \"book_page\": \"002506001821\",'+
    '      \"buyers\": ['+
    '        \"CARLYL R E LTD PARTNERSHIP\"'+
    '      ],'+
    '      \"buyers_formatted\": ['+
    '        {'+
    '          \"name\": \"CARLYL R E LTD PARTNERSHIP\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"document_type\": \"Deed\",'+
    '      \"multi_properties_sale_flag\": false,'+
    '      \"recording_date\": \"1997-10-16\",'+
    '      \"sale_date\": \"1997-07-31\",'+
    '      \"sales_id\": \"sid-ac838f69-f4cc-53fc-856f-6647723968d4\",'+
    '      \"sellers\": ['+
    '        \"767 THIRD AVE ASSOCS ROBERT KA\"'+
    '      ],'+
    '      \"sellers_formatted\": ['+
    '        {'+
    '          \"name\": \"767 THIRD AVE ASSOCS ROBERT KA\",'+
    '          \"type\": \"business entity\"'+
    '        }'+
    '      ],'+
    '      \"source_doc\": null,'+
    '      \"transaction_type\": \"Arms Length\"'+
    '    }'+
    '  ]'+
    '}';
        String json5 = '{'+
    '  \"tax_update_time\": \"2019-11-08\",'+
    '  \"taxes\": ['+
    '    {'+
    '      \"amount\": 4863097.2,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": \"test\",'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2019'+
    '    },'+
    '    {'+
    '      \"amount\": 4873754.16,'+
    '      \"assessed_improvement_value\": 37688400,'+
    '      \"improvement_market_value\": 83752000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 48488400,'+
    '      \"total_market_value\": 107752000,'+
    '      \"year\": 2018'+
    '    },'+
    '    {'+
    '      \"amount\": 4923489.6,'+
    '      \"assessed_improvement_value\": 39005100,'+
    '      \"improvement_market_value\": 86678000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49805100,'+
    '      \"total_market_value\": 110678000,'+
    '      \"year\": 2017'+
    '    },'+
    '    {'+
    '      \"amount\": 4762596.22,'+
    '      \"assessed_improvement_value\": 38390850,'+
    '      \"improvement_market_value\": 85313000,'+
    '      \"land_market_value\": 24000000,'+
    '      \"tax_change_percentage\": null,'+
    '      \"total_assessed_value\": 49190850,'+
    '      \"total_market_value\": 109313000,'+
    '      \"year\": 2016'+
    '    }'+
    '  ]'+
    '}';
        
        ReonomyPropertyDetialsController.resJson = json;
        PropertyDetailJSON2Apex obj = PropertyDetailJSON2Apex.parse(json);
        
        MortgagesJSON2Apex obj2 = MortgagesJSON2Apex.parse (json3);
        SalesJSON2Apex obj3 = SalesJSON2Apex.parse(json4);
        TaxesJSON2Apex obj4 = TaxesJSON2Apex.parse(json5);
        System.assert(obj != null);
        System.assert(obj2 != null);
        System.assert(obj3 != null);
        System.assert(obj4 != null);
        
        
        ReonomyPropertyDetialsController.propertyDetail = obj;
        ReonomyPropertyDetialsController.mortgagesDetail = obj2;
        ReonomyPropertyDetialsController.salesDetail = obj3;
        ReonomyPropertyDetialsController.taxesDetail = obj4;
        ReonomyPropertyDetialsController.resJson = json;
        ReonomyPropertyDetialsController.apiResponse ='OK';
        
        String res = ReonomyPropertyDetialsController.getPropertyID(property.id);
        try{
            // individual
             system.debug('individual ???');
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        }catch(Exception e){}

        ReonomyPropertyDetialsController.getMortgages(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getSales(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getTaxes(property.Renomy_Property_id__c, property.id);
        ReonomyPropertyDetialsController.getReonomyLWCPropertyID(property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);
        
        
        //Assert the name field and saved expense
      //  System.assertEquals('Data Updated',res );
        Test.stopTest();
    }
    static testMethod void test22(){
        //Create new expense and insert it into the database 
        insert new Reonomy_Settings__c(Username__c = 'mkmarcusmillichap', Password__c = '707tloaysgmry8y4', Endpoint__c = 'mkmarcusmillichap');
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'RICHARDW BRYSON';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c ='longbeach@gmail.com';    
        insert acc;
        con.LastName = 'test2';
        
        property.Name = '6540 Motz St - Paramount (4 Unit , 11471 SF, 2007)';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"display\": \"RICHARD W BRYSON\",'+   
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+   
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);

        Test.stopTest();
    }
    /*static testMethod void test23(){
        //Create new expense and insert it into the database 
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'RICHARD W BRYSON';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c ='longbeach@gmail.com';    
        insert acc;
        con.LastName = 'test2';
        
        property.Name = 'test';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"first_name\": \"RICHARD W BRYSON\",'+   
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+   
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);

        Test.stopTest();
    }
    static testMethod void test24(){
        //Create new expense and insert it into the database 
        Test.startTest();       
        String phone123 = '';
        Integer phoneCounter = 0,higgestmatchscore = 0,counter1 = 0, phonecount = 0,phonecount1 = 0,externalidcontact=0, ii=0,iii=0;
        Property_Owner__c PO =new Property_Owner__c();
        Property__c property = new Property__c();
        Account acc = new Account();
        Contact con = new Contact();
        Mortgage__c mor = new Mortgage__c();
        Sale__c sale = new Sale__c();
        Taxe__c tax = new Taxe__c();
        acc.Name = 'RICHARD W BRYSON';
        acc.Reonomy_Owner_ID__c ='test1';
        acc.ID_individual__c = 'test1';
        acc.Email__c ='longbeach@gmail.com';    
        insert acc;
        con.LastName = 'test2';
        
        property.Name = 'test';
        property.Renomy_Property_id__c ='77e8016d-c8de-5d68-9a1';
        property.Title_Owner__c =acc.Id;
        
        insert property;
        insert con;
        PO.Name = 'test';
        PO.Owners__c = acc.id;
        PO.Property__c =property.Id;
        insert PO;
        String json6 = '['+
    '  {'+
    '    \"contacts\": ['+
    '      {'+
    '        \"contact_type\": \"individual\",'+
    '        \"is_green_match\": true,'+
    '        \"is_signatory\": true,'+
    '        \"match_score\": 101,'+
    '        \"persons\": ['+
    '          {'+
    '          \"addresses\": ['+
    '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            },'+     
        '            {'+
    '              \"city\": \"Long Beach\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+    
    '          ],'+
    '          \"first_name\": \"RICHARDBRYSON\",'+   
    '          \"emails\": ['+
    '            {'+
    '              \"address\": \"longbeach@gmail.com\",'+
    '              \"line1\": \"147 Granada Ave APT 5\",'+
    '              \"postal_code\": \"90803\",'+
    '              \"state_code\": \"CA\"'+
    '            }'+
        '      ],'+
    '            \"jobs\": ['+
    '              {'+
    '                \"title\": \"TRUSTEE\"'+
    '              }'+
    '            ],'+
    '          \"phones\": ['+   
    '          ],'+
    '            \"urls\": []'+
    '          }'+
    '        ]'+
    '      }'+
    '    ],'+
    '    \"property_id\": \"ac2f9f82-92bb-5149-90a6-11b6f709fb26\"'+
    '  }'+
    ']';
        List<OwnerJSON2Apex> obj5 = OwnerJSON2Apex.parse(json6);
        
        ReonomyPropertyDetialsController.ownerDetail = obj5;
        ReonomyPropertyDetialsController.getOwner(property.Renomy_Property_id__c,property.id);
        ReonomyPropertyDetialsController.GetPropertiesByOwnerID(acc.Id);

        Test.stopTest();
    }*/

}