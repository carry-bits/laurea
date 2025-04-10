import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static values = {
    path: String,
  };

  connect() {
    if (!this.listener) {
      this.listener = this.initializeLottie.bind(this);
      document.addEventListener("turbo:frame-load", this.listener);
    }
    this.initializeLottie();
  }

  disconnect() {
    if (this.animation) {
      this.animation.destroy();
      this.animation = null;
    }
    if (this.listener) {
      document.removeEventListener("turbo:frame-load", this.listener);
      this.listener = null;
    }
  }

  initializeLottie() {
    if (this.animation) {
      return;
    }

    if (window.lottie) {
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
