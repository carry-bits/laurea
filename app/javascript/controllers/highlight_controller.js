import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["content"]

  highlightSelection(event) {
    const selection = window.getSelection()

    if (selection.rangeCount === 0 || selection.isCollapsed) return

    const range = selection.getRangeAt(0)
    this.applyHighlight(range)

    selection.removeAllRanges()
  }

  applyHighlight(range) {
    const { startContainer, endContainer } = range

    // Caso simples: a seleção está inteiramente dentro de um só nó de texto
    if (
      startContainer === endContainer &&
      startContainer.nodeType === Node.TEXT_NODE
    ) {
      const mark = document.createElement("mark")
      mark.style.backgroundColor = "yellow"

      const fragment = range.extractContents()
      mark.appendChild(fragment)
      range.insertNode(mark)
      return
    }

    // Caso mais complexo: múltiplos nós
    const walker = document.createTreeWalker(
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
    while (walker.nextNode()) {
      textNodes.push(walker.currentNode)
    }

    textNodes.forEach((node) => {
      const mark = document.createElement("mark")
      mark.style.backgroundColor = "yellow"

      const nodeRange = document.createRange()
      nodeRange.selectNodeContents(node)

      // Ajusta o início e fim se for o primeiro ou último nó selecionado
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

  removeHighlightIfUnchecked(event) {
    const selection = window.getSelection()

    if (selection.rangeCount > 0) {
      const range = selection.getRangeAt(0)
      const ancestor = range.commonAncestorContainer
      const mark = ancestor.querySelector?.("mark")

      if (mark) {
        const parent = mark.parentNode
        while (mark.firstChild) parent.insertBefore(mark.firstChild, mark)
        parent.removeChild(mark)
      }
    }
  }

  prepareToRemoveHighlight(event) {
    const selection = window.getSelection();
    if (selection.rangeCount > 0) {
      this.savedRange = selection.getRangeAt(0).cloneRange();
    }
  }
  // falta remover a seleção
}
