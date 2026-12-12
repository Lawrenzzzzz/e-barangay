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
    const rows = Array.from(tbody.querySelectorAll("tr[data-resident-row]"));
    const emptyRow = tbody.querySelector("tr[data-resident-empty]");
    const emptyCell = emptyRow ? emptyRow.querySelector("td") : null;
    const panelRows = Array.from(tbody.querySelectorAll("tr[data-household-panel]"));
    const panels = new Map(panelRows.map((row) => [row.dataset.householdPanel, row]));
    const groups = new Map();

    rows.forEach((row) => {
      const key = row.dataset.householdKey;
      if (!key) return;
      const panelRow = panels.get(key);
      const collapse = panelRow ? panelRow.querySelector(".household-members-collapse") : null;
      if (!collapse) return;
      groups.set(key, {
        row,
        collapse,
        members: Array.from(collapse.querySelectorAll("[data-member-search]")),
        open: false,
      });
    });

    const setGroupOpen = (group, open) => {
      if (!group) return;
      group.open = open;
      group.row.classList.toggle("is-open", open);
      group.row.setAttribute("aria-expanded", open ? "true" : "false");
      const toggle = group.row.querySelector(".household-toggle");
      if (toggle) toggle.setAttribute("aria-expanded", open ? "true" : "false");
      group.collapse.style.maxHeight = open ? group.collapse.scrollHeight + "px" : "0px";
    };

    const toggleGroupRow = (row) => {
      const key = row.dataset.householdKey;
      if (!key) return;
      const group = groups.get(key);
      if (group) setGroupOpen(group, !group.open);
    };

    rows.forEach((row) => {
      if (!row.dataset.householdKey) return;
      row.setAttribute("tabindex", "0");
      row.setAttribute("role", "button");
      row.addEventListener("click", (event) => {
        if (event.target.closest("button:not(.household-toggle), a, form, input, select, textarea, label")) {
          return;
        }
        toggleGroupRow(row);
      });
      row.addEventListener("keydown", (event) => {
        if (event.target !== row) return;
        if (event.key === "Enter" || event.key === " ") {
          event.preventDefault();
          toggleGroupRow(row);
        }
      });
    });

    window.addEventListener("resize", () => {
      groups.forEach((group) => {
        if (group.open) group.collapse.style.maxHeight = group.collapse.scrollHeight + "px";
      });
    });

    const applyFilter = () => {
      const term = searchInput.value.trim().toLowerCase();
      let visibleCount = 0;

      rows.forEach((row) => {
        const matches = term === "" || (row.dataset.search || "").includes(term);
        row.style.display = matches ? "" : "none";

        const key = row.dataset.householdKey;
        const group = key ? groups.get(key) : null;
        if (group) {
          let memberMatch = term === "";
          group.members.forEach((member) => {
            const memberMatches = term === "" || (member.dataset.memberSearch || "").includes(term);
            member.style.display = memberMatches ? "" : "none";
            if (memberMatches) memberMatch = true;
          });

          if (term === "" || !matches || !memberMatch) {
            setGroupOpen(group, false);
          } else {
            setGroupOpen(group, true);
          }
        }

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
    const householdInput = addForm.elements.household_number;
    const addressInput = addForm.elements.address_line;
    const householdStatusEl = document.getElementById("ar-household-status");
    const parentCardEl = document.getElementById("ar-household-parent");
    const parentNameEl = document.getElementById("ar-household-parent-name");
    const parentAddressEl = document.getElementById("ar-household-parent-address");
    const parentCountEl = document.getElementById("ar-household-parent-count");
    let submittingResident = false;
    let currentParent = null;
    let currentParentHousehold = "";
    let addressAutoFilled = false;
    let householdLookupToken = 0;
    let householdLookupTimer = null;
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

    const clearAutoAddress = () => {
      if (!addressAutoFilled) return;
      addressInput.value = "";
      addressInput.readOnly = false;
      addressAutoFilled = false;
    };

    const resetHouseholdLookup = () => {
      householdLookupToken += 1;
      clearTimeout(householdLookupTimer);
      currentParent = null;
      currentParentHousehold = "";
      clearAutoAddress();
      if (parentCardEl) parentCardEl.classList.add("d-none");
      if (parentNameEl) parentNameEl.textContent = "";
      if (parentAddressEl) parentAddressEl.textContent = "";
      if (parentCountEl) {
        parentCountEl.textContent = "";
        parentCountEl.classList.add("d-none");
      }
      if (householdStatusEl) {
        householdStatusEl.textContent = "Enter the parent's household number to load the parent and address.";
      }
    };

    async function lookupHousehold() {
      const householdNumber = householdInput.value.trim();
      const token = ++householdLookupToken;

      if (householdNumber === "") {
        currentParent = null;
        currentParentHousehold = "";
        clearAutoAddress();
        if (parentCardEl) parentCardEl.classList.add("d-none");
        if (householdStatusEl) {
          householdStatusEl.textContent = "Enter the parent's household number to load the parent and address.";
        }
        return null;
      }

      if (householdStatusEl) householdStatusEl.textContent = "Looking up household\u2026";
      if (parentCardEl) parentCardEl.classList.add("d-none");

      try {
        const response = await fetch(
          (window.EB_BASE || "") +
            "/api/residents?action=household&household_number=" +
            encodeURIComponent(householdNumber),
          { headers: { Accept: "application/json" }, credentials: "same-origin" },
        );
        const data = await response.json().catch(() => null);
        if (token !== householdLookupToken) return currentParent;

        if (!response.ok || !data || data.ok !== true) {
          currentParent = null;
          currentParentHousehold = "";
          clearAutoAddress();
          if (householdStatusEl) {
            householdStatusEl.textContent =
              (data && data.error) || "Unable to look up this household. Please try again.";
          }
          return null;
        }

        const parent = data.parent;
        if (!parent) {
          currentParent = null;
          currentParentHousehold = "";
          clearAutoAddress();
          if (parentCardEl) parentCardEl.classList.add("d-none");
          if (householdStatusEl) {
            householdStatusEl.textContent =
              "No parent found for household number " + householdNumber + ".";
          }
          return null;
        }

        currentParent = parent;
        currentParentHousehold = householdNumber;
        if (parentNameEl) parentNameEl.textContent = parent.full_name || "Parent";
        if (parentAddressEl) parentAddressEl.textContent = parent.address_line || "";
        if (parentCountEl) {
          const count = Number(parent.member_count || 1);
          parentCountEl.textContent = count + (count === 1 ? " resident" : " residents");
          parentCountEl.classList.remove("d-none");
        }
        if (parentCardEl) parentCardEl.classList.remove("d-none");
        if (householdStatusEl) {
          householdStatusEl.textContent = "Parent found. The address was filled from this household.";
        }

        const address = String(parent.address_line || "").trim();
        if (address !== "") {
          addressInput.value = address;
          addressInput.readOnly = true;
          addressAutoFilled = true;
        } else {
          addressInput.readOnly = false;
          addressAutoFilled = false;
        }

        return parent;
      } catch (error) {
        if (token !== householdLookupToken) return currentParent;
        currentParent = null;
        currentParentHousehold = "";
        clearAutoAddress();
        if (householdStatusEl) {
          householdStatusEl.textContent = "Unable to look up this household. Please try again.";
        }
        return null;
      }
    }

    householdInput.addEventListener("input", () => {
      clearTimeout(householdLookupTimer);
      if (householdInput.value.trim() === "") {
        lookupHousehold();
        return;
      }
      householdLookupTimer = setTimeout(lookupHousehold, 350);
    });
    householdInput.addEventListener("blur", () => {
      clearTimeout(householdLookupTimer);
      lookupHousehold();
    });

    async function loadNextCode() {
      codeEl.textContent = "Loading\u2026";
      try {
        const response = await fetch(
          (window.EB_BASE || "") + "/api/residents?action=next-code",
          { headers: { Accept: "application/json" }, credentials: "same-origin" },
        );
        const data = await response.json();
        codeEl.textContent = data && data.ok ? data.resident_code : "Unavailable";
      } catch (error) {
        codeEl.textContent = "Unavailable";
      }
    }

    const openBtn = document.querySelector('[data-bs-target="#addResidentModal"]');
    let backdrop = null;

    function openModal() {
      clearAlerts();
      addForm.reset();
      resetHouseholdLookup();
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
      if (householdInput) householdInput.focus();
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
      resetHouseholdLookup();
      codeEl.textContent = "Loading\u2026";
    }

    if (openBtn) {
      openBtn.addEventListener("click", openModal);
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

      const householdNumber = householdInput.value.trim();
      if (householdNumber !== "") {
        if (!currentParent || currentParentHousehold !== householdNumber) {
          const parent = await lookupHousehold();
          if (!parent) {
            showError(
              "No parent found for household number " +
                householdNumber +
                ". Enter a valid household number or leave it blank.",
            );
            return;
          }
        }
      }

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
        household_number: householdNumber,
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
      if (payload.email !== "" && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(payload.email)) {
        showError("Enter a valid email address, or leave it blank.");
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
