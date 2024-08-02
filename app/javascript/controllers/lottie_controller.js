import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static values = {
    path: String,
  };

  connect() {
    this.animation = lottie.loadAnimation({
      container: this.element,
      loop: false,
      autoplay: true,
      path: this.pathValue,
    });
  }

  disconnect() {
    this.animation.destroy();
  }
}
