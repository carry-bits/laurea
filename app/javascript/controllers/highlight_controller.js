import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["checkbox", "content"]

  highlightSelection() {
    if (!this.checkboxTarget.checked) return;

    const selection = window.getSelection()

    if (selection.rangeCount === 0 || selection.isCollapsed) return

    const range = selection.getRangeAt(0)

    if (
      !this.contentTarget.contains(range.startContainer) ||
      !this.contentTarget.contains(range.endContainer)
    ) {
      return
    }

    this.applyHighlight(range)
    selection.removeAllRanges()
  }

  applyHighlight(range) {
    const { startContainer, endContainer } = range

    if (
      startContainer === endContainer &&
      startContainer.nodeType === Node.TEXT_NODE
    ) {
      const mark = document.createElement("mark")

      const fragment = range.extractContents()
      mark.appendChild(fragment)
      range.insertNode(mark)
      return
    }

    const selectionTree = document.createTreeWalker(
      range.commonAncestorContainer,
      NodeFilter.SHOW_TEXT,
      {
        acceptNode: (node) => {
          const nodeRange = document.createRange()
          nodeRange.selectNodeContents(node)
          return range.intersectsNode(node)
            ? NodeFilter.FILTER_ACCEPT
            : NodeFilter.FILTER_REJECT
        }
      }
    )

    const textNodes = []
    while (selectionTree.nextNode()) {
      textNodes.push(selectionTree.currentNode)
    }

    textNodes.forEach((node) => {
      const mark = document.createElement("mark")

      const nodeRange = document.createRange()
      nodeRange.selectNodeContents(node)

      if (node === startContainer) {
        nodeRange.setStart(node, range.startOffset)
      }
      if (node === endContainer) {
        nodeRange.setEnd(node, range.endOffset)
      }

      const highlighted = nodeRange.extractContents()
      mark.appendChild(highlighted)
      nodeRange.insertNode(mark)
    })
  }

  removeHighlightIfUnchecked() {
    if (!this.checkboxTarget.checked) {
      const marks = this.contentTarget.querySelectorAll("mark")

      marks.forEach((mark) => {
        const fragment = document.createDocumentFragment()
        while (mark.firstChild) {
          fragment.appendChild(mark.firstChild)
        }
        mark.replaceWith(fragment)
      })
    }
  }

}
