import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["option", "input", "closeIcon", "undoIcon", "iconButton"]

  connect() {
    this.updateAllStates()
  }

  toggle() {
    if (this.inputTarget.checked) return

    const eliminated = this.optionTarget.dataset.eliminated === "true"
    this.optionTarget.dataset.eliminated = (!eliminated).toString()
    this.inputTarget.disabled = !eliminated

    this.optionTarget.classList.toggle("line-through", !eliminated)
    this.optionTarget.classList.toggle("cursor-pointer", eliminated)
    this.closeIconTarget.classList.toggle("hidden", !eliminated)
    this.undoIconTarget.classList.toggle("hidden", eliminated)
  }

  updateAllStates() {
    const radios = document.querySelectorAll(`[name="${this.inputTarget.name}"]`)

    radios.forEach((radio) => {
      const parent = radio.closest("[data-controller='elimination-choice']")
      if (!parent) return

      const isChecked = radio.checked

      parent.querySelector("[data-elimination-choice-target='iconButton']")?.classList.toggle("hidden", isChecked)

      if (isChecked) {
        parent.dataset.eliminated = "false"
        radio.disabled = false
        parent.classList.remove("line-through")
        parent.querySelector("[data-elimination-choice-target='closeIcon']")?.classList.remove("hidden")
        parent.querySelector("[data-elimination-choice-target='undoIcon']")?.classList.add("hidden")
      }
    })
  }
}
