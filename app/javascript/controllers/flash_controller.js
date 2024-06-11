import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["snackbar"]
  connect() {
    setTimeout(() => {
      this.snackbarTarget.classList.add("hidden");
    }, 7000);
  }
}
