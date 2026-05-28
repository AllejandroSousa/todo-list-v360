import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "card" ]

  connect() {
    // Garantir que o tema atual do usuário está aplicado no DOM ao conectar o controller
    const activeCard = this.cardTargets.find(card => card.classList.contains('border-red-500'))
    if (activeCard) {
      const themeName = activeCard.dataset.themeValue
      this.applyTheme(themeName)
    }
  }

  selectTheme(event) {
    const card = event.currentTarget
    const themeName = card.dataset.themeValue

    // 1. Atualizar visualmente as classes dos cards
    this.cardTargets.forEach(target => {
      if (target === card) {
        target.classList.add('border-red-500')
        target.classList.remove('border-gray-200')
        const circle = target.querySelector('.theme-circle')
        if (circle) {
          circle.classList.add('border-red-500')
          circle.classList.remove('border-gray-300')
        }
      } else {
        target.classList.remove('border-red-500')
        target.classList.add('border-gray-200')
        const circle = target.querySelector('.theme-circle')
        if (circle) {
          circle.classList.remove('border-red-500')
          circle.classList.add('border-gray-300')
        }
      }
    })

    // 2. Aplicar o tema no DOM instantaneamente
    this.applyTheme(themeName)

    // 3. Enviar ao backend usando o formulário oculto do Rails
    const themeInput = document.getElementById("theme_input")
    const themeSubmitBtn = document.getElementById("theme_submit_btn")
    if (themeInput && themeSubmitBtn) {
      themeInput.value = themeName
      themeSubmitBtn.click()
    }
  }

  applyTheme(themeName) {
    if (themeName === 'dark') {
      document.documentElement.classList.add('dark')
    } else if (themeName === 'light') {
      document.documentElement.classList.remove('dark')
    } else if (themeName === 'system') {
      if (window.matchMedia('(prefers-color-scheme: dark)').matches) {
        document.documentElement.classList.add('dark')
      } else {
        document.documentElement.classList.remove('dark')
      }
    }
  }
}
