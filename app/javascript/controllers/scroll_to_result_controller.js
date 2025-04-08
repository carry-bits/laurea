import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["result"];

  connect() {
    // this.resultTarget.scrollIntoView({ behavior: "smooth" });
  }
}
