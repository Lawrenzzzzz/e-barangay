// Main JS file for global functionality
console.log("Barangay Dashboard Loaded");

const initAdminDashboard = (root) => {
    const endpoint = root.dataset.dashboardEndpoint || (window.EB_BASE || "") + "/api/admin-dashboard";
    const numberFormat = new Intl.NumberFormat("en-PH");
    const currencyFormat = new Intl.NumberFormat("en-PH", {
        style: "currency",
        currency: "PHP",
        maximumFractionDigits: 0,
    });

    const setText = (id, value) => {
        const element = document.getElementById(id);
        if (element) {
            element.textContent = value;
        }
    };
    const setWidth = (id, value) => {
        const element = document.getElementById(id);
        if (element) {
            element.style.width = `${value}%`;
            element.setAttribute("aria-valuenow", String(value));
        }
    };
    const money = (value) => currencyFormat.format(Number(value) || 0);

    let animateOnce = true;

    const animateValue = (element, finalText, duration = 1200) => {
        if (!element) {
            return;
        }

        const text = String(finalText);
        const match = text.match(/-?\d[\d,]*(?:\.\d+)?/);
        if (!match) {
            element.textContent = text;
            return;
        }

        const raw = match[0];
        const target = Number(raw.replace(/,/g, ""));
        const reduceMotion = window.matchMedia && window.matchMedia("(prefers-reduced-motion: reduce)").matches;
        if (!Number.isFinite(target) || target === 0 || reduceMotion) {
            element.textContent = text;
            return;
        }

        const decimals = raw.includes(".") ? raw.split(".")[1].length : 0;
        const grouped = raw.includes(",");
        const prefix = text.slice(0, match.index);
        const suffix = text.slice(match.index + raw.length);
        const startTime = performance.now();

        const frame = (now) => {
            const progress = Math.min((now - startTime) / duration, 1);
            const eased = 1 - Math.pow(1 - progress, 3);
            const current = target * eased;
            const formatted = grouped
                ? current.toLocaleString("en-PH", { minimumFractionDigits: decimals, maximumFractionDigits: decimals })
                : current.toFixed(decimals);

            element.textContent = prefix + formatted + suffix;

            if (progress < 1) {
                requestAnimationFrame(frame);
            } else {
                element.textContent = text;
            }
        };

        requestAnimationFrame(frame);
    };

    const renderStat = (id, value) => {
        const element = document.getElementById(id);
        if (!element) {
            return;
        }

        if (animateOnce) {
            animateValue(element, value);
        } else {
            element.textContent = value;
        }
    };

    const buildOfficialLoginRow = (login) => {
        const row = document.createElement("tr");

        const officialCell = document.createElement("td");
        const wrap = document.createElement("div");
        wrap.className = "d-flex align-items-center gap-2";

        const avatar = document.createElement("span");
        avatar.className = "official-avatar";
        const nameParts = String(login.name || "").trim().split(/\s+/).filter(Boolean);
        avatar.textContent = nameParts.slice(0, 2).map((part) => part.charAt(0).toUpperCase()).join("") || "O";

        const info = document.createElement("div");
        const name = document.createElement("strong");
        name.className = "d-block";
        name.textContent = login.name || login.email || "Official";
        const meta = document.createElement("small");
        meta.className = "text-muted";
        meta.textContent = login.employee_number || "Official account";
        info.append(name, meta);
        wrap.append(avatar, info);
        officialCell.appendChild(wrap);

        const positionCell = document.createElement("td");
        const pill = document.createElement("span");
        pill.className = "status-pill status-completed";
        pill.textContent = login.position || "Barangay Official";
        positionCell.appendChild(pill);

        const emailCell = document.createElement("td");
        emailCell.className = "text-muted";
        emailCell.textContent = login.email || "";

        const loginCell = document.createElement("td");
        loginCell.className = "text-end";
        const relative = document.createElement("div");
        relative.className = "fw-semibold";
        relative.textContent = login.last_login_relative || "Never";
        const label = document.createElement("small");
        label.className = "text-muted";
        label.textContent = login.last_login_label || "";
        loginCell.append(relative, label);

        row.append(officialCell, positionCell, emailCell, loginCell);
        return row;
    };

    const renderRecentOfficialLogins = (logins) => {
        const tbody = document.getElementById("official-login-rows");
        if (!tbody) {
            return;
        }

        const list = Array.isArray(logins) ? logins : [];
        tbody.replaceChildren();
        if (list.length === 0) {
            const row = document.createElement("tr");
            const cell = document.createElement("td");
            cell.colSpan = 4;
            cell.className = "text-center text-muted py-4";
            cell.textContent = "No official logins recorded yet.";
            row.appendChild(cell);
            tbody.appendChild(row);
            return;
        }

        list.forEach((login) => tbody.appendChild(buildOfficialLoginRow(login)));
    };

    const applyDashboard = (data) => {
        if (!data) {
            return;
        }

        const budget = data.budget || {};
        const residents = data.residents || {};
        const blotter = data.blotter || {};

        setText("budget-sector-header", `FY ${budget.year || ""} Budget by Sector`);
        renderStat("kpi-total-budget", money(budget.total));
        setText("kpi-total-budget-sub", `FY ${budget.year || ""} enacted`);
        renderStat("kpi-disbursed", money(budget.disbursed));
        renderStat("kpi-disbursed-sub", `${Number(budget.utilization || 0).toFixed(1)}% utilization`);

        renderStat("kpi-total-residents", numberFormat.format(residents.total || 0));
        renderStat("kpi-total-residents-sub", `${numberFormat.format(residents.new_this_month || 0)} new this month`);
        renderStat("kpi-voters", numberFormat.format(residents.voters || 0));
        renderStat("kpi-voters-sub", `${Number(residents.voter_pct || 0).toFixed(1)}% of residents (18+)`);

        renderStat("gender-male-count", numberFormat.format(residents.male || 0));
        renderStat("gender-male-pct", Math.round(Number(residents.male_pct || 0)));
        renderStat("gender-female-count", numberFormat.format(residents.female || 0));
        renderStat("gender-female-pct", Math.round(Number(residents.female_pct || 0)));
        setWidth("gender-male-bar", Number(residents.male_pct || 0));
        setWidth("gender-female-bar", Number(residents.female_pct || 0));

        renderStat("blotter-total-meta", numberFormat.format(blotter.total || 0));
        renderStat("blotter-resolved-meta", numberFormat.format(blotter.resolved || 0));
        renderStat("blotter-resolved-rate", Math.round(Number(blotter.resolved_rate || 0)));

        animateOnce = false;

        if (typeof window.renderDashboardCharts === "function") {
            window.renderDashboardCharts(data);
        }

        renderRecentOfficialLogins(data.recent_official_logins || []);
    };

    const yearSelect = document.getElementById("dashboard-year");
    const sampleYears = window.DASHBOARD_SAMPLE_YEARS || {};
    let activeSampleYear = "";

    const applySelectedYear = () => {
        const year = yearSelect ? yearSelect.value : "";
        const sample = sampleYears[year] || sampleYears[String(Number(year))];
        if (!sample) {
            activeSampleYear = "";
            return false;
        }

        activeSampleYear = year;
        applyDashboard(sample);
        return true;
    };

    const refreshDashboard = async () => {
        if (activeSampleYear !== "") {
            return;
        }

        try {
            const response = await fetch(endpoint, {
                headers: { Accept: "application/json" },
                credentials: "same-origin",
                cache: "no-store",
            });
            if (!response.ok) {
                return;
            }

            const result = await response.json();
            if (result && result.ok && result.dashboard) {
                applyDashboard(result.dashboard);
            }
        } catch (error) {
            // Keep showing the last known values when the request fails.
        }
    };

    if (!applySelectedYear()) {
        applyDashboard(window.DASHBOARD_DATA || null);
    }

    if (yearSelect) {
        yearSelect.addEventListener("change", () => {
            if (!applySelectedYear()) {
                refreshDashboard();
            }
        });
    }

    const refreshInterval = window.setInterval(refreshDashboard, 5000);

    document.addEventListener("visibilitychange", () => {
        if (!document.hidden) {
            refreshDashboard();
        }
    });

    window.addEventListener("beforeunload", () => {
        window.clearInterval(refreshInterval);
    });
};

