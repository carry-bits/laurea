import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["text"]
  connect() {
  }

  highlightText(){
    const selection = window.getSelection()
    console.log(selection.toString())

    if (!selection.isCollapsed) {
      const range = selection.getRangeAt(0)

      const mark = document.createElement("mark")
      mark.textContent = selection.toString()

      range.deleteContents()
      range.insertNode(mark)

      selection.removeAllRanges()
    }
  }
}

