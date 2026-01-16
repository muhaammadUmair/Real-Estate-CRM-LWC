({
    init : function(component, event, helper) {
        var action = component.get("c.GetPropertiesByOwnerID");
        action.setParams({
             oid:component.get("v.recordId") 
            
        });
        /*action.setCallback(this, function(results) {
            debugger;
            component.set("v.ownerProperties",results);
            component.set("v.setMeOnInit",results);
	    });*/
        action.setCallback(this, function(response) {
           console.log(response.state);
            debugger;
            if (response.getState() === "SUCCESS"){
                component.set("v.ownerProperties",response.getReturnValue());
                component.set("v.setMeOnInit",response.getReturnValue());
               var serverResponse = response.getReturnValue();
                console.log(serverResponse);
             }    
        });
        $A.enqueueAction(action);
		component.set('v.propertyColumns', [
            { label: 'Name', fieldName: 'pName' },
            {
                label: 'Get BIG Data',
                type:  'button',
                typeAttributes: 
                {
                    //iconName: 'utility:note',
                    label: 'Get BIG Data', 
                    name: 'getReonomy', 
                    title: 'editTitle', 
                    disabled: false, 
                    value: 'test'
                },
                fixedWidth: 150
            }
            
        ]);
     },
      handlePropertyRowAction : function (component, event, helper) {
	    var pAction = event.getParam('action');
        var row = event.getParam('row');
        console.log(action2);
          switch (pAction.name) {
            case 'getReonomy':
                  var action2 = component.get("c.getReonomyLWCPropertyID");
                  action2.setParams({pid:row.ID});
                  action2.setCallback(this, function(response) {
                      //alert(response.getState());     
                      console.log(response.getState);
                            debugger;
                            if (response.getState() === "SUCCESS"){
                                var toastEvent = $A.get("e.force:showToast");
                                toastEvent.setParams({
                                    "title": "Success!",
                                    "message": "The BIG Data has been updated successfully."
                                });
                                toastEvent.fire();
                             }    
                        });
                 $A.enqueueAction(action2);  
                /*var action1 = component.get("c.getPropertyID");
                action1.setParams({
                     a:row.ID
                    
                });
        		action1.setCallback(this, function(response) {
                   console.log(response.state);
                    debugger;
                    if (response.getState() === "SUCCESS"){
                        
                     }    
                });*/
                        
                
            break;
        }
    }
})