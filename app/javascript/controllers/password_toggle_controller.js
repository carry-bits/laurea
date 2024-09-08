import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["unhide", "icon"]

  password(e) {
    const input = this.unhideTarget;
    const visibilityIcon = this.iconTarget.querySelector('.visibility');
    const visibilityOffIcon = this.iconTarget.querySelector('.visibility_off');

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
