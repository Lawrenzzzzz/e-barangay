document.addEventListener("DOMContentLoaded", () => {
  const sidebar = document.getElementById("ebSidebar") || document.querySelector(".eb-sidebar");
  const sidebarToggle = document.getElementById("ebSidebarToggle");
  if (sidebar && sidebarToggle) {
    let sidebarBackdrop = null;
    const closeSidebar = () => {
      sidebar.classList.remove("show");
      if (sidebarBackdrop) { sidebarBackdrop.remove(); sidebarBackdrop = null; }
    };
    const openSidebar = () => {
      sidebar.classList.add("show");
      if (!sidebarBackdrop) {
        sidebarBackdrop = document.createElement("div");
        sidebarBackdrop.className = "eb-sidebar-backdrop";
        sidebarBackdrop.addEventListener("click", closeSidebar);
        document.body.appendChild(sidebarBackdrop);
      }
    };
    sidebarToggle.addEventListener("click", (e) => {
      e.preventDefault();
      sidebar.classList.contains("show") ? closeSidebar() : openSidebar();
    });
    document.addEventListener("keydown", (e) => {
      if (e.key === "Escape") closeSidebar();
    });
  }

  const searchBox = document.querySelector(".search-box");
  const searchInput = searchBox ? searchBox.querySelector('input[name="q"]') : null;
  const residentsTable = document.querySelector(".residents-table");

  if (searchBox && searchInput && residentsTable) {
    const tbody = residentsTable.querySelector("tbody");
    const rows = Array.from(tbody.querySelectorAll("tr[data-search]"));
    const emptyRow = tbody.querySelector("tr[data-resident-empty]");
    const emptyCell = emptyRow ? emptyRow.querySelector("td") : null;

    const applyFilter = () => {
      const term = searchInput.value.trim().toLowerCase();
      let visibleCount = 0;

      rows.forEach((row) => {
        const matches = term === "" || (row.dataset.search || "").includes(term);
        row.style.display = matches ? "" : "none";
        if (matches) {
          visibleCount += 1;
        }
      });

      if (emptyRow && emptyCell) {
        if (term !== "") {
          emptyCell.textContent = "No residents match your search.";
          emptyRow.style.display = visibleCount === 0 ? "" : "none";
        } else {
          emptyCell.textContent = "No residents found.";
          emptyRow.style.display = rows.length === 0 ? "" : "none";
        }
      }
    };

    searchBox.addEventListener("submit", (event) => {
      event.preventDefault();
      applyFilter();
    });

    searchInput.addEventListener("input", applyFilter);
    searchInput.addEventListener("search", applyFilter);
    searchInput.addEventListener("keydown", (event) => {
      if (event.key === "Enter") {
        event.preventDefault();
        applyFilter();
      } else if (event.key === "Escape") {
        searchInput.value = "";
        applyFilter();
      }
    });

    applyFilter();
  }

  const addResidentModal = document.getElementById("addResidentModal");
  if (addResidentModal) {
    const addForm = document.getElementById("add-resident-form");
    const codeEl = document.getElementById("add-resident-code");
    const errorEl = document.getElementById("add-resident-error");
    const successEl = document.getElementById("add-resident-success");
    const submitBtn = document.getElementById("add-resident-submit");
    let submittingResident = false;
    let nextHouseholdNumber = "";
    const residentTypeInput = document.getElementById("ar-resident-type");
    const householdWrap = document.getElementById("ar-household-wrap");
    const householdInput = document.getElementById("ar-household");
    const csrfMeta = document.querySelector('meta[name="csrf-token"]');
    const csrf = csrfMeta ? csrfMeta.getAttribute("content") || "" : "";
    const parseBirthDate = (value) => {
      const raw = String(value || "").trim();
      const isoMatch = raw.match(/^(\d{4})-(\d{2})-(\d{2})$/);
      const legacyMatch = raw.match(/^(\d{1,2})[/\-.](\d{1,2})[/\-.](\d{4})$/);
      let year = 0;
      let month = 0;
      let day = 0;
      if (isoMatch) {
        year = parseInt(isoMatch[1], 10);
        month = parseInt(isoMatch[2], 10);
        day = parseInt(isoMatch[3], 10);
      } else if (legacyMatch) {
        month = parseInt(legacyMatch[1], 10);
        day = parseInt(legacyMatch[2], 10);
        year = parseInt(legacyMatch[3], 10);
      } else {
        return "";
      }
      const date = new Date(Date.UTC(year, month - 1, day));
      if (
        date.getUTCFullYear() !== year ||
        date.getUTCMonth() !== month - 1 ||
        date.getUTCDate() !== day ||
        year < 1900 ||
        date.getTime() > Date.now()
      ) {
        return "";
      }
      return (
        year +
        "-" +
        String(month).padStart(2, "0") +
        "-" +
        String(day).padStart(2, "0")
      );
    };

    const clearAlerts = () => {
      errorEl.classList.add("d-none");
      successEl.classList.add("d-none");
    };
    const showError = (message) => {
      successEl.classList.add("d-none");
      errorEl.textContent = message;
      errorEl.classList.remove("d-none");
    };

    function syncResidentType() {
      if (!residentTypeInput || !householdWrap || !householdInput) return;
      const type = residentTypeInput.value;
      if (type === "parent") {
        householdWrap.classList.remove("d-none");
        householdInput.disabled = false;
        householdInput.readOnly = true;
        householdInput.value = nextHouseholdNumber || householdInput.value;
      } else {
        householdWrap.classList.add("d-none");
        householdInput.value = "";
        householdInput.readOnly = true;
        householdInput.disabled = true;
      }
    }

    async function loadNextCode() {
      codeEl.textContent = "Loading\u2026";
      try {
        const response = await fetch(
          (window.EB_BASE || "") + "/api/residents?action=next-code",
          { headers: { Accept: "application/json" }, credentials: "same-origin" },
        );
        const data = await response.json();
        codeEl.textContent = data && data.ok ? data.resident_code : "Unavailable";
        nextHouseholdNumber = data && data.ok && data.household_number ? data.household_number : "";
        syncResidentType();
      } catch (error) {
        codeEl.textContent = "Unavailable";
        nextHouseholdNumber = "";
        syncResidentType();
      }
    }

    const openBtn = document.querySelector('[data-bs-target="#addResidentModal"]');
    let backdrop = null;

    function openModal() {
      clearAlerts();
      addForm.reset();
      nextHouseholdNumber = "";
      syncResidentType();
      addResidentModal.style.display = "block";
      addResidentModal.classList.add("show");
      addResidentModal.removeAttribute("aria-hidden");
      addResidentModal.setAttribute("aria-modal", "true");
      document.body.classList.add("modal-open");
      document.body.style.overflow = "hidden";
      if (!backdrop) {
        backdrop = document.createElement("div");
        backdrop.className = "modal-backdrop fade show";
        document.body.appendChild(backdrop);
      }
      loadNextCode();
      const first = addForm.querySelector('input[name="first_name"]');
      if (first) first.focus();
    }

    function closeModal() {
      addResidentModal.style.display = "none";
      addResidentModal.classList.remove("show");
      addResidentModal.setAttribute("aria-hidden", "true");
      addResidentModal.removeAttribute("aria-modal");
      document.body.classList.remove("modal-open");
      document.body.style.overflow = "";
      if (backdrop) {
        backdrop.remove();
        backdrop = null;
      }
      addForm.reset();
      clearAlerts();
      codeEl.textContent = "Loading\u2026";
      nextHouseholdNumber = "";
      syncResidentType();
    }

    if (openBtn) {
      openBtn.addEventListener("click", openModal);
    }
    if (residentTypeInput) {
      residentTypeInput.addEventListener("change", syncResidentType);
    }
    addResidentModal
      .querySelectorAll('[data-bs-dismiss="modal"]')
      .forEach((button) => button.addEventListener("click", closeModal));
    addResidentModal.addEventListener("click", (event) => {
      if (event.target === addResidentModal) closeModal();
    });
    document.addEventListener("keydown", (event) => {
      if (event.key === "Escape" && addResidentModal.classList.contains("show")) {
        closeModal();
      }
    });

    submitBtn.addEventListener("click", (event) => {
      if (submittingResident) {
        event.preventDefault();
        return;
      }
      if (typeof addForm.requestSubmit === "function") {
        event.preventDefault();
        addForm.requestSubmit();
      }
    });

    addForm.addEventListener("submit", async (event) => {
      event.preventDefault();
      if (submittingResident) {
        return;
      }
      clearAlerts();

      const payload = {
        first_name: addForm.first_name.value.trim(),
        middle_name: addForm.middle_name.value.trim(),
        last_name: addForm.last_name.value.trim(),
        suffix: addForm.suffix.value.trim(),
        birth_date: parseBirthDate(addForm.birth_date.value),
        sex: addForm.sex.value,
        civil_status: addForm.civil_status.value,
        email: addForm.email.value.trim(),
        phone: addForm.phone.value.trim(),
        resident_type: addForm.resident_type ? addForm.resident_type.value : "",
        address_line: addForm.address_line.value.trim(),
      };

      if (!payload.first_name || !payload.last_name) {
        showError("Enter the resident's first and last name.");
        return;
      }
      if (!payload.birth_date) {
        showError("Enter the resident's date of birth.");
        return;
      }
      if (!payload.sex || !payload.civil_status) {
        showError("Select the resident's sex and civil status.");
        return;
      }
      if (!payload.resident_type) {
        showError("Select whether the resident is a parent or child.");
        return;
      }
      if (!payload.email || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(payload.email)) {
        showError("Enter a valid email address.");
        return;
      }
      if (payload.address_line.length < 5) {
        showError("Enter the resident's complete address.");
        return;
      }

      const originalMarkup = submitBtn.innerHTML;
      submittingResident = true;
      submitBtn.disabled = true;
      submitBtn.innerHTML =
        '<span class="spinner-border spinner-border-sm me-1" role="status" aria-hidden="true"></span>Saving\u2026';

      try {
        const response = await fetch((window.EB_BASE || "") + "/api/residents", {
          method: "POST",
          headers: {
            Accept: "application/json",
            "Content-Type": "application/json",
            "X-CSRF-Token": csrf,
          },
          credentials: "same-origin",
          body: JSON.stringify(payload),
        });
        const data = await response.json();

        if (data && data.ok === true) {
          if (data.resident_code) codeEl.textContent = data.resident_code;
          successEl.textContent =
            (data.message || "Resident added successfully.") +
            " Refreshing the list\u2026";
          successEl.classList.remove("d-none");
          addForm.reset();
          nextHouseholdNumber = "";
          syncResidentType();
          setTimeout(() => location.reload(), 1400);
          return;
        }

        showError((data && data.error) || "Unable to add the resident.");
        submittingResident = false;
        submitBtn.disabled = false;
        submitBtn.innerHTML = originalMarkup;
      } catch (error) {
        showError("Unable to reach the server. Please try again.");
        submittingResident = false;
        submitBtn.disabled = false;
        submitBtn.innerHTML = originalMarkup;
      }
    });
  }

  const newAnnouncementModal = document.getElementById("newAnnouncementModal");
  if (newAnnouncementModal) {
    const announcementForm = document.getElementById("new-announcement-form");
    const errorEl = document.getElementById("new-announcement-error");
    const submitBtn = announcementForm.querySelector('button[type="submit"]');
    const csrfMeta = document.querySelector('meta[name="csrf-token"]');
    const csrf = csrfMeta ? csrfMeta.getAttribute("content") || "" : "";

    const openBtn = document.querySelector('[data-bs-target="#newAnnouncementModal"]');
    let backdrop = null;

    const showError = (message) => {
      errorEl.textContent = message;
      errorEl.classList.remove("d-none");
    };

    function openModal() {
      errorEl.classList.add("d-none");
      announcementForm.reset();
      newAnnouncementModal.style.display = "block";
      newAnnouncementModal.classList.add("show");
      newAnnouncementModal.removeAttribute("aria-hidden");
      newAnnouncementModal.setAttribute("aria-modal", "true");
      document.body.classList.add("modal-open");
      document.body.style.overflow = "hidden";
      if (!backdrop) {
        backdrop = document.createElement("div");
        backdrop.className = "modal-backdrop fade show";
        document.body.appendChild(backdrop);
      }
      const typeField = announcementForm.querySelector("select[name='type']");
      if (typeField) typeField.focus();
    }

    function closeModal() {
      newAnnouncementModal.style.display = "none";
      newAnnouncementModal.classList.remove("show");
      newAnnouncementModal.setAttribute("aria-hidden", "true");
      newAnnouncementModal.removeAttribute("aria-modal");
      document.body.classList.remove("modal-open");
      document.body.style.overflow = "";
      if (backdrop) {
        backdrop.remove();
        backdrop = null;
      }
      announcementForm.reset();
      errorEl.classList.add("d-none");
    }

    announcementForm.addEventListener("submit", async (event) => {
      event.preventDefault();
      errorEl.classList.add("d-none");

      const type = announcementForm.type.value;
      const title = announcementForm.title.value.trim();
      const content = announcementForm.content.value.trim();

      if (!type) {
        showError("Select the announcement type.");
        return;
      }
      if (!title) {
        showError("Enter the announcement title.");
        return;
      }
      if (!content) {
        showError("Enter the announcement content.");
        return;
      }

      const originalMarkup = submitBtn.innerHTML;
      submitBtn.disabled = true;
      submitBtn.innerHTML =
        '<span class="spinner-border spinner-border-sm me-1" role="status" aria-hidden="true"></span>Posting\u2026';

      try {
        const response = await fetch((window.EB_BASE || "") + "/api/announcements", {
          method: "POST",
          headers: {
            Accept: "application/json",
            "Content-Type": "application/json",
            "X-CSRF-Token": csrf,
          },
          credentials: "same-origin",
          body: JSON.stringify({ type, title, content }),
        });
        const data = await response.json();

        if (data && data.ok === true) {
          location.reload();
          return;
        }

        showError((data && data.error) || "Unable to post the announcement.");
      } catch (error) {
        showError("Unable to reach the server. Please try again.");
      }

      submitBtn.disabled = false;
      submitBtn.innerHTML = originalMarkup;
    });

    if (openBtn) {
      openBtn.addEventListener("click", openModal);
    }
    newAnnouncementModal
      .querySelectorAll('[data-bs-dismiss="modal"]')
      .forEach((button) => button.addEventListener("click", closeModal));
    newAnnouncementModal.addEventListener("click", (event) => {
      if (event.target === newAnnouncementModal) closeModal();
    });
    document.addEventListener("keydown", (event) => {
      if (event.key === "Escape" && newAnnouncementModal.classList.contains("show")) {
        closeModal();
      }
    });
  }

  const signOutButton = document.getElementById("official-signout");
  if (signOutButton) {
    signOutButton.addEventListener("click", async () => {
      signOutButton.disabled = true;
      try {
        const sessionResponse = await fetch((window.EB_BASE || "") + "/api/session", {
          headers: { Accept: "application/json" },
          credentials: "same-origin",
        });
        const session = await sessionResponse.json();
        const logoutResponse = await fetch((window.EB_BASE || "") + "/api/logout", {
          method: "POST",
          headers: {
            Accept: "application/json",
            "Content-Type": "application/json",
            "X-CSRF-Token": session.csrf || "",
          },
          credentials: "same-origin",
        });
        const result = await logoutResponse.json();
        location.href = result.redirect || (window.EB_BASE || "") + "/login";
      } catch (error) {
        location.href = (window.EB_BASE || "") + "/login";
      } finally {
        signOutButton.disabled = false;
      }
    });
  }
});
