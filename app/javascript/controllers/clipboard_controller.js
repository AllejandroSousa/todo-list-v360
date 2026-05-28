import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  copy(event) {
    event.preventDefault()
    const text = event.currentTarget.dataset.clipboardText
    if (text) {
      navigator.clipboard.writeText(text).then(() => {
        // Optional: show a toast
        const app = document.querySelector("[data-controller='toast']")
        if (app) {
          app.dispatchEvent(new CustomEvent("toast:show", { detail: { message: "Link copied to clipboard!" } }))
        }
      })
    }
  }
}
