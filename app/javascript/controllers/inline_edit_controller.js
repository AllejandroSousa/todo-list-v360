import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["display", "form", "titleInput"]

  edit() {
    this.displayTarget.classList.add("hidden")
    this.formTarget.classList.remove("hidden")
    if (this.hasTitleInputTarget) {
      // Put cursor at the end of the text
      const input = this.titleInputTarget
      input.focus()
      const length = input.value.length
      input.setSelectionRange(length, length)
    }
  }

  cancel() {
    this.formTarget.classList.add("hidden")
    this.displayTarget.classList.remove("hidden")
    // Reset form to its initial state
    if (this.hasFormTarget) {
      this.formTarget.querySelector("form").reset()
    }
  }

  submitOnEnter(event) {
    if (event.key === "Enter" && !event.shiftKey) {
      event.preventDefault()
      this.formTarget.querySelector("form").requestSubmit()
    }
  }
}
