import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "visibility", "visibilityOff"]

  togglePasswordVisibility() {
    const input = this.inputTarget;
    const visibilityIcon = this.visibilityTarget;
    const visibilityOffIcon = this.visibilityOffTarget;

    if (input.type === "password") {
      input.type = "text";
      visibilityIcon.classList.remove('hidden');
      visibilityOffIcon.classList.add('hidden');
    } else {
      input.type = "password";
      visibilityIcon.classList.add('hidden');
      visibilityOffIcon.classList.remove('hidden');
    }
  }
}
