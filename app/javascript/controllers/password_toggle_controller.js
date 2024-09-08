import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["unhide", "icon"]

  password(e) {
    const input = this.unhideTarget;
    const visibilityIcon = this.iconTarget.querySelector('.visibility');
    const visibilityOffIcon = this.iconTarget.querySelector('.visibility_off');

    if (input.type === "password") {
      input.type = "text";
      visibilityIcon.style.display = 'inline';
      visibilityOffIcon.style.display = 'none';
    } else {
      input.type = "password"; 
      visibilityIcon.style.display = 'none';
      visibilityOffIcon.style.display = 'inline';
    }
  }
}
