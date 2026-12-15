<?= $this->extend('onboarding/layout') ?>

<?= $this->section('content') ?>
<div class="onboarding-review">
    <section class="onboarding-review-card">
        <div class="onboarding-review-head">
            <h2>Your name</h2>
            <a class="onboarding-review-edit" href="<?= url('onboarding/name') ?>">Edit</a>
        </div>
        <div class="onboarding-review-grid">
            <div class="onboarding-review-item wide">
                <span>Full name</span>
                <strong><?= $esc($review['full_name'] ?? '—') ?></strong>
            </div>
            <div class="onboarding-review-item">
                <span>First name</span>
                <strong><?= $esc(($review['first_name'] ?? '') !== '' ? $review['first_name'] : '—') ?></strong>
            </div>
            <div class="onboarding-review-item">
                <span>Middle name</span>
                <strong><?= $esc(($review['middle_name'] ?? '') !== '' ? $review['middle_name'] : '—') ?></strong>
            </div>
            <div class="onboarding-review-item">
                <span>Last name</span>
                <strong><?= $esc(($review['last_name'] ?? '') !== '' ? $review['last_name'] : '—') ?></strong>
            </div>
            <div class="onboarding-review-item">
                <span>Suffix</span>
                <strong><?= $esc(($review['suffix'] ?? '') !== '' ? $review['suffix'] : '—') ?></strong>
            </div>
        </div>
    </section>

    <?php if (! empty($household['show'])): ?>
        <section class="onboarding-review-card">
            <div class="onboarding-review-head">
                <h2>Household</h2>
                <a class="onboarding-review-edit" href="<?= url('onboarding/household') ?>">Edit</a>
            </div>
            <?php if (! empty($household['linked'])): ?>
                <div class="onboarding-review-grid">
                    <div class="onboarding-review-item">
                        <span>Parent</span>
                        <strong><?= $esc(($household['parent_name'] ?? '') !== '' ? $household['parent_name'] : '—') ?></strong>
                    </div>
                    <div class="onboarding-review-item">
                        <span>Household number</span>
                        <strong><?= $esc(($household['household_number'] ?? '') !== '' ? $household['household_number'] : '—') ?></strong>
                    </div>
                    <div class="onboarding-review-item wide">
                        <span>Address</span>
                        <strong><?= $esc(($household['address_line'] ?? '') !== '' ? $household['address_line'] : '—') ?></strong>
                    </div>
                </div>
            <?php elseif (($household['error'] ?? '') !== ''): ?>
                <p class="onboarding-review-empty is-error"><?= $esc($household['error']) ?></p>
            <?php else: ?>
                <p class="onboarding-review-empty">No parent household linked. Your profile will be saved without a household link.</p>
            <?php endif; ?>
        </section>
    <?php endif; ?>

    <section class="onboarding-review-card">
        <div class="onboarding-review-head">
            <h2>Personal details</h2>
            <a class="onboarding-review-edit" href="<?= url('onboarding/details') ?>">Edit</a>
        </div>
        <div class="onboarding-review-grid">
            <div class="onboarding-review-item">
                <span>Date of birth</span>
                <strong><?= $esc($review['birth_date'] ?? '—') ?></strong>
            </div>
            <div class="onboarding-review-item">
                <span>Sex</span>
                <strong><?= $esc($review['sex'] ?? '—') ?></strong>
            </div>
            <div class="onboarding-review-item wide">
                <span>Civil status</span>
                <strong><?= $esc($review['civil_status'] ?? '—') ?></strong>
            </div>
        </div>
    </section>

    <?php if (($registration['resident_code'] ?? '') !== '' || ($registration['email'] ?? '') !== '' || ($registration['household_number'] ?? '') !== '' || ($registration['address_line'] ?? '') !== ''): ?>
        <section class="onboarding-review-card">
            <div class="onboarding-review-head">
                <h2>Registration details</h2>
                <span class="onboarding-review-note">From your account</span>
            </div>
            <div class="onboarding-review-grid">
                <?php if (($registration['resident_code'] ?? '') !== ''): ?>
                    <div class="onboarding-review-item">
                        <span>Resident ID</span>
                        <strong><?= $esc($registration['resident_code']) ?></strong>
                    </div>
                <?php endif; ?>
                <?php if (($registration['email'] ?? '') !== ''): ?>
                    <div class="onboarding-review-item">
                        <span>Email</span>
                        <strong><?= $esc($registration['email']) ?></strong>
                    </div>
                <?php endif; ?>
                <?php if (($registration['household_number'] ?? '') !== ''): ?>
                    <div class="onboarding-review-item">
                        <span>Household</span>
                        <strong><?= $esc($registration['household_number']) ?></strong>
                    </div>
                <?php endif; ?>
                <?php if (($registration['address_line'] ?? '') !== ''): ?>
                    <div class="onboarding-review-item wide">
                        <span>Address</span>
                        <strong><?= $esc($registration['address_line']) ?></strong>
                    </div>
                <?php endif; ?>
            </div>
        </section>
    <?php endif; ?>
</div>

<form class="onboarding-form onboarding-confirm-form" method="post" action="<?= url('onboarding/review') ?>" novalidate>
    <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">

    <p class="onboarding-confirm-note">By completing your profile, you confirm that these details are correct and can be used for your barangay records.</p>

    <div class="onboarding-actions">
        <a class="btn btn-outline onboarding-back" href="<?= url('onboarding/details') ?>">Back</a>
        <button class="btn btn-primary btn-lg-form onboarding-next" type="submit">Save and finish</button>
    </div>
</form>
<?= $this->endSection() ?>
