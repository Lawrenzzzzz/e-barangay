<?php
$initialDisbursed = (float) $initialBudget['disbursed_total'];
$initialRemaining = max((float) $initialBudget['total_budget'] - $initialDisbursed, 0);
$initialUtilization = (float) $initialBudget['total_budget'] > 0
    ? ($initialDisbursed / (float) $initialBudget['total_budget']) * 100
    : 0;
?>
<div class="row g-3 mb-4 admin-stats-scroll">
    <div class="col-md-4">
        <div class="card kpi-card h-100"><div class="card-body">
            <div class="kpi-icon"><i class="bi bi-wallet2"></i></div>
            <div class="kpi-title">Total Budget</div>
            <div class="kpi-value" id="total-budget-value"><?= $formatMoney((float) $initialBudget['total_budget']) ?></div>
            <div class="kpi-sub" id="total-budget-sub">FY <?= $currentYear ?> enacted</div>
        </div></div>
    </div>
    <div class="col-md-4">
        <div class="card kpi-card h-100"><div class="card-body">
            <div class="kpi-icon"><i class="bi bi-cash-stack"></i></div>
            <div class="kpi-title">Disbursed</div>
            <div class="kpi-value" id="disbursed-value"><?= $formatMoney($initialDisbursed) ?></div>
            <div class="kpi-sub" id="disbursed-sub"><?= number_format($initialUtilization, 1) ?>% utilization</div>
        </div></div>
    </div>
    <div class="col-md-4">
        <div class="card kpi-card h-100"><div class="card-body">
            <div class="kpi-icon"><i class="bi bi-piggy-bank"></i></div>
            <div class="kpi-title">Remaining</div>
            <div class="kpi-value" id="remaining-value" style="color:#a6632d;"><?= $formatMoney($initialRemaining) ?></div>
            <div class="kpi-sub">Unspent allocation</div>
        </div></div>
    </div>
</div>

