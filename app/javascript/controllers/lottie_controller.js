import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static values = {
    path: String,
  };

  connect() {
    this.initializeLottie();
    document.addEventListener(
      "turbo:frame-load",
      this.initializeLottie.bind(this)
    );
  }

  disconnect() {
    if (this.animation) {
      this.animation.destroy();
    }
    document.removeEventListener(
      "turbo:frame-load",
      this.initializeLottie.bind(this)
    );
  }

  initializeLottie() {
    if (window.lottie) {
      if (this.animation) {
        this.animation.destroy();
      }

      this.animation = window.lottie.loadAnimation({
        container: this.element,
        loop: false,
        autoplay: true,
        path: this.pathValue,
      });

      this.animation.addEventListener("DOMLoaded", () => {
        this.element.dispatchEvent(new CustomEvent("lottie:loaded"));
      });
    } else {
      console.error("Lottie is not loaded");
    }
  }
}
