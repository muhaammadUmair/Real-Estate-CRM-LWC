import { LightningElement, track, wire, api } from "lwc";
import GetOwnersByPropertyID1 from "@salesforce/apexContinuation/MasterPropertySearchPageController.GetOwnersByPropertyID";
import SetPrimaryOwnersByPropertyID from "@salesforce/apexContinuation/MasterPropertySearchPageController.SetPrimaryOwnersByPropertyID";
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class PropertyOwnerManager extends LightningElement {
    @api selectedpropertyid;

    /*@track status1 = 1;
    @track status2 = 1;
    @track status3 = 1;
    @track status4 = 1;
    @track status5 = 1;
    @track status6 = 1;
    @track status7 = 1;
    @track status8 = 1;
    @track status9 = 1;
    @track status10 = 1;*/
    @track a = "";
    @track a1 = "";
    @track a2 = "";
    @track a3 = "";
    @track a4 = "";
    @track a5 = "";
    @track a6 = "";
    @track a7 = "";
    @track a8 = "";
    @track a9 = "";
    @track ownersList = "";
    @track ownerphonelist = "";
    @track propertyid = "";
    @track ownerid = "";
    @track primary = "";
    @track primary1 = "";
    @track primary2 = "";
    @track primary3 = "";
    @track primary4 = "";
    @track primary5 = "";
    @track primary6 = "";
    @track primary7 = "";
    @track primary8 = "";
    @track primary9 = "";
    @track primaryOwnerID = '';
    @track primaryCheckValue = '';
    @wire(GetOwnersByPropertyID1)
    wiredContinuation;

    @wire(SetPrimaryOwnersByPropertyID)
    wiredContinuation;

    @api
    getPropertyOwners1(ProId, CurrentOwnerId) {
        console.log('this.selectedpropertyid ' + this.selectedpropertyid);
        this.propertyid = ProId;
        this.ownerid = CurrentOwnerId;
        console.log('this.propertyid ' + this.propertyid);
        console.log('this.ownerid' + this.ownerid);
        GetOwnersByPropertyID1({ pid: ProId })
            .then((result) => {
                if (result != null && result.length > 0) {
                    result.forEach((each) => {
                        each.Current_Updating_Property__c = this.propertyid;
                        each.primaryOwnerRadio = [
                            { label: ' Primary', value: each.Id }
                        ];
                        if (each.Id == CurrentOwnerId) {
                            each.iscurrent = true;
                            this.primaryOwnerID = each.Id;
                        } else {
                            each.iscurrent = false;
                        }
                        each.isShowForm = false;
                        each.FormLabel = "Show";
                        //each.accHref = "https://bigrealestate.lightning.force.com/lightning/r/Account/"+ each.Id+"/view";
                        each.accHref = "/" + each.Id;
                        each.ShowPimary1 = false;
                        if (each.Phone_1_Status__c) {
                            if (each.Phone_1_Status__c == "Good") {
                                each.ShowPimary1 = true;
                                if (each.IsPrimary__c == true) {
                                    this.phone1 = 1;
                                }
                            }
                        }
                        each.ShowPimary10 = false;
                        if (each.Phone_10_Status__c) {
                            if (each.Phone_10_Status__c == "Good") {
                                each.ShowPimary10 = true;
                            }
                        }
                        each.ShowPimary2 = false;
                        if (each.Phone_2_Status__c) {
                            if (each.Phone_2_Status__c == "Good") {
                                each.ShowPimary2 = true;
                            }
                        }
                        each.ShowPimary3 = false;
                        if (each.Phone_3_Status__c) {
                            if (each.Phone_3_Status__c == "Good") {
                                each.ShowPimary3 = true;
                            }
                        }
                        each.ShowPimary4 = false;
                        if (each.Phone_4_Status__c) {
                            if (each.Phone_4_Status__c == "Good") {
                                each.ShowPimary4 = true;
                            }
                        }
                        each.ShowPimary5 = false;
                        if (each.Phone_5_Status__c) {
                            if (each.Phone_5_Status__c == "Good") {
                                each.ShowPimary5 = true;
                            }
                        }
                        each.ShowPimary6 = false;
                        if (each.Phone_6_Status__c) {
                            if (each.Phone_6_Status__c == "Good") {
                                each.ShowPimary6 = true;
                            }
                        }
                        each.ShowPimary7 = false;
                        if (each.Phone_7_Status__c) {
                            if (each.Phone_7_Status__c == "Good") {
                                each.ShowPimary7 = true;
                            }
                        }
                        each.ShowPimary8 = false;
                        if (each.Phone_8_Status__c) {
                            if (each.Phone_8_Status__c == "Good") {
                                each.ShowPimary8 = true;
                            }
                        }
                        each.ShowPimary9 = false;
                        if (each.Phone_9_Status__c) {
                            if (each.Phone_9_Status__c == "Good") {
                                each.ShowPimary9 = true;
                            }
                        }
                        if (each.Phone != null && each.Phone != "") {
                            each.primary = true;
                            this.primary = true;
                            console.log("this.Pimary0" + this.primary);
                            console.log(each.Phone);
                            //each.status1 = 1;
                        } else {
                            each.primary = false;
                            this.primary = false;
                            //each.status1 = 0;
                            console.log("this.Pimary01" + this.primary);
                        }
                        if (each.Title_Phone2__c != null && each.Title_Phone2__c != "") {
                            each.primary1 = true;
                            this.primary1 = true;
                            //each.status2 = 1;
                            console.log("this.Pimary3" + each.primary);
                        } else {
                            //each.status2 = 0;
                            each.primary1 = false;
                            this.primary1 = false;
                            console.log("this.Pimary4" + each.primary);
                        }
                        if (each.Title_Phone3__c != null && each.Title_Phone3__c != "") {
                            each.primary2 = true;
                            this.primary2 = true;
                            //each.status3 = 1;
                            console.log("this.Pimary1" + each.primary);
                        } else {
                            each.primary2 = false;
                            this.primary2 = false;
                            console.log("this.Pimary2" + each.primary);
                            //each.status3 = 0;
                        }
                        if (each.Title_Phone4__c != null && each.Title_Phone4__c != "") {
                            each.primary3 = true;
                            this.primary3 = true;
                            console.log("this.Pimary3" + each.primary);
                            //each.status4 = 1;
                        } else {
                            each.primary3 = false;
                            this.primary3 = false;
                            console.log("this.Pimary4" + each.primary);
                            //each.status4 = 0;
                        }
                        if (each.Phone5__c != null && each.Phone5__c != "") {
                            each.primary4 = true;
                            this.primary4 = true;
                            console.log("this.Pimary1" + each.primary);
                            //each.status5 = 1;
                        } else {
                            each.primary4 = false;
                            this.primary4 = false;
                            console.log("this.Pimary2" + each.primary);
                            //each.status5 = 0;
                        }
                        if (each.Phone6__c != null && each.Phone6__c != "") {
                            each.primary5 = true;
                            this.primary5 = true;
                            console.log("this.Pimary3" + each.primary);
                            //each.status6 = 1;
                        } else {
                            each.primary5 = false;
                            this.primary5 = false;
                            console.log("this.Pimary4" + each.primary);
                            //each.status6 = 0;
                        }
                        if (each.Phone7__c != null && each.Phone7__c != "") {
                            each.primary6 = true;
                            this.primary6 = true;
                            console.log("this.Pimary1" + each.primary);
                            //each.status7 = 1;
                        } else {
                            each.primary6 = false;
                            this.primary6 = false;
                            console.log("this.Pimary2" + each.primary);
                            //each.status7 = 0;
                        }
                        if (each.Phone8__c != null && each.Phone8__c != "") {
                            each.primary7 = true;
                            this.primary7 = true;
                            console.log("this.Pimary3" + each.primary);
                            //each.status8 = 1;
                        } else {
                            each.primary7 = false;
                            this.primary7 = false;
                            console.log("this.Pimary4" + each.primary);
                            //each.status8 = 0;
                        }
                        if (each.Phone9__c != null && each.Phone9__c != "") {
                            each.primary8 = true;
                            this.primary8 = true;
                            console.log("this.Pimary1" + each.primary);
                            //each.status9 = 1;
                        } else {
                            each.primary8 = false;
                            this.primary8 = false;
                            console.log("this.Pimary2" + each.primary);
                            //each.status9 = 1;
                        }
                        if (each.Phone10__c != null && each.Phone10__c != "") {
                            each.primary9 = true;
                            this.primary9 = true;
                            console.log("this.Pimary3" + each.primary);
                            //each.status10 = 1;
                        } else {
                            each.primary9 = false;
                            this.primary9 = false;
                            console.log("this.Pimary4" + each.primary);
                            //each.status10 = 0;
                        }

                    });
                }
                this.ownersList = result;
                console.log("result" + result);
                console.log("this.ownersList " + this.ownersList);
                //this.openmodal();
            })
            .catch((error) => {
                console.log(error);
            });
    }
    get Primaryoptions1() {
        return [
            { label: ' Primary', value: "1" }
        ];
    }
    get Primaryoptions2() {
        return [
            { label: ' Primary', value: "2" }
        ];
    }
    get Primaryoptions3() {
        return [
            { label: ' Primary', value: "3" }
        ];
    }
    get Primaryoptions4() {
        return [
            { label: ' Primary', value: "4" }
        ];
    }
    get Primaryoptions5() {
        return [
            { label: ' Primary', value: "5" }
        ];
    }
    get Primaryoptions6() {
        return [
            { label: ' Primary', value: "6" }
        ];
    }
    get Primaryoptions7() {
        return [
            { label: ' Primary', value: "7" }
        ];
    }
    get Primaryoptions8() {
        return [
            { label: ' Primary', value: "8" }
        ];
    }
    get Primaryoptions9() {
        return [
            { label: ' Primary', value: "9" }
        ];
    }
    get Primaryoptions10() {
        return [
            { label: ' Primary', value: "10" }
        ];
    }
    get OwnerPhoneoptions() {
        //if(this.ownerphonelist === true){
        return [
            { label: "Good", value: "Good" },
            { label: "Bad", value: "Bad" },
            { label: "Unknown", value: "Unknown" }
        ];
        /*}
        else if(this.ownerphonelist === false){
            return [
                { label: "Bad", value: "Bad" },
                { label: "Unknown", value: "Unknown" }
            ];
        }*/

    }
    get OwnerbuPhoneoptions() {
        /*return[
            { label: "Bad", value: "Bad" },
            { label: "Unknown", value: "Unknown" }
        ]*/
    }
    handleChangeprimaryphone1(event) {
        this.primaryCheckValue = '1';
        var aaccInd = parseInt(event.target.label);
        var thisOwner = this.ownersList[aaccInd];
        //this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone;
        console.log(this.a)
        if (this.a != null && this.a != "") {
            thisOwner.Primary_Phone__c = this.a;
            console.log(this.a)
            console.log(thisOwner.Primary_Phone__c);
        } else {
            thisOwner.Primary_Phone__c = thisOwner.Phone;
            console.log(thisOwner.Primary_Phone__c);
            console.log(thisOwner.Phone);
        }

        console.log(thisOwner.IsPrimary__c);
        thisOwner.IsPrimary__c = true;
        return true;
    }
    handleChangePrimaryOwner(event) {
        var aaccInd = parseInt(event.target.label);
        var thisOwner = this.ownersList[aaccInd];
        SetPrimaryOwnersByPropertyID({ proID: this.propertyid, ownerId: thisOwner.Id })
            .then((result) => {
                const ev = new ShowToastEvent({
                    title: 'Phone Updated',
                    variant: 'success',
                    message: result,

                });
                this.dispatchEvent(ev);
                var i = 0;
                this.ownersList.forEach((each) => {
                    if (aaccInd == i) {
                        each.iscurrent = true;
                        this.primaryOwnerID = each.Id;
                    } else {
                        each.iscurrent = false;
                    }
                    i++;
                });
            }).catch((error) => {
                console.log(error);
            });
    }
    handleChangeprimaryphone2(event) {
        this.primaryCheckValue = '2';
        const accInd = parseInt(event.target.label);
        //this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone2__c;
        if (this.a1 != null && this.a1 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a1;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone2__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;
        console.log(this.ownersList[accInd].Primary_Phone__c);

    }
    handleChangeprimaryphone3(event) {
        this.primaryCheckValue = '3';
        var aaccInd = parseInt(event.target.label);
        var thisOwner = this.ownersList[aaccInd];
        //this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone3__c;
        if (this.a2 != null && this.a2 != "") {
            thisOwner.Primary_Phone__c = this.a2;
        } else {
            thisOwner.Primary_Phone__c = thisOwner.Title_Phone3__c;
        }
        //thisOwner.IsPrimary__c = true;
        console.log(thisOwner.Primary_Phone__c);
        return true;
    }
    handleChangeprimaryphone4(event) {
        this.primaryCheckValue = '4';
        const accInd = parseInt(event.target.label);
        //this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone4__c;
        if (this.a3 != null && this.a3 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a3;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone4__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;
        console.log(this.ownersList[accInd].Primary_Phone__c);
    }
    handleChangeprimaryphone5(event) {
        this.primaryCheckValue = '5';
        const accInd = parseInt(event.target.label);
        //this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone5__c;
        if (this.a4 != null && this.a4 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a4;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone5__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;
        console.log(this.ownersList[accInd].Primary_Phone__c);
    }
    handleChangeprimaryphone6(event) {
        this.primaryCheckValue = '6';
        const accInd = parseInt(event.target.label);
        //this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone6__c;
        if (this.a5 != null && this.a5 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a5;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone6__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;
        console.log(this.ownersList[accInd].Primary_Phone__c);
    }
    handleChangeprimaryphone7(event) {
        this.primaryCheckValue = '7';
        const accInd = parseInt(event.target.label);
        //this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone7__c;
        if (this.a6 != null && this.a6 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a6;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone7__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;
        console.log(this.ownersList[accInd].Primary_Phone__c);
    }
    handleChangeprimaryphone8(event) {
        this.primaryCheckValue = '8';
        const accInd = parseInt(event.target.label);
        this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone8__c;
        if (this.a7 != null && this.a7 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a7;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone8__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;
        console.log(this.ownersList[accInd].Primary_Phone__c);
    }
    handleChangeprimaryphone9(event) {
        this.primaryCheckValue = '9';
        const accInd = parseInt(event.target.label);
        // this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone9__c;
        if (this.a8 != null && this.a8 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a8;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone9__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;
        console.log(this.ownersList[accInd].Primary_Phone__c);
    }
    handleChangeprimaryphone10(event) {
        this.primaryCheckValue = '10';
        const accInd = parseInt(event.target.label);
        //this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone10__c;
        if (this.a9 != null && this.a9 != "") {
            this.ownersList[accInd].Primary_Phone__c = this.a9;
        } else {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone10__c;
        }
        this.ownersList[accInd].IsPrimary__c = true;
        console.log(this.ownersList[accInd].Primary_Phone__c);
    }
    handleChangeprimaryphone(event) {
        const accInd = parseInt(event.target.label);
        console.log(event.target.label);
        const val = event.detail.value;
        console.log(event.det.ail.value);
        if (val == "1") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "2") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone2__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "3") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone3__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "4") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Title_Phone4__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "5") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone5__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "6") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone6__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "7") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone7__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "8") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone8__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "9") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone9__c;
            this.ownersList[accInd].IsPrimary__c = true;
        } else if (val == "10") {
            this.ownersList[accInd].Primary_Phone__c = this.ownersList[accInd].Phone10__c;
            this.ownersList[accInd].IsPrimary__c = true;
        }
        console.log(this.ownersList[accInd].Primary_Phone__c);

    }
    handlePhoneManagerSuccess(event) {
        const ev = new ShowToastEvent({
            title: 'Phone Updated',
            variant: 'success',
            message: 'Phone Updated successfully.',
        });
        this.dispatchEvent(ev);
        GetOwnersByPropertyID1({ pid: this.propertyid })
            .then((result) => {
                if (result != null && result.length > 0) {
                    result.forEach((each) => {
                        each.primaryOwnerRadio = [
                            { label: ' Primary', value: each.Id }
                        ];
                        if (each.Id == this.ownerId) {
                            each.iscurrent = true;
                            this.primaryOwnerID = each.Id;
                        } else {
                            each.iscurrent = false;
                        }
                        each.isShowForm = false;
                        each.FormLabel = "Show";
                        //each.accHref = "https://bigrealestate.lightning.force.com/lightning/r/Account/" + each.Id + "/view";
                        each.accHref = "/" + each.Id;
                        each.ShowPimary1 = false;
                        if (each.Phone_1_Status__c) {
                            if (each.Phone_1_Status__c == "Good") {
                                each.ShowPimary1 = true;
                            }
                        }
                        each.ShowPimary10 = false;
                        if (each.Phone_10_Status__c) {
                            if (each.Phone_10_Status__c == "Good") {
                                each.ShowPimary10 = true;
                            }
                        }
                        each.ShowPimary2 = false;
                        if (each.Phone_2_Status__c) {
                            if (each.Phone_2_Status__c == "Good") {
                                each.ShowPimary2 = true;
                            }
                        }
                        each.ShowPimary3 = false;
                        if (each.Phone_3_Status__c) {
                            if (each.Phone_3_Status__c == "Good") {
                                each.ShowPimary3 = true;
                            }
                        }
                        each.ShowPimary4 = false;
                        if (each.Phone_4_Status__c) {
                            if (each.Phone_4_Status__c == "Good") {
                                each.ShowPimary4 = true;
                            }
                        }
                        each.ShowPimary5 = false;
                        if (each.Phone_5_Status__c) {
                            if (each.Phone_5_Status__c == "Good") {
                                each.ShowPimary5 = true;
                            }
                        }
                        each.ShowPimary6 = false;
                        if (each.Phone_6_Status__c) {
                            if (each.Phone_6_Status__c == "Good") {
                                each.ShowPimary6 = true;
                            }
                        }
                        each.ShowPimary7 = false;
                        if (each.Phone_7_Status__c) {
                            if (each.Phone_7_Status__c == "Good") {
                                each.ShowPimary7 = true;
                            }
                        }
                        each.ShowPimary8 = false;
                        if (each.Phone_8_Status__c) {
                            if (each.Phone_8_Status__c == "Good") {
                                each.ShowPimary8 = true;
                            }
                        }
                        each.ShowPimary9 = false;
                        if (each.Phone_9_Status__c) {
                            if (each.Phone_9_Status__c == "Good") {
                                each.ShowPimary9 = true;
                            }
                        }
                        if (each.Phone != null && each.Phone != "") {
                            each.primary = true;
                            console.log("this.Pimary1" + each.primary);
                            //each.status1 = 1;
                        } else {
                            each.primary = false;
                            console.log("this.Pimary2" + each.primary);
                            //each.status1 = 0;
                        }
                        if (each.Title_Phone2__c != null && each.Title_Phone2__c != "") {
                            each.primary1 = true;
                            console.log("this.Pimary3" + each.primary);
                            //each.status2 = 1;
                        } else {
                            each.primary1 = false;
                            console.log("this.Pimary4" + each.primary);
                            //each.status2 = 0;
                        }
                        if (each.Title_Phone3__c != null && each.Title_Phone3__c != "") {
                            each.primary2 = true;
                            console.log("this.Pimary1" + each.primary);
                            //each.status3 = 1;
                        } else {
                            each.primary2 = false;
                            console.log("this.Pimary2" + each.primary);
                            //each.status3 = 0;
                        }
                        if (each.Title_Phone4__c != null && each.Title_Phone4__c != "") {
                            each.primary3 = true;
                            console.log("this.Pimary3" + each.primary);
                            //each.status4 = 1;
                        } else {
                            each.primary3 = false;
                            console.log("this.Pimary4" + each.primary);
                            //each.status4 = 0;
                        }
                        if (each.Phone5__c != null && each.Phone5__c != "") {
                            each.primary4 = true;
                            console.log("this.Pimary1" + each.primary);
                            //each.status5 = 1;
                        } else {
                            each.primary4 = false;
                            console.log("this.Pimary2" + each.primary);
                            //each.status5 = 0;
                        }
                        if (each.Phone6__c != null && each.Phone6__c != "") {
                            each.primary5 = true;
                            console.log("this.Pimary3" + each.primary);
                            //each.status6 = 1;
                        } else {
                            each.primary5 = false;
                            console.log("this.Pimary4" + each.primary);
                            //each.status6 = 0;
                        }
                        if (each.Phone7__c != null && each.Phone7__c != "") {
                            each.primary6 = true;
                            console.log("this.Pimary1" + each.primary);
                            //each.status7 = 1;
                        } else {
                            each.primary6 = false;
                            console.log("this.Pimary2" + each.primary);
                            //each.status7 = 0;
                        }
                        if (each.Phone8__c != null && each.Phone8__c != "") {
                            each.primary7 = true;
                            console.log("this.Pimary3" + each.primary);
                            //each.status8 = 1;
                        } else {
                            each.primary7 = false;
                            console.log("this.Pimary4" + each.primary);
                            //each.status8 = 0;
                        }
                        if (each.Phone9__c != null && each.Phone9__c != "") {
                            each.primary8 = true;
                            console.log("this.Pimary1" + each.primary);
                            //each.status9 = 1;
                        } else {
                            each.primary8 = false;
                            console.log("this.Pimary2" + each.primary);
                            //each.status9 = 0;
                        }
                        if (each.Phone10__c != null && each.Phone10__c != "") {
                            each.primary9 = true;
                            console.log("this.Pimary3" + each.primary);
                            //each.status10 = 1;
                        } else {
                            each.primary9 = false;
                            console.log("this.Pimary4" + each.primary);
                            //each.status10 = 0;
                        }


                    });
                }
                this.ownersList = result;
                console.log("result" + result);
                console.log("this.ownersList " + this.ownersList);
                //this.openmodal();
            })
            .catch((error) => {
                console.log(error);
            });

    }
    showAccountForm(event) {
        const accInd = parseInt(event.target.name);
        var thisOwner = this.ownersList[accInd];
        console.log("thisOwner.Current_Updating_Property__c" + thisOwner.Current_Updating_Property__c);
        if (thisOwner.isShowForm == true) {
            thisOwner.isShowForm = false;
            thisOwner.FormLabel = "Show";
        } else {
            thisOwner.isShowForm = true;
            thisOwner.FormLabel = "Hide";
        }
        if (thisOwner.Phone != null && thisOwner.Phone != '' && thisOwner.Phone == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '1';
        } else if (thisOwner.Title_Phone2__c != null && thisOwner.Title_Phone2__c != '' && thisOwner.Title_Phone2__c == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '2';
        } else if (thisOwner.Title_Phone3__c != null && thisOwner.Title_Phone3__c != '' && thisOwner.Title_Phone3__c == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '3';
        } else if (thisOwner.Title_Phone4__c != null && thisOwner.Title_Phone4__c != '' && thisOwner.Title_Phone4__c == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '4';
        } else if (thisOwner.Phone5__c != null && thisOwner.Phone5__c != '' && thisOwner.Phone5__c == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '5';
        } else if (thisOwner.Phone6__c != null && thisOwner.Phone6__c != '' && thisOwner.Phone6__c == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '6';
        } else if (thisOwner.Phone7__c != null && thisOwner.Phone7__c != '' && thisOwner.Phone7__c == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '7';
        } else if (thisOwner.Phone8__c != null && thisOwner.Phone8__c != '' && thisOwner.Phone8__c == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '8';
        } else if (thisOwner.Phone9__c != null && thisOwner.Phone9__c != '' && thisOwner.Phone9__c == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '9';
        } else if (thisOwner.Phone10__c != null && thisOwner.Phone10__c != '' && thisOwner.Phone10__c == thisOwner.Primary_Phone__c) {
            this.primaryCheckValue = '10';
        }

    }

    handleChangestatus(event) {
        const accInd = parseInt(event.target.label);
        console.log("this.primary" + accInd);
        if (event.target.name == "radioGroup-1") {
            this.ownersList[accInd].Phone_1_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary1 = true;

            } else {
                this.ownersList[accInd].ShowPimary1 = false;
                this.ownersList[accInd].IsPrimary__c = false;
            }
        } else if (event.target.name == "radioGroup-2") {
            console.log("this.primary" + accInd);
            this.ownersList[accInd].Phone_2_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary2 = true;
            } else {
                this.ownersList[accInd].ShowPimary2 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-3") {
            this.ownersList[accInd].Phone_3_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary3 = true;

            } else {
                this.ownersList[accInd].ShowPimary3 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-4") {
            this.ownersList[accInd].Phone_4_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary4 = true;

            } else {
                this.ownersList[accInd].ShowPimary4 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-5") {
            this.ownersList[accInd].Phone_5_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary5 = true;

            } else {
                this.ownersList[accInd].ShowPimary5 = false;
                this.ownersList[accInd].IsPrimary__c = false;
                this.status5 = 0;
            }
        } else if (event.target.name == "radioGroup-6") {
            this.ownersList[accInd].Phone_6_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary6 = true;

            } else {
                this.ownersList[accInd].ShowPimary6 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-7") {
            this.ownersList[accInd].Phone_7_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary7 = true;

            } else {
                this.ownersList[accInd].ShowPimary7 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-8") {
            this.ownersList[accInd].Phone_8_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary8 = true;

            } else {
                this.ownersList[accInd].ShowPimary8 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-9") {
            this.ownersList[accInd].Phone_9_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary9 = true;

            } else {
                this.ownersList[accInd].ShowPimary9 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        } else if (event.target.name == "radioGroup-10") {
            this.ownersList[accInd].Phone_10_Status__c = event.detail.value;
            if (event.detail.value == "Good") {
                this.ownersList[accInd].ShowPimary10 = true;

            } else {
                this.ownersList[accInd].ShowPimary10 = false;
                this.ownersList[accInd].IsPrimary__c = false;

            }
        }


    }

    phonechange(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status1 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status1 = 1;           
                }
            }*/
            this.ownersList[accInd].primary = true;
            this.a = event.detail.value;
            console.log("this.primary" + this.primary);
            console.log("event.detail.value" + event.detail.value);
        } else {
            this.ownersList[accInd].primary = false;
            console.log("this.primary" + this.primary);
            console.log("event.detail.value1" + event.detail.value);
        }
    }
    phonechange1(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status2 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status2 = 1;           
                }
            }*/
            this.ownersList[accInd].primary1 = true;
            this.a1 = event.detail.value;
        } else {
            this.ownersList[accInd].primary1 = false;
            console.log("this.primary" + this.primary);
        }
    }
    phonechange2(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status3 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status3 = 1;           
                }
            }*/
            this.ownersList[accInd].primary2 = true;
            this.a2 = event.detail.value;
        } else {
            this.ownersList[accInd].primary2 = false;
            console.log("this.primary" + this.primary);
        }
    }
    phonechange3(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status4 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status4 = 1;           
                }
            }*/
            this.ownersList[accInd].primary3 = true;
            this.a3 = event.detail.value;
        } else {
            this.ownersList[accInd].primary3 = false;
            console.log("this.primary" + this.primary);
        }
    }
    phonechange4(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status5 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status5 = 1;           
                }
            }*/
            this.ownersList[accInd].primary4 = true;
            this.a4 = event.detail.value;
        } else {
            this.ownersList[accInd].primary4 = false;
            console.log("this.primary" + this.primary);
        }
    }
    phonechange5(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status6 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status1 = 6;           
                }
            }*/
            this.ownersList[accInd].primary5 = true;
            this.a5 = event.detail.value;
        } else {
            this.ownersList[accInd].primary5 = false;
            console.log("this.primary" + this.primary);
        }
    }
    phonechange6(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status7 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status7 = 1;           
                }
            }*/
            this.ownersList[accInd].primary6 = true;
            this.a6 = event.detail.value;
        } else {
            this.ownersList[accInd].primary6 = false;
            console.log("this.primary" + this.primary);
        }
    }
    phonechange7(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status8 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status8 = 1;           
                }
            }*/
            this.ownersList[accInd].primary7 = true;
            this.a7 = event.detail.value;
        } else {
            this.ownersList[accInd].primary7 = false;
            console.log("this.primary" + this.primary);
        }
    }
    phonechange8(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status9 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status9 = 1;           
                }
            }*/
            this.ownersList[accInd].primary8 = true;
            this.a8 = event.detail.value;
        } else {
            this.ownersList[accInd].primary8 = false;
            console.log("this.primary" + this.primary);
        }
    }
    phonechange9(event) {
        const accInd = event.target.name;
        if (event.detail.value != null && event.detail.value != "") {
            /*if(this.ownersList[accInd].status10 == 0)
            {
                if(this.ownersList[accInd].Status__c == "Unreachable w/ Provided Info" || this.ownersList[accInd].Status__c == null || this.ownersList[accInd].Status__c == ""  )
                {
                    this.ownersList[accInd].Status__c = "Open";  
                    this.ownersList[accInd].status10 = 1;           
                }
            }*/
            this.ownersList[accInd].primary9 = true;
            this.a9 = event.detail.value;
        } else {
            this.ownersList[accInd].primary9 = false;
            console.log("this.primary" + this.primary);
        }
    }
}