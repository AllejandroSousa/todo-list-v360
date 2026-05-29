import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr"

const flatpickrLocales = {
  "pt-BR": {
    weekdays: {
      shorthand: ["Dom", "Seg", "Ter", "Qua", "Qui", "Sex", "Sáb"],
      longhand: ["Domingo", "Segunda-feira", "Terça-feira", "Quarta-feira", "Quinta-feira", "Sexta-feira", "Sábado"]
    },
    months: {
      shorthand: ["Jan", "Fev", "Mar", "Abr", "Mai", "Jun", "Jul", "Ago", "Set", "Out", "Nov", "Dez"],
      longhand: ["Janeiro", "Fevereiro", "Março", "Abril", "Maio", "Junho", "Julho", "Agosto", "Setembro", "Outubro", "Novembro", "Dezembro"]
    },
    firstDayOfWeek: 0
  },
  "es": {
    weekdays: {
      shorthand: ["Dom", "Lun", "Mar", "Mié", "Jue", "Vie", "Sáb"],
      longhand: ["Domingo", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sábado"]
    },
    months: {
      shorthand: ["Ene", "Feb", "Mar", "Abr", "May", "Jun", "Jul", "Ago", "Sep", "Oct", "Nov", "Dic"],
      longhand: ["Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"]
    },
    firstDayOfWeek: 1
  }
};

const staticLabels = {
  "pt-BR": {
    date: "Data",
    labels: "Etiquetas",
    labelCountSingle: "etiqueta",
    labelCountPlural: "etiquetas"
  },
  "es": {
    date: "Fecha",
    labels: "Etiquetas",
    labelCountSingle: "etiqueta",
    labelCountPlural: "etiquetas"
  },
  "en": {
    date: "Date",
    labels: "Labels",
    labelCountSingle: "label",
    labelCountPlural: "labels"
  }
};

// Connects to data-controller="task-form"
export default class extends Controller {
  static targets = [ 
    "actualDateInput", "dateInput", "dateLabel", "dateMenu", "calendarContainer", "dateButton", "dateIcon", "clearDateBtn",
    "shortcutTodayLabel", "shortcutTomorrowLabel", "shortcutNextWeekLabel",
    "priorityInput", "priorityIcon", "priorityMenu", 
    "projectLabel", "projectMenu", "projectIconContainer", "projectHiddenInput",
    "labelMenu", "labelBadge", "labelIcon"
  ]

  connect() {
    this.initFlatpickr()
    this.updateDateDisplay()
    this.updatePriorityDisplay()
    this.updateLabels()
    
    if (this.hasProjectHiddenInputTarget && this.projectHiddenInputTarget.value) {
      const btn = this.element.querySelector(`[data-project-id="${this.projectHiddenInputTarget.value}"]`)
      if (btn) this.updateProjectDisplay(btn.dataset.projectName, true)
    }
  }

  // --- Date Handling ---
  initFlatpickr() {
    const locale = document.documentElement.lang || "pt-BR";
    const fpLocale = flatpickrLocales[locale] || {};

    this.fp = flatpickr(this.dateInputTarget, {
      inline: true,
      minDate: "today",
      locale: fpLocale,
      appendTo: this.calendarContainerTarget,
      onChange: (selectedDates, dateStr, instance) => {
        this.actualDateInputTarget.value = dateStr
        this.updateDateDisplay()
        if (this.hasDateMenuTarget) {
          this.dateMenuTarget.classList.add("hidden")
        }
      }
    })
    
    // Set initial date from hidden field if present
    if (this.actualDateInputTarget.value) {
      this.fp.setDate(this.actualDateInputTarget.value, false)
    }
    
    const today = new Date()
    const tomorrow = new Date(today)
    tomorrow.setDate(tomorrow.getDate() + 1)
    const nextWeek = new Date(today)
    nextWeek.setDate(nextWeek.getDate() + 7)
    
    if (this.hasShortcutTodayLabelTarget) this.shortcutTodayLabelTarget.textContent = today.toLocaleDateString(locale, { weekday: 'short' })
    if (this.hasShortcutTomorrowLabelTarget) this.shortcutTomorrowLabelTarget.textContent = tomorrow.toLocaleDateString(locale, { weekday: 'short' })
    if (this.hasShortcutNextWeekLabelTarget) this.shortcutNextWeekLabelTarget.textContent = nextWeek.toLocaleDateString(locale, { weekday: 'short', month: 'short', day: 'numeric' })
  }

  toggleDateMenu(e) {
    if (e) e.preventDefault()
    if (this.hasDateMenuTarget) this.dateMenuTarget.classList.toggle("hidden")
    if (this.hasPriorityMenuTarget) this.priorityMenuTarget.classList.add("hidden")
    if (this.hasProjectMenuTarget) this.projectMenuTarget.classList.add("hidden")
  }

  setDateShortcut(e) {
    const shortcut = e.currentTarget.dataset.shortcut
    const date = new Date()
    
    if (shortcut === 'tomorrow') {
      date.setDate(date.getDate() + 1)
    } else if (shortcut === 'weekend') {
      const day = date.getDay()
      const diff = date.getDate() - day + (day === 0 ? -6 : 6)
      date.setDate(diff)
    } else if (shortcut === 'next_week') {
      const day = date.getDay()
      const diff = date.getDate() - day + (day === 0 ? -6 : 8)
      date.setDate(diff)
    }
    
    if (this.fp) this.fp.setDate(date, true)
  }

  clearDate(e) {
    if (e) {
      e.preventDefault()
      e.stopPropagation()
    }
    if (this.fp) this.fp.clear()
    this.actualDateInputTarget.value = ""
    this.updateDateDisplay()
  }

  updateDateDisplay() {
    const locale = document.documentElement.lang || "pt-BR";
    const labels = staticLabels[locale] || staticLabels["pt-BR"];
    const dateStr = this.actualDateInputTarget.value
    if (dateStr) {
      const date = new Date(dateStr + "T12:00:00")
      const formatted = date.toLocaleDateString(locale, { month: 'short', day: 'numeric' })
      this.dateLabelTarget.textContent = formatted
      
      // Active State Styles
      this.dateLabelTarget.classList.add("text-[#E34432]", "font-bold")
      this.dateLabelTarget.classList.remove("text-gray-500", "font-medium")
      this.dateIconTarget.classList.add("text-[#E34432]")
      
      if (this.hasClearDateBtnTarget) this.clearDateBtnTarget.classList.remove("hidden")
    } else {
      this.dateLabelTarget.textContent = labels.date
      
      // Inactive State Styles
      this.dateLabelTarget.classList.remove("text-[#E34432]", "font-bold")
      this.dateLabelTarget.classList.add("text-gray-500", "font-medium")
      this.dateIconTarget.classList.remove("text-[#E34432]")
      
      if (this.hasClearDateBtnTarget) this.clearDateBtnTarget.classList.add("hidden")
    }
  }

  // --- Priority Handling ---
  togglePriorityMenu(e) {
    if (e) e.preventDefault()
    if (this.hasPriorityMenuTarget) this.priorityMenuTarget.classList.toggle("hidden")
    if (this.hasDateMenuTarget) this.dateMenuTarget.classList.add("hidden")
    if (this.hasProjectMenuTarget) this.projectMenuTarget.classList.add("hidden")
  }

  selectPriority(e) {
    const priority = e.currentTarget.dataset.priority
    this.priorityInputTarget.value = priority
    this.updatePriorityDisplay()
    if (this.hasPriorityMenuTarget) this.priorityMenuTarget.classList.add("hidden")
  }

  updatePriorityDisplay() {
    const priority = parseInt(this.priorityInputTarget.value) || 4
    this.priorityIconTarget.classList.remove("text-[#E34432]", "text-[#F29F05]", "text-[#246FE0]", "text-gray-400")
    
    switch(priority) {
      case 1:
        this.priorityIconTarget.classList.add("text-[#E34432]")
        break
      case 2:
        this.priorityIconTarget.classList.add("text-[#F29F05]")
        break
      case 3:
        this.priorityIconTarget.classList.add("text-[#246FE0]")
        break
      case 4:
      default:
        this.priorityIconTarget.classList.add("text-gray-400")
        break
    }
  }

  // --- Label Menu ---
  toggleLabelMenu(e) {
    if (e) e.preventDefault()
    if (this.hasLabelMenuTarget) this.labelMenuTarget.classList.toggle("hidden")
    if (this.hasDateMenuTarget) this.dateMenuTarget.classList.add("hidden")
    if (this.hasPriorityMenuTarget) this.priorityMenuTarget.classList.add("hidden")
    if (this.hasProjectMenuTarget) this.projectMenuTarget.classList.add("hidden")
  }

  updateLabels(e) {
    // When checkboxes change, we can update the badge to show count if > 0
    if (this.hasLabelBadgeTarget) {
      const locale = document.documentElement.lang || "pt-BR";
      const labels = staticLabels[locale] || staticLabels["pt-BR"];
      const checkedBoxes = Array.from(this.labelMenuTarget.querySelectorAll('input[type="checkbox"]:checked'))
      const count = checkedBoxes.length
      
      if (count > 0) {
        const word = count > 1 ? labels.labelCountPlural : labels.labelCountSingle;
        this.labelBadgeTarget.textContent = `${count} ${word}`
        this.labelBadgeTarget.classList.add("text-[#dc4c3e]", "font-bold")
        this.labelBadgeTarget.classList.remove("text-gray-500", "font-medium")
        if (this.hasLabelIconTarget) this.labelIconTarget.classList.replace("text-gray-400", "text-[#dc4c3e]")
      } else {
        this.labelBadgeTarget.textContent = labels.labels
        this.labelBadgeTarget.classList.remove("text-[#dc4c3e]", "font-bold")
        this.labelBadgeTarget.classList.add("text-gray-500", "font-medium")
        if (this.hasLabelIconTarget) this.labelIconTarget.classList.replace("text-[#dc4c3e]", "text-gray-400")
      }
    }
  }

  // --- Project Menu ---
  toggleProjectMenu(e) {
    if (e) e.preventDefault()
    if (this.hasProjectMenuTarget) this.projectMenuTarget.classList.toggle("hidden")
    if (this.hasDateMenuTarget) this.dateMenuTarget.classList.add("hidden")
    if (this.hasPriorityMenuTarget) this.priorityMenuTarget.classList.add("hidden")
  }

  selectProject(e) {
    const projectId = e.currentTarget.dataset.projectId
    const projectName = e.currentTarget.dataset.projectName
    
    if (this.hasProjectHiddenInputTarget) {
      this.projectHiddenInputTarget.value = projectId
    }
    
    this.updateProjectDisplay(projectName, projectId !== "")
    
    if (this.hasProjectMenuTarget) {
      this.projectMenuTarget.classList.add("hidden")
    }
  }

  updateProjectDisplay(name, isCustomProject) {
    if (this.hasProjectLabelTarget) {
      this.projectLabelTarget.textContent = name
    }
    
    if (this.hasProjectIconContainerTarget) {
      if (isCustomProject) {
        // Render # icon for custom projects
        this.projectIconContainerTarget.innerHTML = `<svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M7 20l4-16m2 16l4-16M6 9h14M4 15h14"></path></svg>`
      } else {
        // Render Inbox icon
        this.projectIconContainerTarget.innerHTML = `<svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4"></path></svg>`
      }
    }
  }

  closeMenu(e) {
    if (this.hasPriorityMenuTarget && !this.element.contains(e.target)) {
      this.priorityMenuTarget.classList.add("hidden")
    }
    if (this.hasProjectMenuTarget && !this.element.contains(e.target)) {
      this.projectMenuTarget.classList.add("hidden")
    }
    if (this.hasDateMenuTarget && !this.element.contains(e.target)) {
      this.dateMenuTarget.classList.add("hidden")
    }
    if (this.hasLabelMenuTarget && !this.element.contains(e.target)) {
      this.labelMenuTarget.classList.add("hidden")
    }
  }
}
