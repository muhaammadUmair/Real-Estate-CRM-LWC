public class ReonomyPropertyIdJSON2Apex {
	public Params params;
	public String property_id;
	public String shape_id;
	public String status;
	public String status_code;

	public class Address {
		public String city;
		public String line1;
		public String postal_code;
		public String state;
	}

	public class Params {
		public Address address;
	}

	
	public static ReonomyPropertyIdJSON2Apex parse(String json) {
		return (ReonomyPropertyIdJSON2Apex) System.JSON.deserialize(json,ReonomyPropertyIdJSON2Apex.class);
	}
}