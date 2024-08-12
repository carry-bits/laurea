import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["resultCard"];

  connect() {
    document.addEventListener("turbo:frame-load", this.animate.bind(this));
  }

  disconnect() {
    document.removeEventListener("turbo:frame-load", this.animate.bind(this));
  }

  animate() {
    this.resultCardTarget.classList.remove("scale-0", "hidden");
    this.resultCardTarget.classList.add("scale-100");
  }
}
