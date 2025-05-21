import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
   static targets = ["createContest", "sizeSelection", "subjectsSelection"]

  showSizeSelection(){
    this.sizeSelectionTarget.classList.remove("hidden")
    this.subjectsSelectionTarget.classList.add("hidden")
  }

  showSubjectsSelection(){
    this.sizeSelectionTarget.classList.add("hidden")
    this.subjectsSelectionTarget.classList.remove("hidden")
  }

  showCreateContest(){
    this.subjectsSelectionTarget.classList.add("hidden")
    this.createContestTarget.classList.remove("hidden")
  }
}

