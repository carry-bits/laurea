import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["choice", "buttons"];
  static values = { choice: Boolean };

  show() {
    this.buttonsTarget.classList.add("hidden");

    this.choiceTargets.forEach((choice) => {
      if (choice.dataset.submissionChoiceValue === "true") {
        choice.classList.add(
          "dark:bg-dark-secondary-container/60",
          "bg-light-secondary-container"
        );
      }
    });
  }
}
