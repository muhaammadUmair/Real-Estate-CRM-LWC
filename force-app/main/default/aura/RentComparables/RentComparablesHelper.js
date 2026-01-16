({
    deleteDocument: function(component, event) {
        //var ind = parseInt(event.target.dataset.ind);
        var ind = component.get('v.xindexx');
        var indx = parseInt(event.target.dataset.indx);
        var rec = component.get('v.propertyRecord');
        var documentId = rec.rentList[ind].documentId;
        var splitIds=[];
        var files = component.get('v.fileList');
        var fileId;
        if(documentId.includes(',')){
            splitIds = documentId.split(',');
            fileId = splitIds[indx]
            files.splice(indx, 1);
            component.set('v.fileList',files);
            for(var i = 0 ; i< files.length(); i++){
                if(files.length() == 1){
                    rec.rentList[ind].documentId = files[i];
                }
                else{
                    rec.rentList[ind].documentId = rec.rentList[ind].documentId+','+files[i];
                }
            }
        }
        else{
            fileId = documentId;
            rec.rentList[ind].documentId = '';
            files = [];
            component.set('v.fileList',files);
        }
        component.set("v.attachFile", true);
        rec.rentList = [...rec.rentList];
        component.set('v.propertyRecord',rec);
        var action = component.get("c.deleteDocument");
        action.setParams({ cdID: fileId });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {} else if (state === "INCOMPLETE") {
                // do something
            } else if (state === "ERROR") {
                var errors = response.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message: " +
                            errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
        });
        $A.enqueueAction(action);
    }

})