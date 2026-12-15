<?= $this->extend('onboarding/layout') ?>

<?= $this->section('content') ?>
<form class="onboarding-form" method="post" action="<?= url('onboarding/household') ?>" novalidate>
    <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">

    <p class="onboarding-confirm-note onboarding-form-note">This step is optional. Enter your parent's household number or full name so your name appears under their household. If you leave both fields blank, your profile will still be saved.</p>

    <div class="grid2">
        <label class="field">
            <span class="label">Household number</span>
            <input
                class="input<?= ! empty($errors['household_number']) ? ' is-invalid' : '' ?>"
                type="text"
                name="household_number"
                value="<?= $esc($values['household_number'] ?? '') ?>"
                autocomplete="off"
                maxlength="40"
                placeholder="Optional"
                <?= ! empty($errors['household_number']) ? 'aria-invalid="true"' : '' ?>
            >
            <?php if (! empty($errors['household_number'])): ?>
                <span class="field-error"><?= $esc($errors['household_number']) ?></span>
            <?php endif; ?>
        </label>

        <label class="field">
            <span class="label">Parent's full name</span>
            <input
                class="input<?= ! empty($errors['parent_name']) ? ' is-invalid' : '' ?>"
                type="text"
                name="parent_name"
                value="<?= $esc($values['parent_name'] ?? '') ?>"
                autocomplete="off"
                maxlength="150"
                placeholder="Optional"
                <?= ! empty($errors['parent_name']) ? 'aria-invalid="true"' : '' ?>
            >
            <?php if (! empty($errors['parent_name'])): ?>
                <span class="field-error"><?= $esc($errors['parent_name']) ?></span>
            <?php endif; ?>
        </label>
    </div>

    <div class="onboarding-actions">
        <a class="btn btn-outline onboarding-back" href="<?= url('onboarding/name') ?>">Back</a>
        <button class="btn btn-primary btn-lg-form onboarding-next" type="submit">Continue to details</button>
    </div>
</form>
<?= $this->endSection() ?>
