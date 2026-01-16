@IsTest
public class TestPropertyDetailJSON2Apex{
    
    static testMethod void testParse() {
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
        PropertyDetailJSON2Apex obj = PropertyDetailJSON2Apex.parse(json);
        System.assert(obj != null);
    }
}