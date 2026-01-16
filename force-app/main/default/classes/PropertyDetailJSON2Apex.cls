public class PropertyDetailJSON2Apex {

    public class Ownership {
        public String has_grey_addresses;
        public String has_grey_emails;
        public String grey_matches_count;
        public String has_green_phones;
        public String has_green_emails;
        public String has_grey_phones;
        public String has_green_addresses;
        public String green_matches_count;
        public String id;
    }

    public class Zoning_district_2_far_mapping {
        public String high_max_allowable_far;
        public String far_category_id;
        public String low_max_allowable_far;
        public String subdistrict_code;
        public String is_commerical_overlay;
        public String id;
    }

    public String zip5;
    public String lot_size_frontage_feet;
    public String zoning_district_2;
    public String commercial_overlay_2;
    //public Ownership ownership;
    public String mcd_name;
    public String direction_right;
    public String street;
    public String commercial_overlay_1;
    public String building_update_time;
    public String assemblage_id;
    public String msa_name;
    public String frontage;
    public String owner_update_time;
    public String total_units;
    public String sum_building_sqft;
    public String year_built;
    public String active;
    public String residential_usable_area;
    public String direction_left;
    public String historic_district;
    public String zip4;
    public String mode;
    public Long census_tract;
    public String neighborhood_name;
    public String residential_units;
    public String fips;
    public String legal_description;
    public String floors;
    public String garage_usable_area;
    public List<Zoning_district_2_far_mapping> zoning_district_2_far_mapping;
    public String lot_size_sqft;
    public String zoning_district_1;
    public String commercial_usable_area;
    public String retail_usable_area;
    public List<Zoning_district_2_far_mapping> zoning_district_1_far_mapping;
    public String asset_category;
    //public String subway_entrances_and_distances;
    public Location location;
    public String city;
    public String state;
    public String std_land_use_code;
    public String apn;
    public String sanborn_map_number;
    public String lot_size_depth_feet;
    public String mtg_update_time;
    public String std_land_use_code_description;
    public String landmark;
    public String existing_far;
    public String municipality;
    public String depth;
    public String max_floor_plate;
    public String existing_square_footage;
    public String id;
    public String split_boundary;
    
    public String existing_floor_area_ratio;
    public String fips_county;
    public String tax_update_time;
    public String commercial_units;
    public String zoning;
    public String year_renovated;
    public String building_class;
    public String other_usable_area;
    public List<String> parcel_shape_ids;
    public String sale_update_time;
    public String house_nbr;
    public String master_update_time;
    public String zoning_map_number;
    public String factory_usable_area;
    public String sum_buildings_nbr;
    public String storage_usable_area;
    public String opp_zone;
    public String lot_size_acres;
    public String shape_update_time;
    public String sf_of_building_area;
    public String deprecation_date;
    public String special_purpose_district;
    public String building_area;
    public String office_usable_area;
    public String likely_to_sell;

    public class Location {
        public String lon;
        public String lat;
    }

    
    public static PropertyDetailJSON2Apex parse(String json) {
        return (PropertyDetailJSON2Apex) System.JSON.deserialize(json, PropertyDetailJSON2Apex.class);
    }
}