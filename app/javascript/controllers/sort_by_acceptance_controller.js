import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="sort-by-acceptance"
export default class extends Controller {
  static targets = ["form", "noSort", "sortAsc", "sortDesc"];
  static values = {
    initial: String,
  };

  connect() {
    console.log("oi");
    this.test();
  }

  test() {
    console.log("Click");
  }
}
