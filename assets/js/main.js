(function () {
  "use strict";

  var header = document.querySelector(".site-header");
  var navToggle = document.querySelector(".nav__toggle");
  var navList = document.querySelector(".nav__list");
  var waBase = "https://wa.me/919898223383?text=";
  var splash = document.getElementById("logo-splash");
  var splashDuration = 3200;
  var langSwitch = document.getElementById("lang-switch");
  var LANG_KEY = "nps_lang";
  var translations = {
    en: {
      "nav.home": "Home",
      "nav.about": "About",
      "nav.products": "Products",
      "nav.clients": "Clients",
      "nav.faq": "FAQ",
      "nav.contact": "Contact",
      "nav.create_account": "Create account",
      "nav.sign_in": "Sign in",
      "nav.admin": "Admin",
      "nav.my_account": "My account",
      "nav.logout": "Logout",
      "nav.enquire_now": "Enquire Now",
      "controls.language": "Language",
      "lang.english": "English",
      "lang.hindi": "Hindi",
      "lang.gujarati": "Gujarati",
      "footer.tagline": "Without-cylinder pouch printing and full packaging support for brands that need quality, speed, and fair pricing.",
      "footer.quick_links": "Quick links",
      "footer.contact": "Contact",
      "footer.rights": "© 2026 National Print Solution. All rights reserved.",
      "home.crumb": "Home",
      "home.title": "Digital packaging printing",
      "home.desc": "Without-cylinder pouch printing, mono cartons, labels, HDPE and BOPP bags - fast turnaround, consistent colour, premium finishes.",
      "home.browse": "Browse products",
      "home.contact": "Contact",
      "home.why": "Why National Print Solution",
      "home.quality": "Quality, speed, flexibility",
      "home.subtitle": "Place an order from your account and track processing, printing, dispatch, and delivery.",
      "home.low_moq": "Low MOQ",
      "home.low_moq_desc": "Smaller runs without heavy cylinder costs.",
      "home.sharp_artwork": "Sharp artwork",
      "home.sharp_artwork_desc": "Crisp digital output with consistent colour.",
      "home.fast_timelines": "Fast timelines",
      "home.fast_timelines_desc": "Reliable production planning and updates."
    },
    hi: {
      "nav.home": "होम",
      "nav.about": "हमारे बारे में",
      "nav.products": "उत्पाद",
      "nav.clients": "क्लाइंट्स",
      "nav.faq": "सवाल",
      "nav.contact": "संपर्क",
      "nav.create_account": "खाता बनाएं",
      "nav.sign_in": "साइन इन",
      "nav.admin": "एडमिन",
      "nav.my_account": "मेरा खाता",
      "nav.logout": "लॉगआउट",
      "nav.enquire_now": "अभी पूछताछ करें",
      "controls.language": "भाषा",
      "lang.english": "अंग्रेज़ी",
      "lang.hindi": "हिन्दी",
      "lang.gujarati": "गुजराती",
      "footer.tagline": "बिना सिलेंडर पाउच प्रिंटिंग और पैकेजिंग सपोर्ट, उन ब्रांड्स के लिए जिन्हें गुणवत्ता, गति और उचित कीमत चाहिए।",
      "footer.quick_links": "क्विक लिंक्स",
      "footer.contact": "संपर्क",
      "footer.rights": "© 2026 नेशनल प्रिंट सॉल्यूशन। सर्वाधिकार सुरक्षित।",
      "home.crumb": "होम",
      "home.title": "डिजिटल पैकेजिंग प्रिंटिंग",
      "home.desc": "बिना सिलेंडर पाउच प्रिंटिंग, मोनो कार्टन, लेबल, HDPE और BOPP बैग - तेज डिलीवरी, एकसमान रंग, प्रीमियम फिनिश।",
      "home.browse": "उत्पाद देखें",
      "home.contact": "संपर्क करें",
      "home.why": "नेशनल प्रिंट सॉल्यूशन क्यों",
      "home.quality": "गुणवत्ता, गति, लचीलापन",
      "home.subtitle": "अपने अकाउंट से ऑर्डर करें और प्रोसेसिंग, प्रिंटिंग, डिस्पैच और डिलीवरी ट्रैक करें।",
      "home.low_moq": "कम MOQ",
      "home.low_moq_desc": "भारी सिलेंडर लागत के बिना छोटे रन।",
      "home.sharp_artwork": "शार्प आर्टवर्क",
      "home.sharp_artwork_desc": "एकसमान रंग के साथ स्पष्ट डिजिटल आउटपुट।",
      "home.fast_timelines": "तेज टाइमलाइन",
      "home.fast_timelines_desc": "विश्वसनीय उत्पादन योजना और अपडेट।"
    },
    gu: {
      "nav.home": "હોમ",
      "nav.about": "અમારા વિશે",
      "nav.products": "પ્રોડક્ટ્સ",
      "nav.clients": "ક્લાયન્ટ્સ",
      "nav.faq": "પ્રશ્નો",
      "nav.contact": "સંપર્ક",
      "nav.create_account": "એકાઉન્ટ બનાવો",
      "nav.sign_in": "સાઇન ઇન",
      "nav.admin": "એડમિન",
      "nav.my_account": "મારું એકાઉન્ટ",
      "nav.logout": "લોગઆઉટ",
      "nav.enquire_now": "હમણાં પૂછપરછ કરો",
      "controls.language": "ભાષા",
      "lang.english": "અંગ્રેજી",
      "lang.hindi": "હિન્દી",
      "lang.gujarati": "ગુજરાતી",
      "footer.tagline": "સિલિન્ડર વગરની પાઉચ પ્રિન્ટિંગ અને પેકેજિંગ સપોર્ટ, ગુણવત્તા, ઝડપ અને યોગ્ય કિંમતો ઇચ્છતા બ્રાન્ડ્સ માટે.",
      "footer.quick_links": "ઝડપી લિંક્સ",
      "footer.contact": "સંપર્ક",
      "footer.rights": "© 2026 નેશનલ પ્રિન્ટ સોલ્યુશન. સર્વહક્ક સુરક્ષિત.",
      "home.crumb": "હોમ",
      "home.title": "ડિજિટલ પેકેજિંગ પ્રિન્ટિંગ",
      "home.desc": "સિલિન્ડર વગરની પાઉચ પ્રિન્ટિંગ, મોનો કાર્ટન, લેબલ, HDPE અને BOPP બેગ - ઝડપી ટર્નઅરાઉન્ડ, એકસરખો કલર, પ્રીમિયમ ફિનિશ.",
      "home.browse": "પ્રોડક્ટ્સ જુઓ",
      "home.contact": "સંપર્ક કરો",
      "home.why": "નેશનલ પ્રિન્ટ સોલ્યુશન કેમ",
      "home.quality": "ગુણવત્તા, ઝડપ, લવચીકતા",
      "home.subtitle": "તમારા એકાઉન્ટથી ઓર્ડર મૂકો અને પ્રોસેસિંગ, પ્રિન્ટિંગ, ડિસ્પેચ અને ડિલિવરી ટ્રેક કરો.",
      "home.low_moq": "ઓછું MOQ",
      "home.low_moq_desc": "મોટા સિલિન્ડર ખર્ચ વગર નાના રન.",
      "home.sharp_artwork": "શાર્પ આર્ટવર્ક",
      "home.sharp_artwork_desc": "સતત કલર સાથે ક્રિસ્પ ડિજિટલ આઉટપુટ.",
      "home.fast_timelines": "ઝડપી સમયરેખા",
      "home.fast_timelines_desc": "વિશ્વસનીય પ્રોડક્શન પ્લાનિંગ અને અપડેટ્સ."
    }
  };
  var textTranslations = {
    hi: {
      "Skip to content": "सामग्री पर जाएं",
      "About National Print Solution": "नेशनल प्रिंट सॉल्यूशन के बारे में",
      "We deliver packaging printing with flexible quantities, crisp output, and reliable production support.": "हम लचीली मात्रा, स्पष्ट गुणवत्ता और भरोसेमंद उत्पादन सहायता के साथ पैकेजिंग प्रिंटिंग प्रदान करते हैं।",
      "Our story": "हमारी कहानी",
      "Packaging that performs": "बेहतर प्रदर्शन वाली पैकेजिंग",
      "From agriculture to FMCG, we help teams launch products with shelf-ready packaging and dependable timelines.": "कृषि से FMCG तक, हम टीमों को शेल्फ-रेडी पैकेजिंग और भरोसेमंद समयसीमा के साथ उत्पाद लॉन्च करने में मदद करते हैं।",
      "Products & pouch formats": "उत्पाद और पाउच प्रकार",
      "Browse categories powered from the database.": "डेटाबेस से लोड की गई श्रेणियां देखें।",
      "What we offer": "हम क्या प्रदान करते हैं",
      "Product categories": "उत्पाद श्रेणियां",
      "Manage categories in Admin → Categories.": "श्रेणियां एडमिन → Categories में प्रबंधित करें।",
      "Get quote": "कोट प्राप्त करें",
      "Our clients": "हमारे क्लाइंट्स",
      "Loaded from the database.": "डेटाबेस से लोड किया गया।",
      "Trusted partners": "विश्वसनीय भागीदार",
      "Our Clients": "हमारे क्लाइंट्स",
      "Manage clients in Admin → Clients.": "क्लाइंट्स एडमिन → Clients में प्रबंधित करें।",
      "No clients added yet.": "अभी तक कोई क्लाइंट जोड़ा नहीं गया है।",
      "Frequently asked questions": "अक्सर पूछे जाने वाले प्रश्न",
      "Answers pulled from the database.": "उत्तर डेटाबेस से लोड किए गए हैं।",
      "Support": "सहायता",
      "Answers": "उत्तर",
      "Manage FAQs in the database.": "FAQ डेटाबेस में प्रबंधित करें।",
      "No FAQ entries available yet.": "अभी कोई FAQ उपलब्ध नहीं है।",
      "Contact us": "हमसे संपर्क करें",
      "Call, WhatsApp, or send a message.": "कॉल करें, व्हाट्सऐप करें या संदेश भेजें।",
      "Get in touch": "संपर्क करें",
      "Call / WhatsApp Now": "अभी कॉल / व्हाट्सऐप करें",
      "Address": "पता",
      "Phone": "फोन",
      "Email": "ईमेल",
      "Send a message": "संदेश भेजें",
      "Name": "नाम",
      "Password": "पासवर्ड",
      "Message": "संदेश",
      "Submit enquiry": "पूछताछ भेजें",
      "Sign in": "साइन इन",
      "Sign in or create a new account.": "साइन इन करें या नया खाता बनाएं।",
      "Continue": "जारी रखें",
      "Create account": "खाता बनाएं",
      "Back to home": "होम पर वापस जाएं",
      "Already have an account?": "क्या आपका पहले से खाता है?",
      "My account": "मेरा खाता",
      "Place new order": "नया ऑर्डर करें",
      "My orders": "मेरे ऑर्डर",
      "Track processing, printing, dispatch, and delivery.": "प्रोसेसिंग, प्रिंटिंग, डिस्पैच और डिलीवरी ट्रैक करें।",
      "No orders yet.": "अभी कोई ऑर्डर नहीं है।",
      "Order": "ऑर्डर",
      "Status": "स्थिति",
      "Total": "कुल",
      "Created": "बनाया गया",
      "Place a new order": "नया ऑर्डर करें",
      "Add products and quantities. Admin will move it through processing/printing/dispatch.": "उत्पाद और मात्रा जोड़ें। एडमिन इसे प्रोसेसिंग/प्रिंटिंग/डिस्पैच में आगे बढ़ाएगा।",
      "Customer:": "ग्राहक:",
      "+ Add item": "+ आइटम जोड़ें",
      "Notes (optional)": "नोट्स (वैकल्पिक)",
      "Submit order": "ऑर्डर भेजें",
      "Product name": "उत्पाद नाम",
      "Qty": "मात्रा",
      "Unit price (optional)": "यूनिट कीमत (वैकल्पिक)",
      "Remove": "हटाएं",
      "No orders yet.": "अभी कोई ऑर्डर नहीं है।"
    },
    gu: {
      "Skip to content": "સામગ્રી પર જાઓ",
      "About National Print Solution": "નેશનલ પ્રિન્ટ સોલ્યુશન વિશે",
      "Products & pouch formats": "પ્રોડક્ટ્સ અને પાઉચ પ્રકારો",
      "Our clients": "અમારા ક્લાયન્ટ્સ",
      "Frequently asked questions": "વારંવાર પૂછાતા પ્રશ્નો",
      "Contact us": "અમારો સંપર્ક કરો",
      "Get in touch": "સંપર્કમાં રહો",
      "Address": "સરનામું",
      "Phone": "ફોન",
      "Email": "ઇમેઇલ",
      "Send a message": "સંદેશ મોકલો",
      "Name": "નામ",
      "Password": "પાસવર્ડ",
      "Message": "સંદેશ",
      "Submit enquiry": "પૂછપરછ મોકલો",
      "Sign in": "સાઇન ઇન",
      "Continue": "ચાલુ રાખો",
      "Create account": "એકાઉન્ટ બનાવો",
      "Back to home": "હોમ પર પાછા જાઓ",
      "Already have an account?": "પહેલેથી એકાઉન્ટ છે?",
      "My account": "મારું એકાઉન્ટ",
      "Place new order": "નવો ઓર્ડર કરો",
      "My orders": "મારા ઓર્ડર્સ",
      "Order": "ઓર્ડર",
      "Status": "સ્થિતિ",
      "Total": "કુલ",
      "Created": "તારીખ",
      "Place a new order": "નવો ઓર્ડર કરો",
      "+ Add item": "+ આઇટમ ઉમેરો",
      "Notes (optional)": "નોંધ (વૈકલ્પિક)",
      "Submit order": "ઓર્ડર મોકલો",
      "Product name": "પ્રોડક્ટ નામ",
      "Qty": "જથ્થો",
      "Unit price (optional)": "યુનિટ ભાવ (વૈકલ્પિક)",
      "Remove": "દૂર કરો",
      "Get quote": "ક્વોટ મેળવો"
    }
  };

  function translateLooseText(lang) {
    var dict = textTranslations[lang] || {};
    var walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT, null);
    var node;
    while ((node = walker.nextNode())) {
      var raw = node.nodeValue;
      if (!raw) continue;
      var trimmed = raw.trim();
      if (!trimmed) continue;
      if (dict[trimmed]) {
        node.nodeValue = raw.replace(trimmed, dict[trimmed]);
      }
    }
    var placeholders = {
      hi: {
        "Your name": "आपका नाम",
        "you@company.com": "you@company.com",
        "Min 8 characters": "कम से कम 8 अक्षर",
        "Pouch type, quantity, timeline…": "पाउच प्रकार, मात्रा, समयसीमा…",
        "Sizes, material, finishes, timeline...": "साइज़, मटीरियल, फिनिश, समयसीमा..."
      },
      gu: {
        "Your name": "તમારું નામ",
        "Min 8 characters": "ઓછામાં ઓછા 8 અક્ષરો",
        "Pouch type, quantity, timeline…": "પાઉચ પ્રકાર, જથ્થો, સમયરેખા…",
        "Sizes, material, finishes, timeline...": "સાઇઝ, મટિરિયલ, ફિનિશ, સમયરેખા..."
      }
    };
    var ph = placeholders[lang] || {};
    document.querySelectorAll("input[placeholder], textarea[placeholder]").forEach(function (el) {
      var p = el.getAttribute("placeholder");
      if (p && ph[p]) el.setAttribute("placeholder", ph[p]);
    });
  }

  function getLang() {
    var lang = "";
    try { lang = localStorage.getItem(LANG_KEY) || "en"; } catch (e) { lang = "en"; }
    return translations[lang] ? lang : "en";
  }

  function applyLanguage(lang) {
    var active = translations[lang] ? lang : "en";
    var dict = translations[active];
    document.documentElement.setAttribute("lang", active);
    document.documentElement.setAttribute("data-lang", active);
    document.querySelectorAll("[data-i18n]").forEach(function (el) {
      var key = el.getAttribute("data-i18n");
      if (!key) return;
      if (dict[key]) {
        el.textContent = dict[key];
      }
    });
    if (langSwitch) {
      langSwitch.value = active;
    }
    try { localStorage.setItem(LANG_KEY, active); } catch (e) {}
    translateLooseText(active);
  }

  function initSplash() {
    if (!splash) return;
    document.body.classList.add("splash-lock");
    var finished = false;
    function unlock() {
      if (finished) return;
      finished = true;
      document.body.classList.remove("splash-lock");
      splash.setAttribute("aria-hidden", "true");
      splash.setAttribute("inert", "");
      try {
        splash.remove();
      } catch (e) {
        splash.style.display = "none";
      }
    }
    splash.addEventListener(
      "animationend",
      function (ev) {
        if (ev.target !== splash) return;
        if (ev.animationName === "splashSequence" || ev.animationName === "splashReduced") {
          unlock();
        }
      },
      false
    );
    setTimeout(unlock, splashDuration + 500);
  }

  function onScroll() {
    if (!header) return;
    header.classList.toggle("is-scrolled", window.scrollY > 40);
  }

  function initUi() {
    window.addEventListener("scroll", onScroll, { passive: true });
    onScroll();
    initSplash();
    document.body.setAttribute("data-theme", "light");
    document.documentElement.setAttribute("data-theme", "light");
    applyLanguage(getLang());

    if (langSwitch) {
      langSwitch.addEventListener("change", function (e) {
        applyLanguage((e.target && e.target.value) || "en");
      });
    }

    if (navToggle && navList) {
      navToggle.addEventListener("click", function () {
        var open = navList.classList.toggle("is-open");
        navToggle.setAttribute("aria-expanded", open ? "true" : "false");
      });

      navList.querySelectorAll("a").forEach(function (a) {
        a.addEventListener("click", function () {
          navList.classList.remove("is-open");
          navToggle.setAttribute("aria-expanded", "false");
        });
      });
    }
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", initUi);
  } else {
    initUi();
  }

  document.querySelectorAll(".faq-item").forEach(function (item) {
    var trigger = item.querySelector(".faq-trigger");
    var panel = item.querySelector(".faq-panel");
    if (!trigger || !panel) return;

    trigger.addEventListener("click", function () {
      var isOpen = item.classList.contains("is-open");
      document.querySelectorAll(".faq-item.is-open").forEach(function (other) {
        if (other !== item) {
          other.classList.remove("is-open");
          var p = other.querySelector(".faq-panel");
          if (p) p.style.maxHeight = "0";
        }
      });
      if (isOpen) {
        item.classList.remove("is-open");
        panel.style.maxHeight = "0";
      } else {
        item.classList.add("is-open");
        panel.style.maxHeight = panel.scrollHeight + "px";
      }
    });
  });

  var form = document.querySelector("#contact-form");
  if (form) {
    form.addEventListener("submit", function (e) {
      e.preventDefault();
      var fd = new FormData(form);
      var name = (fd.get("name") || "").toString().trim();
      var email = (fd.get("email") || "").toString().trim();
      var phone = (fd.get("phone") || "").toString().trim();
      var message = (fd.get("message") || "").toString().trim();
      var note = form.querySelector(".form-note");
      if (!name || !email) {
        if (note) {
          note.textContent = "Please provide both name and email.";
          note.hidden = false;
        }
        return;
      }
      try {
        fetch("api/contact/create.php", {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({
            name: name,
            email: email,
            phone: phone,
            message: message,
            page: window.location.pathname.split("/").pop() || "contact.php",
          }),
        })
          .then(function (r) { return r.json(); })
          .then(function (data) {
            if (!data || data.ok !== true) {
              if (note) {
                note.textContent = (data && data.error) ? data.error : "We could not save your enquiry. Please try again.";
                note.hidden = false;
              }
              return;
            }
            if (note) {
              note.textContent = "Thank you. Your enquiry has been submitted successfully.";
              note.hidden = false;
              setTimeout(function () {
                note.hidden = true;
              }, 5000);
            }
            form.reset();
          })
          .catch(function () {
            if (note) {
              note.textContent = "Unable to submit right now. Please try again.";
              note.hidden = false;
            }
          });
      } catch (e2) {
        if (note) {
          note.textContent = "Unable to submit right now. Please try again.";
          note.hidden = false;
        }
      }
      var text =
        "Contact form — National Print Solution\nName: " +
        name +
        "\nEmail: " +
        email +
        "\nPhone: " +
        phone +
        "\nMessage: " +
        message;
      window.open(waBase + encodeURIComponent(text), "_blank", "noopener,noreferrer");
    });
  }

  var loginForm = document.getElementById("login-form");
  if (loginForm) {
    if (loginForm.dataset && loginForm.dataset.server === "1") {
      // When using the Python backend, allow normal form submission.
      // (No preventDefault; the server will validate and redirect.)
    } else {
    loginForm.addEventListener("submit", function (e) {
      e.preventDefault();
      var emailEl = loginForm.querySelector('[name="email"]');
      var passEl = loginForm.querySelector('[name="password"]');
      var err = loginForm.querySelector(".login-form__error");
      var email = emailEl ? emailEl.value.trim() : "";
      var password = passEl ? passEl.value : "";
      if (!email || password.length < 8) {
        if (err) err.textContent = "Use a valid email and a password of at least 8 characters.";
        return;
      }
      if (err) err.textContent = "";
      fetch("api/auth/login.php", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email: email, password: password }),
      })
        .then(function (r) { return r.json(); })
        .then(function (data) {
          if (!data || data.ok !== true) {
            if (err) err.textContent = (data && data.error) ? data.error : "Login failed.";
            return;
          }
          if (data.user && data.user.role === "admin") {
            window.location.href = "admin/";
          } else {
            window.location.href = "index.php";
          }
        })
        .catch(function () {
          if (err) err.textContent = "Login failed.";
        });
    });
    }
  }

  if ("IntersectionObserver" in window) {
    var revealEls = document.querySelectorAll(".reveal");
    var io = new IntersectionObserver(
      function (entries) {
        entries.forEach(function (entry) {
          if (entry.isIntersecting) {
            entry.target.classList.add("is-visible");
            io.unobserve(entry.target);
          }
        });
      },
      { rootMargin: "0px 0px -8% 0px", threshold: 0.08 }
    );
    revealEls.forEach(function (el) {
      io.observe(el);
    });
  } else {
    document.querySelectorAll(".reveal").forEach(function (el) {
      el.classList.add("is-visible");
    });
  }

})();
