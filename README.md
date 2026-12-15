# Vacbusiness-grobal
Vacbusiness-grobal-soko laki dunia na matangazo 
<!DOCTYPE html>
<html lang="sw">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Vacbusiness Global — Soko la Dunia & Boost</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-100 text-slate-900 pb-24">

  <!-- Top Header -->
  <header class="sticky top-0 z-30 bg-white border-b border-slate-200 px-3 py-2.5 flex items-center justify-between gap-2">
    <div class="flex items-center gap-2.5 min-w-0">
      <div class="w-9 h-9 rounded-full bg-emerald-700 text-white font-bold flex items-center justify-center shrink-0 text-sm">
        VB
      </div>
      <div class="truncate">
        <div class="font-bold text-sm leading-tight text-slate-900 truncate">Vacbusiness</div>
        <div class="text-[11px] text-slate-500 truncate">Soko la Dunia &amp; Boost</div>
      </div>
    </div>

    <div class="flex items-center gap-1.5 shrink-0">
      <select id="regionSelect" aria-label="Eneo" class="text-xs border border-slate-300 rounded-lg px-2 py-1.5 bg-white text-slate-700">
        <option value="Dunia Yote">Dunia Yote</option>
        <option value="Tanzania">Tanzania</option>
        <option value="Kenya">Kenya</option>
        <option value="Uganda">Uganda</option>
        <option value="Kimataifa">Kimataifa</option>
      </select>

      <button id="langBtn" type="button" onclick="toggleLang()" class="text-xs font-semibold bg-slate-900 text-white px-2.5 py-1.5 rounded-lg">
        EN
      </button>

      <button type="button" onclick="openMsgModal()" class="text-xs font-medium border border-slate-300 bg-white px-2.5 py-1.5 rounded-lg flex items-center gap-1">
        <span>Ujumbe</span>
        <span class="w-1.5 h-1.5 rounded-full bg-rose-500 inline-block"></span>
      </button>

      <button type="button" onclick="openPostModal()" class="text-xs font-semibold bg-emerald-700 text-white px-2.5 py-1.5 rounded-lg">
        + Tangaza
      </button>
    </div>
  </header>

  <!-- Main Content -->
  <main class="max-w-xl mx-auto px-3 pt-3 space-y-4">

    <!-- Hero / Search Card -->
    <section class="bg-slate-950 text-white rounded-2xl p-4 shadow-sm space-y-3">
      <div class="inline-block bg-slate-800 text-amber-300 text-[11px] font-medium px-2.5 py-1 rounded-full">
        ★ Featured Boost • Nchi Zote • Sarafu Papo Hapo
      </div>

      <h1 id="heroTitle" class="text-xl font-extrabold leading-snug">
        Matangazo ya Biashara Zote Duniani
      </h1>

      <div class="flex flex-wrap items-center gap-2">
        <button type="button" onclick="openBoostModal()" class="bg-amber-400 hover:bg-amber-300 text-slate-950 font-bold text-xs px-3.5 py-2 rounded-xl">
          Boost Tangazo
        </button>
        <button type="button" onclick="resetFilters()" class="text-xs text-slate-300 hover:text-white px-2 py-1.5">
          Onyesha Dunia Yote
        </button>
      </div>

      <form onsubmit="handleSearch(event)" class="bg-slate-900 border border-slate-700 rounded-xl p-1.5 flex items-center gap-1.5">
        <input
          id="searchInput"
          type="text"
          placeholder="Tafuta bidhaa, gari, nyumba, r"
          class="w-full bg-transparent text-xs text-white placeholder-slate-400 px-2.5 py-2 focus:outline-none"
        />
        <button type="submit" class="bg-emerald-600 hover:bg-emerald-500 text-white font-semibold text-xs px-3.5 py-2 rounded-lg shrink-0">
          Tafuta
        </button>
      </form>
    </section>

    <!-- Category Pills -->
    <section id="categoryBar" class="flex items-center gap-2 overflow-x-auto pb-1">
      <button type="button" data-cat="Zote" onclick="selectCategory('Zote')" class="cat-btn text-xs font-semibold px-3.5 py-1.5 rounded-full bg-emerald-700 text-white shrink-0">
        Zote
      </button>
      <button type="button" data-cat="Magari & Usafiri" onclick="selectCategory('Magari & Usafiri')" class="cat-btn text-xs font-medium px-3.5 py-1.5 rounded-full bg-white text-slate-700 border border-slate-200 shrink-0">
        Magari &amp; Usafiri
      </button>
      <button type="button" data-cat="Nyumba & Viwanja" onclick="selectCategory('Nyumba & Viwanja')" class="cat-btn text-xs font-medium px-3.5 py-1.5 rounded-full bg-white text-slate-700 border border-slate-200 shrink-0">
        Nyumba &amp; Viwanja
      </button>
      <button type="button" data-cat="Biashara & Huduma" onclick="selectCategory('Biashara & Huduma')" class="cat-btn text-xs font-medium px-3.5 py-1.5 rounded-full bg-white text-slate-700 border border-slate-200 shrink-0">
        Biashara &amp; Huduma
      </button>
    </section>

    <!-- Listings Section -->
    <section class="space-y-3">
      <div class="flex items-center justify-between text-xs px-0.5">
        <span class="font-bold text-slate-800 flex items-center gap-1.5">
          <span>🌐</span>
          <span>Matangazo ya Dunia</span>
        </span>
        <span id="listingCount" class="text-slate-500">6 matangazo</span>
      </div>

      <div id="listingsContainer" class="space-y-3"></div>
    </section>

    <!-- Info / Contact / Privacy Card -->
    <section id="infoSection" class="bg-white rounded-2xl border border-slate-200 p-4 space-y-2 text-xs text-slate-700">
      <div class="font-bold text-slate-900">Mawasiliano, Boost &amp; Faragha — Vacbusiness Global</div>
      <p>Simu / WhatsApp / Boost: <a href="https://wa.me/255671972398" target="_blank" rel="noopener" class="font-semibold text-emerald-700 underline">+255 671 972 398</a></p>
      <p class="text-slate-500 leading-relaxed">
        Sera ya Faragha: Tunaheshimu taarifa za watangazaji na wanunuzi. Mawasiliano ya moja kwa moja hufanyika kupitia namba rasmi ya Vacbusiness Global.
      </p>
    </section>

  </main>

  <!-- Bottom Navigation -->
  <nav class="fixed bottom-0 inset-x-0 z-30 bg-white border-t border-slate-200 px-2 py-1.5 grid grid-cols-5 text-[11px] text-slate-600">
    <button type="button" onclick="resetFilters()" class="flex flex-col items-center py-1 text-emerald-700 font-semibold">
      <span>Soko</span>
    </button>
    <button type="button" onclick="openBoostModal()" class="flex flex-col items-center py-1">
      <span>Duka &amp; Boost</span>
    </button>
    <button type="button" onclick="openPostModal()" class="flex flex-col items-center py-1">
      <span class="bg-emerald-700 text-white font-bold px-3 py-1 rounded-full">+ Tangaza</span>
    </button>
    <button type="button" onclick="openPlayInfo()" class="flex flex-col items-center py-1">
      <span>Play Store</span>
    </button>
    <button type="button" onclick="scrollToInfo()" class="flex flex-col items-center py-1">
      <span>Faragha</span>
    </button>
  </nav>

  <!-- Simple Modal -->
  <div id="modalBackdrop" class="hidden fixed inset-0 z-50 bg-black/60 items-center justify-center p-4">
    <div class="bg-white rounded-2xl max-w-md w-full p-4 space-y-3 shadow-xl">
      <div class="flex items-center justify-between">
        <h2 id="modalTitle" class="font-bold text-sm text-slate-900"></h2>
        <button type="button" onclick="closeModal()" class="text-xs font-bold text-slate-500 px-2 py-1">✕</button>
      </div>
      <div id="modalBody" class="text-xs text-slate-700 space-y-2.5"></div>
    </div>
  </div>

  <script>
    const WHATSAPP_NUMBER = "255671972398";
    const DISPLAY_PHONE = "+255 671 972 398";

    const ads = [
      {
        id: 1,
        title: "Toyota Land Cruiser Prado TX — Ready for Export / Local",
        category: "Magari & Usafiri",
        featured: true,
        location: "Dar es Salaam • Kariakoo Auto & Logistics",
        price: "Wasiliana kwa bei",
        image: "https://images.unsplash.com/photo-1519641471654-76ce0107ad1b?auto=format&fit=crop&w=900&q=80"
      },
      {
        id: 2,
        title: "Kiwanja & Nyumba ya Kisasa — Eneo Zuri la Biashara",
        category: "Nyumba & Viwanja",
        featured: false,
        location: "Dar es Salaam • Kimara & Mbezi",
        price: "Bei ya maelewano",
        image: "https://images.unsplash.com/photo-1568605114967-8130f3a36994?auto=format&fit=crop&w=900&q=80"
      },
      {
        id: 3,
        title: "Huduma ya Kusafirisha Mizigo Kimataifa & Ndani ya Nchi",
        category: "Magari & Usafiri",
        featured: false,
        location: "Dunia Yote • Cargo & Express",
        price: "Nafuu & Haraka",
        image: "https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?auto=format&fit=crop&w=900&q=80"
      },
      {
        id: 4,
        title: "Vifaa vya Elektroniki, Simu & Kompyuta za Jumla",
        category: "Biashara & Huduma",
        featured: false,
        location: "Dar es Salaam • Kariakoo",
        price: "Bei ya jumla na rejareja",
        image: "https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=900&q=80"
      },
      {
        id: 5,
        title: "Fremu za Biashara & Ofisi Zilizopo Barabarani",
        category: "Nyumba & Viwanja",
        featured: false,
        location: "Arusha & Dar es Salaam",
        price: "Kodi ya mwezi",
        image: "https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=900&q=80"
      },
      {
        id: 6,
        title: "Ushauri wa Biashara, Masoko & Boost ya Matangazo",
        category: "Biashara & Huduma",
        featured: false,
        location: "Dunia Yote • Online & Local",
        price: "Boost Papo Hapo",
        image: "https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=900&q=80"
      }
    ];

    let activeCategory = "Zote";
    let searchQuery = "";
    let isEn = false;

    function renderAds() {
      const container = document.getElementById("listingsContainer");
      const countEl = document.getElementById("listingCount");

      const filtered = ads.filter((item) => {
        const matchesCat = activeCategory === "Zote" || item.category === activeCategory;
        const q = searchQuery.trim().toLowerCase();
        const matchesSearch =
          !q ||
          item.title.toLowerCase().includes(q) ||
          item.category.toLowerCase().includes(q) ||
          item.location.toLowerCase().includes(q);
        return matchesCat && matchesSearch;
      });

      countEl.textContent = `${filtered.length} ${filtered.length === 1 ? "tangazo" : "matangazo"}`;

      if (filtered.length === 0) {
        container.innerHTML = `<div class="bg-white rounded-2xl p-6 text-center text-xs text-slate-500 border border-slate-200">Hakuna tangazo lililopatikana kwa utafutaji huo.</div>`;
        return;
      }

      container.innerHTML = filtered
        .map(
          (ad) => `
          <article class="bg-white rounded-2xl overflow-hidden border border-slate-200 shadow-xs">
            <div class="relative h-52 bg-slate-200">
              <img src="${ad.image}" alt="${ad.title}" class="w-full h-full object-cover" loading="lazy" />
              <span class="absolute top-3 left-3 bg-slate-900/80 text-white text-[11px] font-medium px-2.5 py-1 rounded-lg">
                ${ad.category}
              </span>
              ${
                ad.featured
                  ? `<span class="absolute top-3 right-3 bg-amber-400 text-slate-950 text-[11px] font-extrabold px-2.5 py-1 rounded-lg">
                      FEATURED
                    </span>`
                  : ""
              }
            </div>
            <div class="p-3.5 space-y-2">
              <h2 class="font-bold text-sm text-slate-900 leading-snug">${ad.title}</h2>
              <div class="flex items-center justify-between text-xs text-slate-500 pt-0.5">
                <span class="truncate">📍 ${ad.location}</span>
                <a href="https://wa.me/${WHATSAPP_NUMBER}?text=${encodeURIComponent("Habari Vacbusiness Global, nimeona tangazo: " + ad.title)}" target="_blank" rel="noopener" class="text-emerald-700 font-semibold shrink-0 ml-2">
                  WhatsApp →
                </a>
              </div>
            </div>
          </article>
        `
        )
        .join("");
    }

    function selectCategory(cat) {
      activeCategory = cat;
      document.querySelectorAll(".cat-btn").forEach((btn) => {
        const selected = btn.dataset.cat === cat;
        btn.className = selected
          ? "cat-btn text-xs font-semibold px-3.5 py-1.5 rounded-full bg-emerald-700 text-white shrink-0"
          : "cat-btn text-xs font-medium px-3.5 py-1.5 rounded-full bg-white text-slate-700 border border-slate-200 shrink-0";
      });
      renderAds();
    }

    function handleSearch(e) {
      e.preventDefault();
      searchQuery = document.getElementById("searchInput").value;
      renderAds();
    }

    function resetFilters() {
      activeCategory = "Zote";
      searchQuery = "";
      document.getElementById("searchInput").value = "";
      selectCategory("Zote");
      window.scrollTo({ top: 0, behavior: "smooth" });
    }

    function toggleLang() {
      isEn = !isEn;
      document.getElementById("langBtn").textContent = isEn ? "SW" : "EN";
      document.getElementById("heroTitle").textContent = isEn
        ? "Global Business Classifieds & Boost"
        : "Matangazo ya Biashara Zote Duniani";
    }

    function openModal(title, htmlContent) {
      document.getElementById("modalTitle").textContent = title;
      document.getElementById("modalBody").innerHTML = htmlContent;
      const backdrop = document.getElementById("modalBackdrop");
      backdrop.classList.remove("hidden");
      backdrop.classList.add("flex");
    }

    function closeModal() {
      const backdrop = document.getElementById("modalBackdrop");
      backdrop.classList.add("hidden");
      backdrop.classList.remove("flex");
    }

    function openBoostModal() {
      openModal(
        "Boost Tangazo — Vacbusiness Global",
        `
        <p>Weka tangazo lako juu (Featured) ili lionekane kwa wanunuzi wengi zaidi.</p>
        <p class="font-semibold text-slate-900">Namba ya Boost / Mawasiliano: ${DISPLAY_PHONE}</p>
        <a href="https://wa.me/${WHATSAPP_NUMBER}?text=${encodeURIComponent("Habari Vacbusiness Global, nahitaji ku-boost tangazo langu.")}" target="_blank" rel="noopener" class="inline-block bg-emerald-700 text-white font-semibold px-4 py-2 rounded-xl">
          Tuma Ujumbe WhatsApp
        </a>
        `
      );
    }

    function openPostModal() {
      openModal(
        "Chapisha Tangazo Jipya",
        `
        <p>Weka jina la bidhaa/huduma, bei, eneo, na picha kisha tuma moja kwa moja kwenda dawati la Vacbusiness Global.</p>
        <p class="font-semibold text-slate-900">Namba rasmi: ${DISPLAY_PHONE}</p>
        <a href="https://wa.me/${WHATSAPP_NUMBER}?text=${encodeURIComponent("Habari Vacbusiness Global, nataka kuchapisha tangazo jipya.")}" target="_blank" rel="noopener" class="inline-block bg-emerald-700 text-white font-semibold px-4 py-2 rounded-xl">
          Chapisha Kupitia WhatsApp
        </a>
        `
      );
    }

    function openMsgModal() {
      openModal(
        "Ujumbe & Usaidizi",
        `
        <p>Wasiliana nasi moja kwa moja kwa maswali ya matangazo, malipo ya Boost, au ushirikiano.</p>
        <p class="font-semibold text-slate-900">Simu / WhatsApp: ${DISPLAY_PHONE}</p>
        <a href="https://wa.me/${WHATSAPP_NUMBER}" target="_blank" rel="noopener" class="inline-block bg-emerald-700 text-white font-semibold px-4 py-2 rounded-xl">
          Fungua WhatsApp
        </a>
        `
      );
    }

    function openPlayInfo() {
      openModal(
        "Ufikiaji Kwenye Simu (Web & PWA)",
        `
        <p>Fungua ukurasa huu kwenye kivinjari cha simu yako (Chrome) kisha gonga <strong>Add to Home Screen</strong> ili uitumie kama app ya haraka.</p>
        <p class="text-slate-500">Mawasiliano: ${DISPLAY_PHONE}</p>
        `
      );
    }

    function scrollToInfo() {
      document.getElementById("infoSection").scrollIntoView({ behavior: "smooth" });
    }

    renderAds();
  </script>
</body>
</html>
