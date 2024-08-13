import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["button", "radio"];

  connect() {
    this.toggleButtonState();
  }

  toggleButtonState() {
    const isChoiceSelected = this.radioTargets.some((radio) => radio.checked);
    this.buttonTarget.disabled = !isChoiceSelected;
  }
}
