import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["checkbox", "text"]


  removeHighlightIfUnchecked(){
    if (!this.checkboxTarget.checked) {
      this.removeHighlight()
    }
  }

  highlightSelection() {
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

  removeHighlight() {
    const marks = this.textTarget.querySelectorAll("mark")
    marks.forEach(mark => {
      const textNode = document.createTextNode(mark.textContent)
      mark.replaceWith(textNode)
    })
  }
}
