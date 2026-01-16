public class mondayWebhookJSON2ApexDate {
   
    public class Value
    {
        public string dateM { get; set; }
        public object icon { get; set; }
        public string timeM { get; set; }
    }

    public class PreviousValue
    {
        public string dateM { get; set; }
        public object icon { get; set; }
        public string timeM { get; set; }
    }


    public class Event
    {
        public Integer userId { get; set; }
        public Object originalTriggerUuid { get; set; }
        public Integer boardId { get; set; }
        public string groupId { get; set; }
        public Integer pulseId { get; set; }
        public string pulseName { get; set; }
        public string columnId { get; set; }
        public string columnType { get; set; }
        public string columnTitle { get; set; }
        public Value value { get; set; }
        public PreviousValue previousValue { get; set; }
        public double changedAt { get; set; }
        public Boolean isTopGroup { get; set; }
        public string app { get; set; }
        public string type { get; set; }
        public DateTime triggerTime { get; set; }
        public Integer subscriptionId { get; set; }
        public string triggerUuid { get; set; }
    }


    public Event event { get; set; }

	
	public static mondayWebhookJSON2ApexDate  parse(String json) {
		return (mondayWebhookJSON2ApexDate ) System.JSON.deserialize(json, mondayWebhookJSON2ApexDate.class);
	}
}