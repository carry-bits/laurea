import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="password-validation"
export default class extends Controller {
  static targets = ["password", "minLength", "lowercase", "uppercase", "number", "symbol"]

  updateCriteria() {
    const value = this.passwordTarget.value;

    if (value.length >= 8) {
      this.minLengthTarget.querySelector(".icon").textContent = "✅";
    } else {
      this.minLengthTarget.querySelector(".icon").textContent = "❌";
    }

    if (/[a-z]/.test(value)) {
      this.lowercaseTarget.querySelector(".icon").textContent = "✅";
    } else {
      this.lowercaseTarget.querySelector(".icon").textContent = "❌";
    }

    if (/[A-Z]/.test(value)) {
      this.uppercaseTarget.querySelector(".icon").textContent = "✅";
    } else {
      this.uppercaseTarget.querySelector(".icon").textContent = "❌";
    }

    if (/\d/.test(value)) {
      this.numberTarget.querySelector(".icon").textContent = "✅";
    } else {
      this.numberTarget.querySelector(".icon").textContent = "❌";
    }

    if (/[!@#$%^&*(),.?":{}|<>]/.test(value)) {
      this.symbolTarget.querySelector(".icon").textContent = "✅";
    } else {
      this.symbolTarget.querySelector(".icon").textContent = "❌";
    }
  }
}
