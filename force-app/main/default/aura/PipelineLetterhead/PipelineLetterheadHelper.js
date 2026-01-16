({
    /*loadTemplates: function(component, event, helper) {
        var action = component.get("c.GetEmailTemplates");
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                component.set('v.templates', response.getReturnValue());
            }
        });
        $A.enqueueAction(action);
    },

    getOwner: function(component, event, helper) {
        var action = component.get("c.GetOwnerDetail");
        action.setParams({ aid: component.get("v.letterOwnerID") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                if (result.length > 0) {
                    result.forEach(function(ele) {
                        component.set('v.ownerName', ele.Name);
                        component.set('v.ownerFirstName', ele.Name);
                        component.set('v.ownerAddress', ele.BillingStreet);
                        component.set('v.ownerCity', ele.BillingCity);
                        component.set('v.ownerState', ele.BillingState);
                        component.set('v.ownerZip', ele.BillingPostalCode);
                        component.set('v.letterOwnerID', ele.Id);
                    });
                    component.set("v.properties", properties);
                }
            }
        });
        $A.enqueueAction(action);
    },

    
    getPropertyName: function(component, event, helper) {
        var action = component.get("c.GetPropertyName");
        action.setParams({
            pid: component.get("v.letterProID")
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                if (result.length > 0) {
                    result.forEach(function(ele) {
                        component.set('v.proname', ele.Name);
                    })

                }
            }
        });
        $A.enqueueAction(action);
    },

    getCurrentUser: function(component, event, helper) {
        var action = component.get("c.GetCurrentUser");
        action.setParams({});
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                if (result) {
                    component.set('v.curreentuserfirstname', result.FirstName);
                    component.set('v.curreentuserlastname', result.LastName);
                    component.set('v.curreentuserMobilePhone', result.MobilePhone);
                    component.set('v.curreentuserphone', result.Phone);
                    component.set('v.curreentuseremail', result.MM_Email__c);
                    component.set('v.curreentuserLICENSE', result.LICENSE__c);
                    component.set('v.curreentuserBigTitle', result.BIG_Title__c);
                    component.set('v.curreentuserSignatureimg', result.Signature_img__c);
                    component.set('v.curreentuserSignature', result.Signature__c);
                }
            }
        });
        $A.enqueueAction(action);
    },*/
    getRecordId: function(component, event, helper) {
        var action = component.get("c.GetRecorID");
        action.setParams({ mId:component.get("v.meetingrecordId") });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                component.set('v.recordId', result.Id);
            }
        });
        $A.enqueueAction(action);
    },
    getRecordTypeId: function(component, event, helper) {
        var action = component.get("c.GetRecorTypeID");
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                component.set('v.recordTypeId', response.getReturnValue());
            }
        });
        $A.enqueueAction(action);
    },
    getUser: function(component, event, helper) {
        var action = component.get("c.GetUser");
        action.setParams({ uid: "" + component.get("v.letterDirector") + "" });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                if (result) {
                    component.set('v.letteruserFirstName', result.FirstName);
                    component.set('v.letteruserLastName', result.LastName);
                    component.set('v.letteruserMobilePhone', result.MobilePhone);
                    component.set('v.letteruserPhone', result.Phone);
                    component.set('v.letteruserEmail', result.MM_Email__c);
                    component.set('v.letteruserBigTitle', result.BIG_Title__c);
                    component.set('v.letteruserLICENSE', result.LICENSE__c);
                    component.set('v.letteruserSignatureimg', result.Signature_img__c);
                    component.set('v.letteruserSignature', result.Signature__c);
                }
            }
        });
        $A.enqueueAction(action);
    },

    letterpreview: function(component, event, helper) {
        var action = component.get("c.letterPreview");
        action.setParams({
            str: component.get('v.str1'),
            externalid: component.get("v.lettercurreentuserfirstname") + component.get("v.lettercurreentuserlastname")
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var result = response.getReturnValue();
                if (result) {
                    window.open(
                        /*"https://bigrealestate--developerp--c.visualforce.com/apex/ParamentPDF?letter=" +
                        result.Id*/

                        "https://bigrealestate--c.visualforce.com/apex/ParamentPDF?letter=" +
                        result.Id
                    );
                }
            }
        });
        $A.enqueueAction(action);
    },
    previewEmail: function(component, event, helper) {
        var str = '';
        str = component.get('v.letteremailBody');
        if (str != null && str != '') {
            var count = (str.match(/{Cell Phone}/g) || []).length;
            str = str.replace("<!DOCTYPE html>", "");
            str = str.replace("<html>", "");
            str = str.replace("<head>", "");
            str = str.replace("</head>", "");
            str = str.replace("</html>", "");
            if (component.get('v.lettersendDateLetter') != null && component.get('v.lettersendDateLetter') != '') {
                str = str.replace("(Date)", component.get('v.lettersendDateLetter'));
            } else {
                str = str.replace("(Date)", "");
            }

            var months = ['', 'January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
            component.set('v.LetterSendDate', component.find('lettersenddate').get('v.value'));
            var startDateTime = component.get('v.start');
            var res = startDateTime.split("T");
            var da = res[0]
            var res1 = da.split("-");
            var res2 = res1[1].charAt(0);
            if (res2 == '0') {
                var month1 = months[res1[1].charAt(1)];
            } else if (res2 != '0') {
                var month1 = months[res1[1]];
            }
            startDateTime = month1 + " " + res1[2] + ',' + " " + res1[0];
            str = str.replace("{!Meeting_Event__c.Start_Date__c}", startDateTime);
            str = str.replace("(meeting time)", res[1]);
            str = str.replace("(Address Name)", this.titleCase(component.get('v.letterownerName')));
            str = str.replace("(Address)", this.titleCase(component.get('v.letterownerAddress')));
            var cityState =
                this.titleCase(component.get('v.letterownerCity')) + ", " + component.get('v.letterownerState') + ", " + component.get('v.letterownerZip');
            str = str.replace("(City, State ZIP)", cityState);
            str = str.replace("(Mailing Name)", this.titleCase(component.get('v.letterownerFirstName')));
            str = str.replace("(property address)", component.get('v.letterproname'));
            if (component.get('v.lettercurreentuserSignature') != null && component.get('v.lettercurreentuserSignature') != '') {
                str = str.replace('{Signature}', component.get('v.lettercurreentuserSignatureimg'));
            } else {
                str = str.replace('{Signature}', "<br/><br/><br/>");
            }
            if (component.get('v.letteruserSignature') != null && component.get('v.letteruserSignature') != '') {
                str = str.replace('{Signature}', component.get('v.letteruserSignatureimg'));
            } else {
                str = str.replace('{Signature}', "<br/><br/><br/>");
            }
            if (count == 3) {
                if (component.get('v.lettercurreentuserMobilePhone')) {
                    str = str.replace("{Cell Phone}", component.get('v.lettercurreentuserMobilePhone'));
                } else {
                    str = str.replace("{Cell Phone} or", "");
                }
                str = str.replace("{MM Email}", component.get('v.lettercurreentuseremail'));
            }

            str = str.replace("{First Name}", this.titleCase(component.get('v.lettercurreentuserfirstname')));
            str = str.replace("{Last Name}", this.titleCase(component.get('v.lettercurreentuserlastname')));
            if (component.get('v.lettercurreentuserphone')) {
                str = str.replace("{Office Phone}", component.get('v.lettercurreentuserphone'));
                str = str.replace("Direct:", "Direct :");
            } else {
                str = str.replace("{Office Phone}", "");
                str = str.replace("Direct:", "");
            }
            if (component.get('v.lettercurreentuserMobilePhone')) {
                str = str.replace("{Cell Phone}", component.get('v.lettercurreentuserMobilePhone'));
                str = str.replace("Cell:", "Cell :");
            } else {
                str = str.replace("{Cell Phone}", "");
                str = str.replace("Cell:", "");
            }


            str = str.replace("{MM Email}", component.get('v.lettercurreentuseremail'));
            if (component.get('v.lettercurreentuserLICENSE') != null && component.get('v.lettercurreentuserLICENSE') != '') {
                str = str.replace("{License}", component.get('v.lettercurreentuserLICENSE'));
            } else {
                str = str.replace("{License}", "");
            }
            if (component.get('v.lettercurreentuserBigTitle') != null && component.get('v.lettercurreentuserBigTitle') != '') {
                str = str.replace("{BIG Title}", component.get('v.lettercurreentuserBigTitle'));
            } else {
                str = str.replace("{BIG Title}", "");
            }


            if (component.get('v.letteruserFirstName') != null && component.get('v.letteruserFirstName') != "") {
                str = str.replace("{First Name}", this.titleCase(component.get('v.letteruserFirstName')));
            } else {
                str = str.replace("{First Name}", "");
            }
            if (component.get('v.letteruserLastName') != null && component.get('v.letteruserLastName') != "") {
                str = str.replace("{Last Name}", this.titleCase(component.get('v.letteruserLastName')));
            } else {
                str = str.replace("{Last Name}", "");
            }
            if (component.get('v.letteruserMobilePhone') != null && component.get('v.letteruserMobilePhone') != "") {
                str = str.replace("{Cell Phone}", component.get('v.letteruserMobilePhone'));
            } else {
                str = str.replace("{Cell Phone}", "");
                str = str.replace("Cell:", "");
            }
            if (component.get('v.letteruserPhone') != null && component.get('v.letteruserPhone') != "") {
                str = str.replace("{Office Phone}", component.get('v.letteruserPhone'));
            } else {
                str = str.replace("{Office Phone}", "");
                str = str.replace("Direct:", "");
            }
            if (component.get('v.letteruserEmail') != null && component.get('v.letteruserEmail') != "") {
                str = str.replace("{MM Email}", component.get('v.letteruserEmail'));
            } else {
                str = str.replace("{MM Email}", "");
            }
            str = str.replace("(Director Phone)", component.get('v.letteruserPhone'));
            str = str.replace("(Director Email)", component.get('v.letteruserEmail'));
            if (component.get('v.letteruserLICENSE') != null && component.get('v.letteruserLICENSE') != '') {
                str = str.replace("{License}", component.get('v.letteruserLICENSE'));
            } else {
                str = str.replace("{License}", "");
            }
            if (component.get('v.letteruserBigTitle') != null && component.get('v.letteruserBigTitle') != '') {
                str = str.replace("{BIG Title}", component.get('v.letteruserBigTitle'));
            } else {
                str = str.replace("{BIG Title}", "");
            }
            str = str.trim();
            component.set('v.str1', str);
            if (component.get('v.letterPreview') == true) {
                component.set('v.letteremailBody', str);
                component.get('v.letteremailHTMLBody');

            }

        }
    },
    titleCase: function(str) {
        var wordsArray = str.toLowerCase().split(/\s+/);
        var upperCased = wordsArray.map(function(word) {
            return word.charAt(0).toUpperCase() + word.substr(1);
        });
        return upperCased.join(" ");
    },

})