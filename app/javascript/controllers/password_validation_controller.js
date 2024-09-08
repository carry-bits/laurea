import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["unhide", "icon", "minLength", "lowercase", "uppercase", "number", "symbol"]

  updateCriteria(e) {
    const password = e.target.value;

    // Verifica os critérios
    this.toggleCriteria(this.minLengthTarget, password.length >= 8);
    this.toggleCriteria(this.lowercaseTarget, /[a-z]/.test(password));
    this.toggleCriteria(this.uppercaseTarget, /[A-Z]/.test(password));
    this.toggleCriteria(this.numberTarget, /\d/.test(password));
    this.toggleCriteria(this.symbolTarget, /[!@#$%^&*(),.?":{}|<>]/.test(password));
  }

  toggleCriteria(target, isValid) {
    const errorIcon = target.querySelector('.text-red-500');  
    const checkIcon = target.querySelector('.text-green-500'); 

    if (isValid) {
      errorIcon.classList.add('hidden');   
      checkIcon.classList.remove('hidden'); 
    } else {
      errorIcon.classList.remove('hidden');
      checkIcon.classList.add('hidden');
    }
  }
}
