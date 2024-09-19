import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "minLengthError", "minLengthCheck",
    "lowercaseError", "lowercaseCheck",
    "uppercaseError", "uppercaseCheck",
    "numberError", "numberCheck",
    "symbolError", "symbolCheck",
    "criteria"
  ]

  connect() {
    document.addEventListener('click', this.hideCriteriaOnClickOutside.bind(this));
  }

  disconnect() {
    document.removeEventListener('click', this.hideCriteriaOnClickOutside.bind(this));
  }

  showCriteriaOnFocus() {
    this.criteriaTarget.classList.remove('hidden');
  }

  hideCriteriaOnClickOutside(event) {
    if (!this.element.contains(event.target) && !event.target.closest('.password-toggle')) {
      this.criteriaTarget.classList.add('hidden');
    }
  }

  updateCriteria(e) {
    const password = e.target.value;
    this.toggleCriteria(this.minLengthErrorTarget, this.minLengthCheckTarget, password.length >= 8);
    this.toggleCriteria(this.lowercaseErrorTarget, this.lowercaseCheckTarget, /[a-z]/.test(password));
    this.toggleCriteria(this.uppercaseErrorTarget, this.uppercaseCheckTarget, /[A-Z]/.test(password));
    this.toggleCriteria(this.numberErrorTarget, this.numberCheckTarget, /\d/.test(password));
    this.toggleCriteria(this.symbolErrorTarget, this.symbolCheckTarget, /[!@#$%^&*(),.?":{}|<>]/.test(password));
  }

  toggleCriteria(errorIcon, checkIcon, isValid) {
    if (isValid) {
      errorIcon.classList.add('hidden');
      checkIcon.classList.remove('hidden');
    } else {
      errorIcon.classList.remove('hidden');
      checkIcon.classList.add('hidden');
    }
  }
}
