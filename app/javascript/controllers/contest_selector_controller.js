import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["linkButton", "customRadio", "defaultRadio"]

  updateLink(){
    if(this.defaultRadioTarget.checked){
      this.linkButtonTarget.href = "/contests/default"
    } else if(this.customRadioTarget.checked) {
      this.linkButtonTarget.href = "/contests/custom"
    } else {
      this.linkButtonTarget.href = "#"
    }
  }

}
