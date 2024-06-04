import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["choice", "buttons"];
  static values = { choice: Boolean };

  show() {
    this.buttonsTarget.classList.add("hidden");

    this.choiceTargets.forEach((choiceTarget) => {
      if (choiceTarget.dataset.submissionChoiceValue === "true") {
        choiceTarget.classList.add(
          "dark:bg-dark-secondary-container/60",
          "bg-light-secondary-container"
        );
      }
    });
  }
}