<div class="row g-3 mb-4">
    <div class="col-md-7">
        <div class="card h-100">
            <div class="card-header">Allocated vs. Disbursed</div>
            <div class="card-body">
                <div style="height: 300px;"><canvas id="budgetHorizontalBarChart"></canvas></div>
            </div>
        </div>
    </div>
    <div class="col-md-5">
        <div class="card h-100">
            <div class="card-header">Sector Breakdown</div>
            <div class="card-body">
                <?php foreach (budget_sectors() as $sector):
                    $sectorAllocated = (float) ($initialBudget['allocations'][$sector] ?? 0);
                    $sectorDisbursed = (float) ($initialBudget['disbursed_allocations'][$sector] ?? 0);
                    $sectorRate = $sectorAllocated > 0 ? ($sectorDisbursed / $sectorAllocated) * 100 : 0;
                ?>
                <div class="d-flex justify-content-between mb-3">
                    <span><i class="bi bi-circle-fill small" style="color: <?= $sectorColors[$sector] ?? '#6c757d' ?>"></i> <?= htmlspecialchars($sector) ?></span>
                    <span class="text-muted" data-sector-breakdown="<?= htmlspecialchars($sector) ?>"><?= $formatShort($sectorAllocated) ?> (<?= number_format($sectorRate, 0) ?>% disb.)</span>
                </div>
                <?php endforeach; ?>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="addBudgetModal" tabindex="-1" aria-labelledby="addBudgetModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form id="add-budget-form">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold" id="addBudgetModalLabel">Add Budget</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="add-budget-year" class="form-label">Year</label>
                        <input type="text" class="form-control" id="add-budget-year" value="<?= $currentYear ?>" readonly>
                        <div class="form-text">Budget can only be added for the current year.</div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Current Budget</label>
                        <div class="form-control-plaintext fw-semibold" id="add-budget-current">₱0</div>
                    </div>
                    <div class="mb-3">
                        <label for="add-budget-amount" class="form-label">Amount to Add</label>
                        <div class="input-group">
                            <span class="input-group-text">₱</span>
                            <input type="number" class="form-control" id="add-budget-amount" min="1" step="1" placeholder="0" required>
                        </div>
                        <div class="form-text">Added on top of the current budget. Budget cannot be reduced.</div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-outline-secondary btn-sm px-3" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-green btn-sm px-3">Add</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div class="modal fade" id="budgetActionsModal" tabindex="-1" aria-labelledby="budgetActionsModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content budget-actions-modal">
            <div class="modal-header border-0 pb-0">
                <div class="d-flex align-items-center gap-3">
                    <div class="budget-actions-icon"><i class="bi bi-wallet2"></i></div>
                    <div>
                        <h5 class="modal-title fw-bold mb-1" id="budgetActionsModalLabel">Budget Actions</h5>
                        <p class="dashboard-subtitle small mb-0">Select a fiscal year and manage allocations</p>
                    </div>
                </div>
                <button type="button" class="btn-close align-self-start mt-1" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="budget-action-group">
                    <label for="budget-year-filter-mobile" class="form-label fw-semibold mb-2">Fiscal Year</label>
                    <select class="form-select hero-select" id="budget-year-filter-mobile">
                        <?php foreach ($budgetYears as $year): ?>
                            <option value="<?= $year ?>"<?= $year === $currentYear ? ' selected' : '' ?>><?= $year ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <hr class="budget-actions-divider">
                <div class="budget-action-group d-grid gap-3">
                    <button class="btn btn-outline-secondary budget-action-btn" type="button" data-bs-target="#divideBudgetModal" data-bs-toggle="modal" data-bs-dismiss="modal">
                        <i class="bi bi-diagram-3"></i><span>Divide Budget</span>
                    </button>
                    <button class="btn btn-primary-green budget-action-btn" id="budget-add-action" data-add-budget-action type="button" data-bs-target="#addBudgetModal" data-bs-toggle="modal" data-bs-dismiss="modal">
                        <i class="bi bi-plus-circle"></i><span>Add Budget</span>
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="divideBudgetModal" tabindex="-1" aria-labelledby="divideBudgetModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="divideBudgetModalLabel">Divide Budget</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="alert alert-warning py-2 px-3 small d-none" id="divide-lock-notice">
                    <i class="bi bi-lock-fill me-1"></i>This year's allocation has already been saved and is locked. It can no longer be edited.
                </div>
                <div class="d-flex justify-content-between align-items-start mb-2">
                    <div>
                        <div class="kpi-title mb-0">Total Budget</div>
                        <div class="fs-4 fw-bold" id="divide-total-budget">₱0</div>
                    </div>
                    <div class="text-end">
                        <div class="kpi-title mb-0">Remaining</div>
                        <div class="fs-4 fw-bold text-warning" id="divide-remaining-budget">₱0</div>
                    </div>
                </div>
                <div class="d-flex justify-content-between small text-muted mb-3">
                    <span>Allocated: <strong id="divide-allocated-budget">₱0</strong></span>
                    <span id="divide-status"></span>
                </div>
                <hr>
                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label mb-1">Infrastructure</label>
                        <div class="input-group input-group-sm">
                            <span class="input-group-text">₱</span>
                            <input type="number" class="form-control sector-allocation" data-sector="Infrastructure" min="0" step="1" placeholder="0">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label mb-1">Healthcare</label>
                        <div class="input-group input-group-sm">
                            <span class="input-group-text">₱</span>
                            <input type="number" class="form-control sector-allocation" data-sector="Healthcare" min="0" step="1" placeholder="0">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label mb-1">Education</label>
                        <div class="input-group input-group-sm">
                            <span class="input-group-text">₱</span>
                            <input type="number" class="form-control sector-allocation" data-sector="Education" min="0" step="1" placeholder="0">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label mb-1">Social Services</label>
                        <div class="input-group input-group-sm">
                            <span class="input-group-text">₱</span>
                            <input type="number" class="form-control sector-allocation" data-sector="Social Services" min="0" step="1" placeholder="0">
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label mb-1">Disaster and P&amp;O</label>
                        <div class="input-group input-group-sm">
                            <span class="input-group-text">₱</span>
                            <input type="number" class="form-control sector-allocation" data-sector="Disaster and P&amp;O" min="0" step="1" placeholder="0">
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-outline-secondary btn-sm px-3" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn btn-primary-green btn-sm px-3" id="divide-save-budget">Save Allocation</button>
            </div>
        </div>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', () => {
    const currentYear = <?= $currentYear ?>;
    const allBudgets = <?= json_encode($budgetsByYear, JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP) ?>;
    const budgets = Object.fromEntries(Object.entries(allBudgets).map(([year, budget]) => [year, Number(budget.total_budget) || 0]));
    let savedAllocations = allBudgets[currentYear]?.allocations || {};
    let savedDisbursements = allBudgets[currentYear]?.disbursed_allocations || {};
    let allocationLocked = Boolean(allBudgets[currentYear]?.allocation_locked);
    let disbursed = Number(allBudgets[currentYear]?.disbursed_total) || 0;
    const sectorColorMap = <?= json_encode($sectorColors, JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP) ?>;
    const peso = new Intl.NumberFormat('en-PH', { style: 'currency', currency: 'PHP', maximumFractionDigits: 0 });
    const csrfToken = document.querySelector('meta[name="csrf-token"]').content;

    const yearFilters = [document.getElementById('budget-year-filter'), document.getElementById('budget-year-filter-mobile')].filter(Boolean);
    const addActionButtons = Array.from(document.querySelectorAll('[data-add-budget-action]'));
    const totalValue = document.getElementById('total-budget-value');
    const totalSub = document.getElementById('total-budget-sub');
    const disbursedValue = document.getElementById('disbursed-value');
    const disbursedSub = document.getElementById('disbursed-sub');
    const remainingValue = document.getElementById('remaining-value');

    const modal = document.getElementById('addBudgetModal');
    const actionsModal = document.getElementById('budgetActionsModal');
    const divideModal = document.getElementById('divideBudgetModal');
    const form = document.getElementById('add-budget-form');
    const yearInput = document.getElementById('add-budget-year');
    const currentDisplay = document.getElementById('add-budget-current');
    const amountInput = document.getElementById('add-budget-amount');

    const render = (year) => {
        const yearData = allBudgets[year] || {};
        savedAllocations = yearData.allocations || {};
        savedDisbursements = yearData.disbursed_allocations || {};
        allocationLocked = Boolean(yearData.allocation_locked);
        disbursed = Number(yearData.disbursed_total) || 0;

        const total = budgets[year] || 0;
        const utilization = total > 0 ? (disbursed / total) * 100 : 0;
        const remaining = Math.max(total - disbursed, 0);

        totalValue.textContent = peso.format(total);
        totalSub.textContent = `FY ${year} enacted`;
        disbursedValue.textContent = peso.format(disbursed);
        disbursedSub.textContent = `${utilization.toFixed(1)}% utilization`;
        remainingValue.textContent = peso.format(remaining);
        addActionButtons.forEach((button) => button.classList.toggle('d-none', Number(year) !== currentYear || Boolean(yearData.is_sample)));

        renderSectorBreakdown();
        renderChart();
        applyAllocationLock();
    };

    const formatShort = (amount) => {
        if (amount >= 1000000) {
            return `₱${(amount / 1000000).toFixed(1).replace(/\.0$/, '')}M`;
        }
        return `₱${Math.round(amount).toLocaleString('en-PH')}`;
    };

    const renderSectorBreakdown = () => {
        document.querySelectorAll('[data-sector-breakdown]').forEach((element) => {
            const sector = element.dataset.sectorBreakdown;
            const allocated = Number(savedAllocations[sector]) || 0;
            const spent = Number(savedDisbursements[sector]) || 0;
            const rate = allocated > 0 ? (spent / allocated) * 100 : 0;
            element.textContent = `${formatShort(allocated)} (${rate.toFixed(0)}% disb.)`;
        });
    };

    const chartCanvas = document.getElementById('budgetHorizontalBarChart');
    let budgetChart = null;

    const renderChart = () => {
        if (!chartCanvas || typeof Chart === 'undefined') {
            return;
        }

        const labels = Object.keys(savedAllocations);
        const allocated = labels.map((sector) => (Number(savedAllocations[sector]) || 0) / 1000000);
        const spent = labels.map((sector) => (Number(savedDisbursements[sector]) || 0) / 1000000);
        const sectorColors = labels.map((label, index) => sectorColorMap[label] || dashboardPieColors[index % dashboardPieColors.length]);
        const allocatedColors = sectorColors;
        const disbursedColors = sectorColors.map((color) => dashboardColorWithAlpha(color, 0.45));

        if (budgetChart) {
            budgetChart.data.labels = labels;
            budgetChart.data.datasets[0].data = allocated;
            budgetChart.data.datasets[0].backgroundColor = allocatedColors;
            budgetChart.data.datasets[1].data = spent;
            budgetChart.data.datasets[1].backgroundColor = disbursedColors;
            budgetChart.update();
            return;
        }

        budgetChart = new Chart(chartCanvas.getContext('2d'), {
            type: 'bar',
            data: {
                labels,
                datasets: [
                    { label: 'Allocated', data: allocated, backgroundColor: allocatedColors, borderRadius: 4 },
                    { label: 'Disbursed', data: spent, backgroundColor: disbursedColors, borderRadius: 4 },
                ],
            },
            options: { indexAxis: 'y', responsive: true, maintainAspectRatio: false, plugins: { legend: { position: 'bottom', labels: { generateLabels: (chart) => chart.data.datasets.map((dataset, index) => ({ text: dataset.label, fillStyle: index === 0 ? dashboardPieColors[0] : dashboardColorWithAlpha(dashboardPieColors[0], 0.45), strokeStyle: 'transparent', lineWidth: 0, hidden: !chart.isDatasetVisible(index), datasetIndex: index })) } } }, scales: { x: { beginAtZero: true, grid: { display: false } }, y: { grid: { display: false } } } },
        });
    };

    const divideTotalValue = document.getElementById('divide-total-budget');
    const divideRemainingValue = document.getElementById('divide-remaining-budget');
    const divideAllocatedValue = document.getElementById('divide-allocated-budget');
    const divideStatus = document.getElementById('divide-status');
    const divideLockNotice = document.getElementById('divide-lock-notice');
    const divideSaveButton = document.getElementById('divide-save-budget');
    const allocationInputs = Array.from(divideModal.querySelectorAll('.sector-allocation'));

    let divideTotal = 0;
    let divideTimer = null;
    let divideRequest = 0;
    let divideOverAllocated = false;

    const collectAllocations = () => {
        const allocations = {};
        allocationInputs.forEach((input) => {
            allocations[input.dataset.sector] = Number(input.value) || 0;
        });
        return allocations;
    };

    const applyDivisionTotals = (allocated, remaining, overAllocated) => {
        divideAllocatedValue.textContent = peso.format(allocated);
        divideRemainingValue.textContent = peso.format(remaining);
        divideOverAllocated = overAllocated;
        divideRemainingValue.className = `fs-4 fw-bold ${overAllocated ? 'text-danger' : 'text-warning'}`;
        divideStatus.textContent = overAllocated ? 'Amount exceeds the total budget.' : '';
        divideStatus.className = overAllocated ? 'text-danger' : 'text-muted';
        divideSaveButton.disabled = overAllocated || allocationLocked;
    };

    const applyAllocationLock = () => {
        allocationInputs.forEach((input) => {
            input.disabled = allocationLocked;
        });
        divideLockNotice.classList.toggle('d-none', !allocationLocked);
        divideSaveButton.disabled = allocationLocked || divideOverAllocated;
    };

    const previewDivision = () => {
        const allocated = Object.values(collectAllocations()).reduce((sum, amount) => sum + amount, 0);
        applyDivisionTotals(allocated, divideTotal - allocated, allocated > divideTotal);
    };

    const calculateDivision = async () => {
        const requestId = ++divideRequest;
        divideStatus.textContent = 'Calculating...';
        divideStatus.className = 'text-muted';

        try {
            const response = await fetch('<?= url('api/budget-division') ?>', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    Accept: 'application/json',
                    'X-CSRF-Token': csrfToken,
                },
                credentials: 'same-origin',
                body: JSON.stringify({
                    year: currentYear,
                    allocations: collectAllocations(),
                }),
            });
            const result = await response.json();
            if (requestId !== divideRequest) {
                return;
            }
            if (!response.ok || !result.ok) {
                throw new Error(result.error || 'Unable to compute the allocation.');
            }

            divideTotal = Number(result.total_budget) || 0;
            divideTotalValue.textContent = peso.format(divideTotal);
            allocationLocked = Boolean(result.allocation_locked);
            applyDivisionTotals(result.allocated, result.remaining, result.over_allocated);
            applyAllocationLock();
        } catch (error) {
            if (requestId !== divideRequest) {
                return;
            }
            divideStatus.textContent = error.message;
            divideStatus.className = 'text-danger';
            divideSaveButton.disabled = true;
        }
    };

    const prepareAddBudgetModal = () => {
        yearInput.value = currentYear;
        currentDisplay.textContent = peso.format(budgets[currentYear] || 0);
        amountInput.value = '';
        amountInput.focus();
    };

    const prepareDivideModal = () => {
        divideTotal = budgets[currentYear] || 0;
        divideTotalValue.textContent = peso.format(divideTotal);
        divideRemainingValue.textContent = peso.format(divideTotal);
        divideAllocatedValue.textContent = peso.format(0);
        divideRemainingValue.className = 'fs-4 fw-bold text-warning';
        divideStatus.textContent = '';
        divideStatus.className = 'text-muted';
        divideOverAllocated = false;
        allocationInputs.forEach((input) => {
            const amount = Number(savedAllocations[input.dataset.sector]) || 0;
            input.value = amount > 0 ? String(amount) : '';
        });
        applyAllocationLock();
        previewDivision();
        if (allocationLocked) {
            divideStatus.textContent = 'Saved allocation is locked.';
            divideStatus.className = 'text-muted';
            return;
        }
        calculateDivision();
    };

    const hasBootstrapModal = () => typeof window.bootstrap !== 'undefined' && Boolean(window.bootstrap.Modal);

    let fallbackBackdrop = null;
    const openFallbackModal = (element) => {
        if (!element) {
            return;
        }
        if (!fallbackBackdrop) {
            fallbackBackdrop = document.createElement('div');
            fallbackBackdrop.className = 'budget-modal-backdrop';
            fallbackBackdrop.style.cssText = 'position:fixed;inset:0;background:rgba(0,0,0,.45);z-index:1040;';
            fallbackBackdrop.addEventListener('click', () => {
                document.querySelectorAll('.modal.show').forEach((openModal) => closeFallbackModal(openModal));
            });
            document.body.appendChild(fallbackBackdrop);
        }
        fallbackBackdrop.style.display = 'block';
        element.style.display = 'block';
        element.classList.add('show');
        element.setAttribute('aria-hidden', 'false');
        document.body.classList.add('modal-open');
    };

    const closeFallbackModal = (element) => {
        if (!element) {
            return;
        }
        element.classList.remove('show');
        element.style.display = 'none';
        element.setAttribute('aria-hidden', 'true');
        if (!document.querySelector('.modal.show') && fallbackBackdrop) {
            fallbackBackdrop.style.display = 'none';
        }
        if (!document.querySelector('.modal.show')) {
            document.body.classList.remove('modal-open');
        }
    };

    const showBudgetModal = (element, prepare) => {
        if (hasBootstrapModal()) {
            window.bootstrap.Modal.getOrCreateInstance(element).show();
            return;
        }
        if (typeof prepare === 'function') {
            prepare();
        }
        openFallbackModal(element);
    };

    const hideBudgetModal = (element) => {
        if (hasBootstrapModal()) {
            const instance = window.bootstrap.Modal.getInstance(element);
            if (instance) {
                instance.hide();
            }
            return;
        }
        closeFallbackModal(element);
    };

    render(currentYear);
    renderSectorBreakdown();
    renderChart();
    yearFilters.forEach((filter) => {
        filter.addEventListener('change', () => {
            const selected = Number(filter.value);
            yearFilters.forEach((f) => { if (f !== filter) f.value = String(selected); });
            render(selected);
        });
    });

    if (hasBootstrapModal()) {
        modal.addEventListener('show.bs.modal', prepareAddBudgetModal);
        divideModal.addEventListener('show.bs.modal', prepareDivideModal);
    } else {
        document.querySelectorAll('[data-bs-target="#budgetActionsModal"]').forEach((button) => {
            button.addEventListener('click', (event) => {
                event.preventDefault();
                showBudgetModal(actionsModal);
            });
        });
        document.querySelectorAll('[data-bs-dismiss="modal"]').forEach((button) => {
            button.addEventListener('click', () => closeFallbackModal(button.closest('.modal')));
        });
        document.querySelectorAll('[data-bs-target="#addBudgetModal"]').forEach((button) => {
            button.addEventListener('click', (event) => {
                event.preventDefault();
                hideBudgetModal(actionsModal);
                showBudgetModal(modal, prepareAddBudgetModal);
            });
        });
        document.querySelectorAll('[data-bs-target="#divideBudgetModal"]').forEach((button) => {
            button.addEventListener('click', (event) => {
                event.preventDefault();
                hideBudgetModal(actionsModal);
                showBudgetModal(divideModal, prepareDivideModal);
            });
        });
    }

    form.addEventListener('submit', async (event) => {
        event.preventDefault();
        const amount = Number(amountInput.value);
        if (!Number.isFinite(amount) || amount <= 0) {
            amountInput.setCustomValidity('Enter an amount greater than zero.');
            amountInput.reportValidity();
            return;
        }
        amountInput.setCustomValidity('');

        const submitButton = form.querySelector('button[type="submit"]');
        submitButton.disabled = true;

        try {
            const response = await fetch('<?= url('api/budget') ?>', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    Accept: 'application/json',
                    'X-CSRF-Token': csrfToken,
                },
                credentials: 'same-origin',
                body: JSON.stringify({ year: currentYear, amount }),
            });
            const result = await response.json();
            if (!response.ok || !result.ok) {
                throw new Error(result.error || 'Unable to add the budget.');
            }

            budgets[currentYear] = Number(result.budget.total_budget) || 0;
            yearFilters.forEach((f) => { f.value = String(currentYear); });
            render(currentYear);
            hideBudgetModal(modal);
        } catch (error) {
            amountInput.setCustomValidity(error.message);
            amountInput.reportValidity();
        } finally {
            submitButton.disabled = false;
        }
    });

    amountInput.addEventListener('input', () => amountInput.setCustomValidity(''));

    const scheduleDivision = () => {
        previewDivision();
        clearTimeout(divideTimer);
        divideTimer = setTimeout(calculateDivision, 250);
    };

    allocationInputs.forEach((input) => input.addEventListener('input', scheduleDivision));

    divideSaveButton.addEventListener('click', async () => {
        if (allocationLocked || divideOverAllocated) {
            return;
        }

        divideSaveButton.disabled = true;
        divideStatus.textContent = 'Saving...';
        divideStatus.className = 'text-muted';

        try {
            const response = await fetch('<?= url('api/budget-division') ?>', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                    Accept: 'application/json',
                    'X-CSRF-Token': csrfToken,
                },
                credentials: 'same-origin',
                body: JSON.stringify({
                    year: currentYear,
                    allocations: collectAllocations(),
                    save: true,
                }),
            });
            const result = await response.json();
            if (!response.ok || !result.ok) {
                throw new Error(result.error || 'Unable to save the allocation.');
            }

            savedAllocations = result.allocations || collectAllocations();
            divideTotal = Number(result.total_budget) || divideTotal;
            allocationLocked = Boolean(result.allocation_locked);
            budgets[currentYear] = divideTotal;
            yearFilters.forEach((f) => { f.value = String(currentYear); });
            divideTotalValue.textContent = peso.format(divideTotal);
            applyDivisionTotals(result.allocated, result.remaining, result.over_allocated);
            applyAllocationLock();
            render(currentYear);
            renderSectorBreakdown();
            renderChart();

            if (!result.over_allocated) {
                hideBudgetModal(divideModal);
            }
        } catch (error) {
            divideStatus.textContent = error.message;
            divideStatus.className = 'text-danger';
            applyAllocationLock();
        }
    });
});
</script>
