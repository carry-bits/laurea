// controllers/result_drawer_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["drawerContainer"]

  connect() {
    requestAnimationFrame(() => {
      this.drawerContainerTarget.classList.remove("translate-y-full")
    })
  }

  closeDrawer() {
    this.drawerContainerTarget.classList.add("translate-y-full")
  }
}
