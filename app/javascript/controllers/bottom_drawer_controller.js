import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="bottom-drawer"
export default class extends Controller {
  static targets = ["button", "drawer"];
  connect() {
    console.log("helou");
  }

  toggleDrawerVisibility() {
    this.drawerTarget.classList.toggle("translate-y-full");
  }

  closeDrawer() {
    this.drawerTarget.classList.add("translate-y-full");
  }
}
