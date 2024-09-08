// password_validation_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["minLength", "lowercase", "uppercase", "number", "symbol"]

  updateCriteria(e) {
    const password = e.target.value;

    this.toggleCriteria(this.minLengthTarget, password.length >= 8);
    this.toggleCriteria(this.lowercaseTarget, /[a-z]/.test(password));
    this.toggleCriteria(this.uppercaseTarget, /[A-Z]/.test(password));
    this.toggleCriteria(this.numberTarget, /\d/.test(password));
    this.toggleCriteria(this.symbolTarget, /[!@#$%^&*(),.?":{}|<>]/.test(password));
  }

  toggleCriteria(target, isValid) {
    target.querySelector('.icon').textContent = isValid ? '✅' : '❌';
  }
}
