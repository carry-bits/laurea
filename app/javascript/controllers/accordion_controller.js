import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="accordion"
export default class extends Controller {
  static targets = ["sectionHeader", "sectionContent", "sectionIcon"]

  toggleSection(event) {
    const header = event.currentTarget
    const index = this.sectionHeaderTargets.findIndex((el) => el.contains(header))
  
    const content = this.sectionContentTargets[index]
    const icon = this.sectionIconTargets[index]
  console.log("content", content)
    const isOpen = content.style.maxHeight && content.style.maxHeight !== "0px"

    icon.classList.toggle("rotate-180")
    if (isOpen) {
      content.style.maxHeight = content.scrollHeight + "px" 
      void content.offsetHeight
      content.style.maxHeight = "0px"
  
      content.addEventListener("transitionend", () => {
        content.classList.add("hidden")
      }, { once: true })
    } else {
      content.classList.remove("hidden")
      content.style.maxHeight = content.scrollHeight + "px"
    }
  }
}
