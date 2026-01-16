public class TaxesJSON2Apex {
	public String tax_update_time;
	public List<Taxes> taxes;

	public class Taxes {
		public String amount;
		public String assessed_improvement_value;
		public String improvement_market_value;
		public String land_market_value;
		public String tax_change_percentage;
		public String total_assessed_value;
		public String total_market_value;
		public String year;
	}

	
	public static TaxesJSON2Apex parse(String json) {
		return (TaxesJSON2Apex) System.JSON.deserialize(json, TaxesJSON2Apex.class);
	}
}