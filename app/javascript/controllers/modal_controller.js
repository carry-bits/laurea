import { Controller } from "@hotwired/stimulus";
import { useClickOutside } from "stimulus-use";

export default class extends Controller {
  static targets = ["content", "overlay"];

  connect() {
    useClickOutside(this, { element: this.contentTarget });
  }

  clickOutside() {
    this.closeModal();
  }
  
  openModal() {
    this.overlayTarget.classList.remove("hidden");
  }

  closeModal() {
    this.overlayTarget.classList.add("hidden");
  }
}
