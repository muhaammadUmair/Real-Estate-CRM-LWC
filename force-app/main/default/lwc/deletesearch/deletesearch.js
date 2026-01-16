import { LightningElement, api, track, wire } from "lwc";
import DeleteSave from "@salesforce/apexContinuation/MasterPropertySearchPageController.DeleteSave";
import UpdateSave from "@salesforce/apexContinuation/MasterPropertySearchPageController.UpdateSave";

const saveColumns = [
    { label: "Name", fieldName: "Name" },
    {
        label: "Delete",
        type: "button",
        typeAttributes: {
          label: "Delete",
          name: "deletesearch1",
          title: "editTitle",
          disabled: false,
          value: "test"
        },
        fixedWidth: 100
      }
  ];
export default class Deletesearch extends LightningElement {
  @track openmodelv = false;
  @track openmodelv1 = false;
  @track openpropertymodelv = false;
  @track opencallmodelv = false;
  @track noteID = "";
  @track editNoteForm = false;
  @track newNoteForm = false;
  @track noteListShow = false;
  @track newCallForm = false;
  @track callListShow = false;
  @track callList = "";
  @track callSubject = "Open";
  @track callComment = "";

  @track saveSearchList = [];

  @track saveColumns = saveColumns;
    
  @track returnOptions = [];

  saveSearchOptions1() {
      var populateSearch = [];
      if (this.saveSearchList) {
        this.saveSearchList.forEach((ele, ind) => {
          populateSearch.push({ label: ele.Name, value: "ind-" + ind, obj: ele });
        });
      }
      
      this.returnOptions = populateSearch;
  }
  @api
    handlesaveRowAction()
    {
      UpdateSave()
      .then((res) => {
        this.saveSearchList = res;
        this.saveSearchOptions();
                    
      } )
      .catch((err) => {
        console.log(error);
      });
      /*SaveSearchByOwnerId() .then((result) => {
        console.log("api");
        console.log(result);
        this.saveSearchList = result;
        this.saveSearchOptions();
        //console.log( this.properties[122]);
      })
      .catch((error) => {
        console.log(error);
      });
      */
        
    }
    handlesaveRowAction1(event){
      const action = event.detail.action;
        const row = event.detail.row;
        switch (action.name) {
            case "deletesearch1":
              console.log("row.id"+row.Id)
                DeleteSave({ sid: row.Id })
                .then((result) => {
                    this.saveSearchList = result;
                    this.saveSearchOptions1();
                    console.log( "this");
                    const selectedEvent = new CustomEvent("savevaluedelete", {
                      detail: result
                    });
                    this.dispatchEvent(selectedEvent);
                  })
                  .catch((error) => {
                    console.log(error);
                  });
                  
                break;
        }
    }
    openmodal() {
      this.openmodelv = true;
      this.noteListShow = true;
      this.editNoteForm = false;
      this.newNoteForm = false;
      console.log("openmodal");
    }
    openCallList() {
      this.callListShow = true;
      this.newCallForm = false;
    }
  
    

    openCallModal() {
      this.noteListShow = true;
      this.opencallmodelv = true;
      this.callListShow = true;
      this.newCallForm = false;
    }
    closeCallModal() {
      this.openmodelv1 = false;
    }
    closeModal() {
      this.openmodelv1 = false;
    }
}