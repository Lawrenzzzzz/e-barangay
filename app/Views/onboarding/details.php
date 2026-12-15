<?php
$sex = (string) ($values['sex'] ?? '');
$civilStatus = (string) ($values['civil_status'] ?? '');
$sexOptions = ['male' => 'Male', 'female' => 'Female'];
$civilStatusOptions = [
    'single' => 'Single',
    'married' => 'Married',
    'widowed' => 'Widowed',
    'separated' => 'Separated',
    'annulled' => 'Annulled',
];
?>
<?= $this->extend('onboarding/layout') ?>

<?= $this->section('content') ?>
<form class="onboarding-form" method="post" action="<?= url('onboarding/details') ?>" novalidate>
    <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">

    <div class="grid2">
        <label class="field">
            <span class="label">Date of birth</span>
            <input
                class="input<?= ! empty($errors['birth_date']) ? ' is-invalid' : '' ?>"
                type="date"
                name="birth_date"
                value="<?= $esc($values['birth_date'] ?? '') ?>"
                max="<?= $esc($today ?? date('Y-m-d')) ?>"
                autocomplete="bday"
                required
                <?= ! empty($errors['birth_date']) ? 'aria-invalid="true"' : '' ?>
            >
            <?php if (! empty($errors['birth_date'])): ?>
                <span class="field-error"><?= $esc($errors['birth_date']) ?></span>
            <?php endif; ?>
        </label>

        <label class="field">
            <span class="label">Sex</span>
            <select
                class="input<?= ! empty($errors['sex']) ? ' is-invalid' : '' ?>"
                name="sex"
                required
                <?= ! empty($errors['sex']) ? 'aria-invalid="true"' : '' ?>
            >
                <option value="">Select</option>
                <?php foreach ($sexOptions as $value => $label): ?>
                    <option value="<?= $esc($value) ?>"<?= $sex === $value ? ' selected' : '' ?>><?= $esc($label) ?></option>
                <?php endforeach; ?>
            </select>
            <?php if (! empty($errors['sex'])): ?>
                <span class="field-error"><?= $esc($errors['sex']) ?></span>
            <?php endif; ?>
        </label>

        <label class="field span-2">
            <span class="label">Civil status</span>
            <select
                class="input<?= ! empty($errors['civil_status']) ? ' is-invalid' : '' ?>"
                name="civil_status"
                required
                <?= ! empty($errors['civil_status']) ? 'aria-invalid="true"' : '' ?>
            >
                <option value="">Select</option>
                <?php foreach ($civilStatusOptions as $value => $label): ?>
                    <option value="<?= $esc($value) ?>"<?= $civilStatus === $value ? ' selected' : '' ?>><?= $esc($label) ?></option>
                <?php endforeach; ?>
            </select>
            <?php if (! empty($errors['civil_status'])): ?>
                <span class="field-error"><?= $esc($errors['civil_status']) ?></span>
            <?php endif; ?>
        </label>
    </div>

    <div class="onboarding-actions">
        <a class="btn btn-outline onboarding-back" href="<?= url(! empty($includeHousehold) ? 'onboarding/household' : 'onboarding/name') ?>">Back</a>
        <button class="btn btn-primary btn-lg-form onboarding-next" type="submit">Review my details</button>
    </div>
</form>
<?= $this->endSection() ?>
