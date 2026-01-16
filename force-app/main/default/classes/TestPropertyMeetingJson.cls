@IsTest
public class TestPropertyMeetingJson {
	
	// This test method should give 100% coverage
	static testMethod void testParse() {
		String json = '{\"Id\":\"a021k00000D8qHAAAZ\",\"Name\":\"13418 Osborne St - Arleta (2 Unit, 2864 SF, 1950)\",\"Title_Number_of_Units__c\":2,'+
		'\"unitList\":[{\"numberUnity\":1,\"type\":\"2BR / 2BA\",\"othertype\":\"\",\"currentRent\":\"800\",\"squareFootage\":\"\",\"status\":\"\",\"condition\":\"\",\"moveInDate\":\"\",\"marketRent\":\"789\",\"isShowFields\":false}],'+
		'\"rentList\":[{\"numberRent\":1,\"type\":\"2BR / 2BA\",\"othertype\":\"\",\"Rent\":\"23.00\",\"source\":\"Other\",\"othersource\":\"test\",\"address\":\"7911 Warner Ave Huntington Beach United States CA 92647\",\"street\":\"7911 Warner Ave\",\"city\":\"Huntington Beach\",\"state\":\"CA\",\"country\":\"United States\",\"zip\":\"92647\"},{\"numberRent\":2,\"type\":\"Bachelor\",\"othertype\":\"\",\"Rent\":\"23.00\",\"source\":\"PadMapper\",\"othersource\":\"\",\"address\":\"52 N Main St Johnstown United States OH 43210\",\"street\":\"52 N Main St\",\"city\":\"Johnstown\",\"state\":\"OH\",\"country\":\"United States\",\"zip\":\"43210\"},{\"numberRent\":3,\"type\":\"3BR / 1BA\",\"othertype\":\"\",\"Rent\":\"23.00\",\"source\":\"PadMapper\",\"othersource\":\"\",\"address\":\"Block a-2 johar town lahore Pakistan lahore 92305\",\"street\":\"Block a-2 johar town\",\"city\":\"lahore\",\"state\":\"lahore\",\"country\":\"Pakistan\",\"zip\":\"92305\"}],'+
		'\"OtherIncome\":[{\"amount\":\"12\",\"category\":\"Garage Income\"}],\"TimePeriodforAll\":\"Per Month\",\"IncomeExpensesNotes\":\"<p>test</p>\",\"Utilities\":\"tesr\",\"Insurance\":\"test\",\"Landscaping\":\"test\",\"PestControl\":\"test\",\"RM\":\"test\",\"OnSiteMgmt\":\"test\",\"OffSiteMgmt\":\"test\",'+
		'\"OtherExpense\":[{\"amount\":\"12\",\"category\":\"General & Admin\"}],\"LoanBalance\":\"1\",\"Yearlypayment\":\"1\",\"CurrentTaxes\":\"1\"}';
		propertyMeetingJson r = PropertyMeetingJson.parse(json);
		System.assert(r != null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		PropertyMeetingJson objJSON2Apex = new PropertyMeetingJson(System.JSON.createParser(json));
		System.assert(objJSON2Apex != null);
		System.assert(objJSON2Apex.Id == null);
		System.assert(objJSON2Apex.Name == null);
		//System.assert(objJSON2Apex.Title_Number_of_Units__c == null);
		System.assert(objJSON2Apex.unitList == null);
		System.assert(objJSON2Apex.rentList == null);
		System.assert(objJSON2Apex.OtherIncome == null);
		System.assert(objJSON2Apex.TimePeriodforAll == null);
		System.assert(objJSON2Apex.IncomeExpensesNotes == null);
		System.assert(objJSON2Apex.Utilities == null);
		System.assert(objJSON2Apex.Insurance == null);
		System.assert(objJSON2Apex.Landscaping == null);
		System.assert(objJSON2Apex.PestControl == null);
		System.assert(objJSON2Apex.RM == null);
		System.assert(objJSON2Apex.OnSiteMgmt == null);
		System.assert(objJSON2Apex.OffSiteMgmt == null);
		System.assert(objJSON2Apex.OtherExpense == null);
		System.assert(objJSON2Apex.LoanBalance == null);
		System.assert(objJSON2Apex.Yearlypayment == null);
		System.assert(objJSON2Apex.CurrentTaxes == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		PropertyMeetingJson.RentList objRentList = new PropertyMeetingJson.RentList(System.JSON.createParser(json));
		System.assert(objRentList != null);
		System.assert(objRentList.numberRent == null);
		//System.assert(objRentList.type_Z == null);
		System.assert(objRentList.othertype == null);
		System.assert(objRentList.Rent == null);
		System.assert(objRentList.source == null);
		System.assert(objRentList.othersource == null);
		System.assert(objRentList.address == null);
		System.assert(objRentList.street == null);
		System.assert(objRentList.city == null);
		System.assert(objRentList.state == null);
		System.assert(objRentList.country == null);
		System.assert(objRentList.zip == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		PropertyMeetingJson.UnitList objUnitList = new PropertyMeetingJson.UnitList(System.JSON.createParser(json));
		System.assert(objUnitList != null);
		System.assert(objUnitList.numberUnity == null);
		//System.assert(objUnitList.type_Z == null)
		System.assert(objUnitList.othertype == null);
		System.assert(objUnitList.currentRent == null);
		System.assert(objUnitList.squareFootage == null);
		System.assert(objUnitList.status == null);
		System.assert(objUnitList.condition == null);
		System.assert(objUnitList.moveInDate == null);
		System.assert(objUnitList.marketRent == null);
		System.assert(objUnitList.isShowFields == null);

		json = '{\"TestAMissingObject\": { \"TestAMissingArray\": [ { \"TestAMissingProperty\": \"Some Value\" } ] } }';
		PropertyMeetingJson.OtherIncome objOtherIncome = new PropertyMeetingJson.OtherIncome(System.JSON.createParser(json));
		System.assert(objOtherIncome != null);
		System.assert(objOtherIncome.amount == null);
		System.assert(objOtherIncome.category == null);
	}
}