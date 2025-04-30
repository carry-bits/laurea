import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["input", "display", "count"];
  static values = { maxCount: Number}

  connect() {
    this.countCharacters();
    console.log("countMax", this.maxCountValue)
  }

  countCharacters() {
    const count = this.inputTarget.value.length;

    this.countTarget.innerText = count;

    if (count === this.maxCountValue) {
      this.displayTarget.classList.add(
        "text-light-error",
        "dark:text-dark-error"
      );
      this.displayTarget.classList.remove(
        "text-light-primary",
        "dark:text-dark-primary"
      );
    } else {
      this.displayTarget.classList.add(
        "text-light-primary",
        "dark:text-dark-primary"
      );
      this.displayTarget.classList.remove(
        "text-light-error",
        "dark:text-dark-error"
      );
    }
  }
}