document.addEventListener("DOMContentLoaded", () => {
    const sidebar = document.getElementById("sidebar");
    const sidebarToggle = document.getElementById("adminSidebarToggle");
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
                sidebarBackdrop.className = "admin-sidebar-backdrop";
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

    const signOutButton = document.getElementById("admin-signout");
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

    const dashboardRoot = document.querySelector("[data-dashboard-endpoint]");
    if (dashboardRoot) {
        initAdminDashboard(dashboardRoot);
        return;
    }

    const totalResidents = document.getElementById("kpi-total-residents");
    if (!totalResidents) {
        return;
    }

    const numberFormat = new Intl.NumberFormat("en-US");
    const setText = (id, value) => {
        const element = document.getElementById(id);
        if (element) {
            element.textContent = value;
        }
    };
    const setWidth = (id, value) => {
        const element = document.getElementById(id);
        if (element) {
            element.style.width = `${value}%`;
        }
    };
    const applyResidentStats = (stats) => {
        setText("kpi-total-residents", numberFormat.format(stats.total || 0));
        setText("kpi-voters", numberFormat.format(stats.voters || 0));
        setText("kpi-voter-pct", `${Number(stats.voter_pct || 0).toFixed(1)}% of residents (18+)`);
        setText("kpi-new-month", numberFormat.format(stats.new_this_month || 0));

        setText("gender-male-pct", stats.male_pct || 0);
        setText("gender-female-pct", stats.female_pct || 0);
        setWidth("gender-male-bar", stats.male_pct || 0);
        setWidth("gender-female-bar", stats.female_pct || 0);

        const ageBars = [
            { textId: "age-0-17", barId: "age-0-17-bar", keys: ["age_0_17", "age-0-17"] },
            { textId: "age-18-34", barId: "age-18-34-bar", keys: ["age_18_34", "age-18-34"] },
            { textId: "age-35-59", barId: "age-35-59-bar", keys: ["age_35_59", "age-35-59"] },
            { textId: "age-60-plus", barId: "age-60-plus-bar", keys: ["age_60_plus", "age-60-plus"] },
        ];
        const total = Number(stats.total) || 0;
        ageBars.forEach(({ textId, barId, keys }) => {
            const raw = keys.map((key) => stats[key]).find((value) => value !== undefined && value !== null);
            const count = Number(raw) || 0;
            setText(textId, numberFormat.format(count));
            setWidth(barId, total > 0 ? (count / total) * 100 : 0);
        });
    };

    const residentYearSelect = document.getElementById("residents-year");
    const residentYearData = window.RESIDENT_YEAR_DATA || {};
    let activeResidentYear = "";

    const applyResidentYear = () => {
        const year = residentYearSelect ? residentYearSelect.value : "";
        const yearData = residentYearData[year] || residentYearData[String(Number(year))];
        if (!yearData) {
            activeResidentYear = "";
            return false;
        }

        activeResidentYear = year;
        applyResidentStats(yearData.residents || {});
        if (typeof window.renderResidentTrend === "function") {
            window.renderResidentTrend(yearData.population_trend || { labels: [], data: [] });
        }
        return true;
    };

    const refreshResidentStats = async () => {
        if (activeResidentYear !== "") {
            return;
        }

        try {
            const response = await fetch((window.EB_BASE || "") + "/api/residents?action=stats", {
                headers: { Accept: "application/json" },
                credentials: "same-origin",
            });
            if (!response.ok) {
                return;
            }

            const result = await response.json();
            const stats = result && result.ok ? result.stats : null;
            if (!stats) {
                return;
            }

            applyResidentStats(stats);
        } catch (error) {
            // Keep the last known values when the request fails.
        }
    };

    if (!applyResidentYear()) {
        refreshResidentStats();
    }

    if (residentYearSelect) {
        residentYearSelect.addEventListener("change", () => {
            if (!applyResidentYear()) {
                refreshResidentStats();
            }
        });
    }

    window.setInterval(refreshResidentStats, 15000);
});
