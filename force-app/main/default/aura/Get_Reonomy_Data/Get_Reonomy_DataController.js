({
    
    doInit : function(component, event, helper)
    {
        component.set("v.Uploaded", false);
        component.set("v.HideSpinner", true);
        component.set("v.Uploading", true);
        var action = component.get("c.getPropertyID");
        action.setParams
        ({
             pid:component.get("v.recordId") //cmp.get("v.a"),
             //param2: cmp.get("v.something2")
        });
        action.setCallback(this, function(response)
        {
           console.log(response.state);
           debugger;
           setTimeout(
           $A.getCallback(function() {
           if (response.getState() === "SUCCESS"){
           var serverResponse = response.getReturnValue();
               
           component.set("v.setMeOnInit",serverResponse) //response.getReturnValue());
           $A.get('e.force:refreshView').fire();
        
           console.log(serverResponse);
        }  
               if(serverResponse == 'MISSING GBD DATA'){
                   component.set("v.HideSpinner", false);
                   component.set("v.Uploading", false);
                   component.set("v.Uploaded", false);
                   component.set("v.Missing", true);
               }else{
           			component.set("v.HideSpinner", false);
                   component.set("v.Uploading", false);
                   component.set("v.Uploaded", true);        
               }
           
        }), 3000);
         window.setTimeout(
        $A.getCallback(function () {
            $A.get("e.force:closeQuickAction").fire();
        }), 5000);    
            /*if (response.getState() === "SUCCESS"){
             
               var serverResponse = response.getReturnValue();
               component.set("v.setMeOnInit",serverResponse) //response.getReturnValue());
               $A.get('e.force:refreshView').fire();
        
               console.log(serverResponse);
           }  */  
 
           // component.set("v.HideSpinner", false);
        });
        $A.enqueueAction(action);
	}
})