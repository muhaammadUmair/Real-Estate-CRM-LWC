public class mondayWebhookJSONApexFiles{
	public cls_event event;
	public class cls_event {
		public Integer userId;	//17770101
		public cls_originalTriggerUuid originalTriggerUuid;
		public Integer boardId;	//1947956543
		public String groupId;	//emailed_pulses
		public Integer pulseId;	//1831942287
		public String pulseName;	//a021k00000D8qGJAAZ 123
		public String columnId;	//proposal_worksheet
		public String columnType;	//file
		public String columnTitle;	//Rent Roll
		public cls_value value;
		public cls_previousValue previousValue;
		public Double changedAt;	//1636451319.0108562
		public boolean isTopGroup;
		public String app;	//monday
		public String type;	//update_column_value
		public String triggerTime;	//2021-11-09T09:48:39.860Z
		public Integer subscriptionId;	//75446728
		public String triggerUuid;	//e702a4b54eb2127b982e153e67b23f6b
	}
	public class cls_originalTriggerUuid {
	}
	public class cls_value {
		public cls_files[] files;
		public cls_column_settings column_settings;
	}
	public class cls_previousValue {
		public cls_files[] files;
		public cls_column_settings column_settings;
	}
	public class cls_files {
		public String fileType;	//ASSET
		public Integer assetId;	//328247166
		public String name;	//processed.jpeg
		public String isImage;	//true
		public String createdAt;	//1636448808508
		public String createdBy;	//17770101
	}
	
	public class cls_column_settings {
	}
	public static mondayWebhookJSONApexFiles parse(String json){
		return (mondayWebhookJSONApexFiles) System.JSON.deserialize(json, mondayWebhookJSONApexFiles.class);
	}

	public cls_data data;
	public Integer account_id;	//1151123
	public class cls_data {
		public cls_assets[] assets;
	}
	public class cls_assets {
		public String public_url;	//https://files-monday-com.s3.amazonaws.com/1151123/resources/328247166/processed.jpeg?response-content-disposition=attachment&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA4MPVJMFXPCFHVJDO%2F20211111%2Fus-east-1%2Fs3%2Faws4_request&X-Amz-Date=20211111T090142Z&X-Amz-Expires=3600&X-Amz-SignedHeaders=host&X-Amz-Signature=0035bb4f16157a113e1879ac925353b4e341673bd79f2b4485e9b99a9f42214b
		public String name;	//processed.jpeg
	}
}