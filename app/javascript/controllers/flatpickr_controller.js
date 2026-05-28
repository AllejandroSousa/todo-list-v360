import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr"

export default class extends Controller {
  connect() {
    this.fp = flatpickr(this.element, {
      minDate: "today",
      onChange: () => {
        // Trigger a 'change' event so that auto-submit controller can pick it up
        this.element.dispatchEvent(new Event("change", { bubbles: true }))
      }
    })
  }
  
  disconnect() {
    if (this.fp) {
      this.fp.destroy()
    }
  }
}
