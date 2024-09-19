import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="bottom-drawer"
export default class extends Controller {
  static targets = ["button", "drawer"];

  connect() {
    this.element.addEventListener("turbo:submit-end", (event) => {
      if (event.detail.success) {
        this.closeDrawer();
      }
    });
  }

  toggleDrawerVisibility() {
    this.drawerTarget.classList.toggle("translate-y-full");
  }

  closeDrawer() {
    this.drawerTarget.classList.add("translate-y-full");
  }
}
