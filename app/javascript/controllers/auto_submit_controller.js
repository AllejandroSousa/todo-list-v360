import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  submit() {
    const submitBtn = this.element.querySelector("input[type='submit'], button[type='submit']")
    if (submitBtn) {
      submitBtn.click()
    } else {
      this.element.submit()
    }
  }
}
