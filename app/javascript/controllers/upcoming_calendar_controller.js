import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr"

export default class extends Controller {
  connect() {
    this.fp = flatpickr(this.element, {
      minDate: "today",
      onChange: (selectedDates, dateStr) => {
        if (dateStr) {
          window.location.href = `/upcoming?start_date=${dateStr}`
        }
      }
    })
  }
  
  disconnect() {
    if (this.fp) {
      this.fp.destroy()
    }
  }
}
