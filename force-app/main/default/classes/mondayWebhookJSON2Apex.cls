public class mondayWebhookJSON2Apex {

	public Event event;

	public class Label {
		public Integer index;
		public String text;
		public Style style;
	}

	public class Value {
		public Label label;
        public String value;
		public Object post_id;

	}

	public class Style {
		public String color;
		public String border;
		public String var_name;
	}

	public class Event {
		public Integer userId;
		public Object originalTriggerUuid;
		public Integer boardId;
		public String groupId;
		public Integer pulseId;
		public String pulseName;
		public String columnId;
		public String columnType;
		public String columnTitle;
		public Value value;
		public Value previousValue;
		public Double changedAt;
		public Boolean isTopGroup;
		public String app;
		public String type;
		public String triggerTime;
		public Integer subscriptionId;
		public String triggerUuid;
	}

	
	public static mondayWebhookJSON2Apex  parse(String json) {
		return (mondayWebhookJSON2Apex ) System.JSON.deserialize(json, mondayWebhookJSON2Apex.class);
	}

}