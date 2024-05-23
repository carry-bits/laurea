import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["radio", "container"];

  toggleSelected(event) {
    const radio = event.target;
    const containers = this.containerTargets;

    containers.forEach((container) => {
      if (container.contains(radio)) {
        if (radio.checked) {
          container.classList.add(
            "dark:bg-dark-secondary-container/60",
            "bg-light-secondary-container"
          );
        } else {
          container.classList.remove(
            "dark:bg-dark-secondary-container/60",
            "bg-light-secondary-container"
          );
        }
      } else {
        container.classList.remove(
          "dark:bg-dark-secondary-container/60",
          "bg-light-secondary-container"
        );
      }
    });
  }
}
