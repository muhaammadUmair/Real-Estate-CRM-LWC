public class PropertyIDJSON2Apex {

    public Params params;
    public String property_id;
    public Object shape_id;
    public String status;
    public Object status_code;

    public class Address {
        public String city;
        public String line1;
        public String state;
    }

    public class Params {
        public Address address;
    }

    
    public static PropertyIDJSON2Apex parse(String json) {
        return (PropertyIDJSON2Apex) System.JSON.deserialize(json, PropertyIDJSON2Apex.class);
    }
}