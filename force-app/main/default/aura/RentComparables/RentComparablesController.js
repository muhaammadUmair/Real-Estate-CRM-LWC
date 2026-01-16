({
    init: function(component, event, helper) {

    },
    handleUploadFinished: function(component, event) {
        //var ind = event.getSource().get('v.id');
        var ind = component.get('v.xindexx')
        var rec = component.get('v.propertyRecord');
        var listoffile=[];
        /*if(rec.rentList[ind].documentId != ''){
            rec.rentList[ind].documentId = rec.rentList[ind].documentId+','+event.getParam("files")[0].documentId;
            rec.rentList[ind].documentName = rec.rentList[ind].documentName+','+event.getParam("files")[0].name;
            var splitfiles = rec.rentList[ind].documentName.split(',');
            component.set('v.fileList',splitfiles);
            component.set("v.attachFile", true);
        }
        else{*/
            rec.rentList[ind].documentId = event.getParam("files")[0].documentId;
            rec.rentList[ind].documentName = event.getParam("files")[0].name;
            listoffile.push(rec.rentList[ind].documentName);
            component.set('v.fileList',listoffile);
            rec.rentList[ind].attachFile = false
            component.set("v.attachFile", false);
            component.set("v.isModalOpen", false);
            if(rec.rentList[ind].rentId){
                var action = component.get("c.insertFile");
                action.setParams({ LinkedEntityId: rec.rentList[ind].rentId,ContentDocumentId:rec.rentList[ind].documentId});
                action.setCallback(this, function(response) {
                    var state = response.getState();
                    if (state === "SUCCESS") {
                    } else if (state === "INCOMPLETE") {
                        // do something
                    } else if (state === "ERROR") {
                        var errors = response.getError();
                        if (errors) {
                            if (errors[0] && errors[0].message) {
                                console.log("Error message in gs: " +
                                    errors[0].message);
                            }
                        } else {
                            console.log("Unknown error");
                        }
                    }
                });
                $A.enqueueAction(action);
            }
            //rec.rentList[ind].attachFile = false;
        //}
        //rec.rentList = [...rec.rentList];
        //component.set('v.propertyRecord',rec);
        
    },
    addPropertyRentClick: function(component, event, helper) {
        var propertyRecord = component.get("v.propertyRecord");
        propertyRecord.rentList.push({ numberRent: (propertyRecord.rentList.length + 1), type_Z: '', othertype: '', Rent: '', source: '', address: '', street: '', city: '', state: '', country: '', zip: '', documentId: '', documentName: '', attachFile: true});
        component.set("v.propertyRecord", propertyRecord);
    },
    removePropertyRentClick: function(component, event, helper) {
        var ind = parseInt(event.target.dataset.ind);
        var properties = component.get("v.propertyRecord");
        var index = 0;
        properties.rentList.forEach(function(ele) {
            if (index == ind) {
                var deleteRent = component.get("v.deleteRent");
                if(ele.rentId){
                    if(ele.rentId != null && ele.rentId != ''){
                        deleteRent.push({ Id:ele.rentId });
                    }
                    component.set("v.deleteRent",deleteRent);
                }
                
                properties.rentList.splice(index, 1);
            }
            index++;
        });
        component.set("v.propertyRecord", properties);


    },
    removeUploadFile: function(component, event, helper) {
        helper.deleteDocument(component, event);
    },
    uploadFile: function(component, event, helper) {
        component.set("v.isModalOpen", true);
        
        var ind = parseInt(event.target.dataset.ind);
        component.set('v.xindexx',ind);
        var rec = component.get('v.propertyRecord');
        var listoffile=[];
        if(rec.rentList[ind].documentName != null && rec.rentList[ind].documentName != ''){
            component.set("v.attachFile", false);
            var splitfiles = rec.rentList[ind].documentName;
            component.set('v.fileList',splitfiles);
        }
        else{
            component.set("v.attachFile", true);
            var splitfiles = [];
            component.set('v.fileList',splitfiles);
        }
        /*if(rec.rentList[ind].documentId != ''){
            component.set("v.attachFile", false);
            if(rec.rentList[ind].documentName.includes(',')){
                var splitfiles = rec.rentList[ind].documentName.split(',');
                component.set('v.fileList',splitfiles);
            }
            else{
                listoffile.push(rec.rentList[ind].documentName);
                component.set('v.fileList',listoffile);
            }
        }
        else{
            component.set('v.fileList',listoffile);
            component.set("v.attachFile", true);
        }*/
        rec.rentList = [...rec.rentList];
        component.set('v.propertyRecord',rec);
        
    },
    closeModel: function(component, event, helper) {
        component.set("v.isModalOpen", false);
    },
    meetingAddressChange: function(component, event, helper) {
        //try {
        var index = event.getSource().get('v.id');
        var res = index.split("-");
        var addIndex = parseInt(res[0]);
        var propIndex = parseInt(res[1]);
        /*} catch (err) {
            //document.getElementById("demo").innerHTML = err.message;
            var index = event.getSource().get('v.id');
        }*/
        var rec = component.get('v.propertyRecord');
        rec.rentList[addIndex].address
        var inputAddress = component.find("address")[addIndex]; //[propIndex].address[addIndex];
        rec.rentList[addIndex].address = inputAddress.get("v.street") + ' ' + inputAddress.get("v.city") + ' ' + inputAddress.get("v.country") + ' ' + inputAddress.get("v.province") + ' ' + inputAddress.get("v.postalCode");
        //console.log('v.meetingAddress', inputAddress.get("v.street") + ' ' + inputAddress.get("v.city") + ' ' + inputAddress.get("v.country") + ' ' + inputAddress.get("v.province") + ' ' + inputAddress.get("v.postalCode"));
        //component.set('v.meetingAddress', fullAddress);
        rec.rentList[addIndex].street = inputAddress.get("v.street");
        rec.rentList[addIndex].city = inputAddress.get("v.city");
        rec.rentList[addIndex].country = inputAddress.get("v.country");
        rec.rentList[addIndex].state = inputAddress.get("v.province");
        rec.rentList[addIndex].zip = inputAddress.get("v.postalCode");

    },
})