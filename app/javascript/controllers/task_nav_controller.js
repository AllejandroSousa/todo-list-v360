import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  prev(event) {
    if (event) event.preventDefault()
    this.navigate(event, "prev")
  }

  next(event) {
    if (event) event.preventDefault()
    this.navigate(event, "next")
  }

  navigate(event, direction) {
    const btn = event.currentTarget
    const taskId = btn.dataset.taskId
    
    // Find the current task row in the DOM
    const currentTaskEl = document.getElementById(`task_${taskId}`)
    if (!currentTaskEl) return

    // Find the link inside the previous/next sibling
    let targetTaskEl
    if (direction === "prev") {
      targetTaskEl = currentTaskEl.previousElementSibling
    } else {
      targetTaskEl = currentTaskEl.nextElementSibling
    }

    if (targetTaskEl) {
      // Find the element that opens the detail modal
      const detailLink = targetTaskEl.querySelector("[data-action='click->modal#openDetail']")
      if (detailLink) {
        detailLink.click()
      }
    }
  }
}
