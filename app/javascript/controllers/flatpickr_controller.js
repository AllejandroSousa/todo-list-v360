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
    firstDayOfWeek: 0,
    rangeSeparator: " até ",
    weekAbbreviation: "Sem",
    scrollTitle: "Role para aumentar",
    toggleTitle: "Clique para alternar",
    yearAriaLabel: "Ano"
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
    firstDayOfWeek: 1,
    rangeSeparator: " a ",
    weekAbbreviation: "Sem",
    scrollTitle: "Desplace para aumentar",
    toggleTitle: "Haga clic para cambiar",
    yearAriaLabel: "Año"
  }
};

export default class extends Controller {
  connect() {
    const locale = document.documentElement.lang || "pt-BR";
    const fpLocale = flatpickrLocales[locale] || {};

    this.fp = flatpickr(this.element, {
      minDate: "today",
      locale: fpLocale,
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
