<?= $this->extend('onboarding/layout') ?>

<?= $this->section('content') ?>
<form class="onboarding-form" method="post" action="<?= url('onboarding/name') ?>" novalidate>
    <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">

    <div class="grid2">
        <label class="field">
            <span class="label">First name</span>
            <input
                class="input<?= ! empty($errors['first_name']) ? ' is-invalid' : '' ?>"
                type="text"
                name="first_name"
                value="<?= $esc($values['first_name'] ?? '') ?>"
                autocomplete="given-name"
                maxlength="80"
                placeholder="Juan"
                required
                <?= ! empty($errors['first_name']) ? 'aria-invalid="true"' : '' ?>
            >
            <?php if (! empty($errors['first_name'])): ?>
                <span class="field-error"><?= $esc($errors['first_name']) ?></span>
            <?php endif; ?>
        </label>

        <label class="field">
            <span class="label">Middle name</span>
            <input
                class="input<?= ! empty($errors['middle_name']) ? ' is-invalid' : '' ?>"
                type="text"
                name="middle_name"
                value="<?= $esc($values['middle_name'] ?? '') ?>"
                autocomplete="additional-name"
                maxlength="80"
                placeholder="Optional"
                <?= ! empty($errors['middle_name']) ? 'aria-invalid="true"' : '' ?>
            >
            <?php if (! empty($errors['middle_name'])): ?>
                <span class="field-error"><?= $esc($errors['middle_name']) ?></span>
            <?php endif; ?>
        </label>

        <label class="field">
            <span class="label">Last name</span>
            <input
                class="input<?= ! empty($errors['last_name']) ? ' is-invalid' : '' ?>"
                type="text"
                name="last_name"
                value="<?= $esc($values['last_name'] ?? '') ?>"
                autocomplete="family-name"
                maxlength="80"
                placeholder="Dela Cruz"
                required
                <?= ! empty($errors['last_name']) ? 'aria-invalid="true"' : '' ?>
            >
            <?php if (! empty($errors['last_name'])): ?>
                <span class="field-error"><?= $esc($errors['last_name']) ?></span>
            <?php endif; ?>
        </label>

        <label class="field">
            <span class="label">Suffix</span>
            <input
                class="input<?= ! empty($errors['suffix']) ? ' is-invalid' : '' ?>"
                type="text"
                name="suffix"
                value="<?= $esc($values['suffix'] ?? '') ?>"
                autocomplete="honorific-suffix"
                maxlength="20"
                placeholder="e.g. Jr., III"
                <?= ! empty($errors['suffix']) ? 'aria-invalid="true"' : '' ?>
            >
            <?php if (! empty($errors['suffix'])): ?>
                <span class="field-error"><?= $esc($errors['suffix']) ?></span>
            <?php endif; ?>
        </label>
    </div>

    <div class="onboarding-actions">
        <button class="btn btn-primary btn-lg-form onboarding-next" type="submit">Continue to details</button>
    </div>
</form>
<?= $this->endSection() ?>
