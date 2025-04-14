import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["checkbox", "text"]

  connect(){
    console.log("conectada", this.textTarget)
  }

  toggleHighlight(){
    if (!this.checkboxTarget.checked) {
      this.removeHighlights()
    }
  }

  highlightText() {
    if (!this.checkboxTarget.checked) return;

    const selection = window.getSelection()

    if (!selection.isCollapsed) {
      const range = selection.getRangeAt(0)
      const selectedNode = range.commonAncestorContainer

      if (this.textTarget.contains(selectedNode.nodeType === 3 ? selectedNode.parentNode : selectedNode)) {
        const mark = document.createElement("mark")
        mark.textContent = selection.toString()

        range.deleteContents()
        range.insertNode(mark)
        selection.removeAllRanges()
      }
    }
  }

  removeHighlights() {
    const marks = this.textTarget.querySelectorAll("mark")
    marks.forEach(mark => {
      const textNode = document.createTextNode(mark.textContent)
      mark.replaceWith(textNode)
    })
  }
}
