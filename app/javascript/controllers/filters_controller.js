import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["filter", "toggleButton"];

  subject() {

    this.filterTargets.forEach((filter) => {
      filter.style.display = "block";
    });

    this.toggleButtonTarget.style.display = "none";
  }
}
