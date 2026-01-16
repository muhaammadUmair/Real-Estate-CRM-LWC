({
    doinit : function(component, event, helper) {
        
        console.log("In Notify Doinit");
        var recid = component.get("v.recordId");
        console.log("recId:: "+recid);
        if(recid){
            var action = component.get("c.getContactOwners");
            action.setParams({
                recId : recid
            });
            
            action.setCallback(this, function(response){
                console.log("In call back doinit notify");
                var state = response.getState();
                console.log(state);
                if(state === "SUCCESS"){
                    var result = response.getReturnValue();
                    console.log("Result");
                    console.log(JSON.stringify(result));
                    component.set("v.ownerId", result);
                    
                    console.log("owner result");
                    console.log(result);
                    var childComp = component.find("Record");
                    console.log("childComp");
                    console.log(childComp);
                    childComp.prePopulateMethod(result);
                    
                }
               
            });
            $A.enqueueAction(action);
        }
        var action = component.get("c.getUserInfo");
            
            action.setCallback(this, function(response){
                var state = response.getState();
                console.log(state);
                if(state === "SUCCESS"){
                    var result = response.getReturnValue();
                    var myArr = result.split(" ");
                    var body = 'Hi'+ ' ' + component.get('v.selectedVendor')[0].Name +',' + '<br/>';
                    body += '<br/>' + 'It was of great pleasure speaking with you this afternoon in reference to the {PropertyName}, {StateCode}. <br/>';
                    body += '<br/>' + 'Our team specializes in the professional acquisition and disposition of net lease properties throughout the country. We typically provide expert guidance to developers, institutions, and private investors in the disposition of their assets. Our location in Los Angeles gives us the advantage of exposure to private investors with built-up equity and who are looking to perform an exchange.';
                    body += '<br/><br/>' + 'Feel free to explore our inventory on our website. Click on the link below. See attached for our capabilities deck. https://www.thebogiegroup.com/services.' + '<br/>';
                    body += '<br/>' + 'Thank you, I look forward to following up with you in a couple of months. See below for my contact information.';

                    body += '<br/>';
                    body += '<br/>';
                    body += '<br/>'+ 'Best,';
                    body += '<br/>'+ '{AgentName}';
                    body += '<br/>'+ '{AgentTitle}, {CompanyName}';
                    
                    //body +=  myArr[0] + ' ' + myArr[1] + ' ' + '|' + ' ' + component.get('v.selectedVendor')[0].Name  + '<br/>';
                    //body += myArr[2];
                    component.set('v.body',body);
                }
               
            });
            $A.enqueueAction(action);
       
    },
    
    finalValueAction : function(component, event, helper) {
        console.log("Handling Final value event");
        var values = event.getParams();
        console.log(JSON.stringify(values));
        
        //debugger;
        
        if(values.uniqueName === "cCUser"){
            console.log(values.finalValue.length);
            var cUser = [];
            for(var i = 0; i < values.finalValue.length; i++){
                
                cUser.push(values.finalValue[i].Id);
            }
            
            component.set("v.cCUser", cUser);   
            console.log("cUser");
            console.log(JSON.stringify(cUser));
        }
        
        if(values.uniqueName === "cCContact"){
            
            var cContact = [];
            for(var i = 0; i < values.finalValue.length; i++){
                
                cContact.push(values.finalValue[i].Id);
            }
            
            component.set("v.cCContact", cContact);  
            console.log("cContact");
            console.log(JSON.stringify(cContact));
        }
        
        if(values.uniqueName === "toUser"){
            
            var tUser = [];
            for(var i = 0; i < values.finalValue.length; i++){
                
                tUser.push(values.finalValue[i].Id);
            }
            
            component.set("v.toUser", tUser);
            console.log("tUser");
            console.log(JSON.stringify(tUser));
        }
        
        if(values.uniqueName === "toAccount"){
            
            var tContact = [];
            for(var i = 0; i < values.finalValue.length; i++){
                
                tContact.push(values.finalValue[i].Id);
            }
            
            component.set("v.toAccount", tContact);
            console.log("tContact");
            console.log(JSON.stringify(tContact));
        }
        
    },
    
    sendMail : function(component, event, helper) {
        //debugger;
        var cU = component.get("v.cCUser");
        console.log(JSON.stringify(cU));
        var cC = component.get("v.cCContact");
        console.log(JSON.stringify(cC));
        var tU = component.get("v.toUser");
        console.log(JSON.stringify(tU));
        var tC = component.get("v.toAccount");
        console.log(JSON.stringify(tC));
        
        console.log("In send mail action");
        let c = [];
        if(cU.length > 0){
            for(var i = 0; i < cU.length; i++){
                c.push(cU[i]);
            }
        }
        if(cC.length > 0){
            for(var i = 0; i < cC.length; i++){
                c.push(cC[i]);
            }
        }
        
        let t = [];
        if(tU.length > 0){
            for(var i = 0; i < tU.length; i++){
                t.push(tU[i]);
            }
        }
        if(tC.length > 0){
            for(var i = 0; i < tC.length; i++){
                t.push(tC[i]);
            }
        }
        console.log(JSON.stringify(c));
        console.log(JSON.stringify(t));
        var emailSubject = component.get("v.subject");
        console.log(emailSubject);
        var emailBody = component.get("v.body");
        console.log(emailBody);
        var fileIds = component.get("v.selected");
        var file = [];
        for(var i = 0; i < fileIds.length; i++){
            file.push(fileIds[i].Id);
        }
        console.log("file");
        console.log(file);
        if(t.length == 0 || t.length == null){
            var toastEvent = $A.get("e.force:showToast");
            toastEvent.setParams({
                "title" : "Error!",
                "message" : 'Recipient is required',
                "type" : "error"
            });
            toastEvent.fire();
        }
        else if(emailSubject == '' || emailSubject == null){
            var toastEvent = $A.get("e.force:showToast");
            toastEvent.setParams({
                "title" : "Error!",
                "message" : 'Subject is required',
                "type" : "error"
            });
            toastEvent.fire();
        }
        else if(emailBody == '' || emailBody == null){
            var toastEvent = $A.get("e.force:showToast");
            toastEvent.setParams({
                "title" : "Error!",
                "message" : 'Message is required',
                "type" : "error"
            });
            toastEvent.fire();
        }
        else{
            var action = component.get("c.sendEmailApex");
            action.setParams({
                "toAddress" : t,
                "ccAddress" : c,
                "subject" : emailSubject,
                "body" : emailBody,
                "files" : file,
                "recordId" : component.get("v.recordId")
            });
            
            action.setCallback(this, function(response){
                console.log("In call back of notify component on send button");
                var state = response.getState();
                console.log(state);
                if(state === "SUCCESS"){
                    var result=response.getReturnValue();
                    console.log("In success",result);
                    if(result == 'Email has been sent successfully!!'){
                        var toast = $A.get("e.force:showToast");
                        toast.setParams({
                            "title" : "Success!",
                            "message" : "Email has been sent successfully sent",
                            "type" : "success"
                        });
                        toast.fire();
                         
                    }
                    else{
                        var toastEvent = $A.get("e.force:showToast");
                        toastEvent.setParams({
                            "title" : "Error!",
                            "message" : errors[0].message,
                            "type" : "error"
                        });
                        toastEvent.fire();     
                    }
                    component.set("v.emailSend", true);
                    /*
                    var message = component.find("notifLib").showNotice({
                        variant : "success",
                        header : "Email sent successfully",
                        message : "Email was sent successfully"
                        
                    });
                     $A.get("e.force:closeQuickAction").fire();
                    */
                }else if(state === "ERROR"){
                    console.log("In error");
                    var errors = response.getError();
                    console.log(errors);
                    
                    var toastEvent = $A.get("e.force:showToast");
                    toastEvent.setParams({
                        "title" : "Error!",
                        "message" : errors[0].message,
                        "type" : "error"
                    });
                    toastEvent.fire();
                    component.set("v.emailSend", true);/*
                    var message = component.find("notifLib").showNotice({
                        variant : "error",
                        header : "Error sending the message",
                        message : errors[0].message
                        
                    });*/
                    
                }
            });
            $A.enqueueAction(action);
        }
        
    },
    
    toOpenAttachments : function(component, event, helper) {
        console.log("Opened small modal to select attachments");
        component.set("v.open", true);
    },
    
    selectedAction : function(component, event, helper) {
        console.log("Opened selectedAction");
        
        var select = event.getParam("selectedIds");
        component.set("v.selected", select);
        
    },
    
    handleRemoveOnly : function(component, event, helper) {
        console.log("in remove");
        var sel = event.getSource().get("v.name");
        console.log(JSON.stringify(sel));
        var lis = component.get("v.selected");
        console.log(JSON.stringify(lis));
        for(var i = 0; i < lis.length; i++){
            console.log(JSON.stringify(lis[i]));
            console.log(lis[i].Id);
            console.log(sel.Id);
            console.log(lis[i].Id == sel.Id);
            if(lis[i].Id == sel.Id){
                
                lis.splice(i,1);
            }
        }
        
        component.set("v.selected", lis);
        console.log(JSON.stringify(lis));
    },

})