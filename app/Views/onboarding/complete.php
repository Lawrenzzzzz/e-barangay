<?= $this->extend('onboarding/layout') ?>

<?= $this->section('content') ?>
<div class="onboarding-success">
    <div class="success-mark" aria-hidden="true">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M20 6 9 17l-5-5"/>
        </svg>
    </div>

    <div class="okbox onboarding-okbox">
        <strong><?= ($residentCode ?? '') !== '' ? 'Resident ID ' . $esc($residentCode) : 'Profile saved' ?></strong>
        <span>Your details are saved. You can update them anytime from Settings.</span>
    </div>

    <a class="btn btn-primary btn-lg-form btn-full onboarding-next" href="<?= url('dashboard') ?>">Go to Dashboard</a>
</div>
<?= $this->endSection() ?>
