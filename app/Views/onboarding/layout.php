<?php
$esc = $esc ?? static function ($value): string {
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
};
$csrf = $csrf ?? '';
$registration = $registration ?? [];
$signedInEmail = $signedInEmail ?? '';
$title = $title ?? 'Profile setup';
$heading = $heading ?? '';
$sub = $sub ?? '';
$step = isset($step) ? (int) $step : 1;
$hideSteps = $hideSteps ?? false;
$includeHousehold = $includeHousehold ?? false;
$allSteps = [
    1 => ['label' => 'Name', 'path' => 'onboarding/name'],
    2 => ['label' => 'Household', 'path' => 'onboarding/household'],
    3 => ['label' => 'Details', 'path' => 'onboarding/details'],
    4 => ['label' => 'Review', 'path' => 'onboarding/review'],
];
$steps = $includeHousehold ? $allSteps : [1 => $allSteps[1], 3 => $allSteps[3], 4 => $allSteps[4]];
$currentOrdinal = 1;
$currentLabel = reset($steps)['label'] ?? '';
$ordinal = 0;
foreach ($steps as $stepNumber => $stepItem) {
    $ordinal++;
    if ($stepNumber === $step) {
        $currentOrdinal = $ordinal;
        $currentLabel = $stepItem['label'];
        break;
    }
    if ($stepNumber > $step) {
        $currentOrdinal = max(1, $ordinal - 1);
        $currentLabel = array_values($steps)[$currentOrdinal - 1]['label'] ?? $currentLabel;
        break;
    }
}
$eyebrow = $eyebrow ?? ('Step ' . $currentOrdinal . ' of ' . count($steps) . ' — ' . $currentLabel);
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="<?= $esc($csrf) ?>">
    <title><?= $esc($title) ?> | e-Barangay Bucana</title>
    <link rel="icon" type="image/png" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
    <link rel="apple-touch-icon" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
    <meta name="description" content="Complete your resident profile for e-Barangay Bucana.">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,400;0,9..144,600;1,9..144,400;1,9..144,600&family=Manrope:wght@400;500;600;700;800&display=swap">
    <link rel="stylesheet" href="<?= url('assets/auth/styles.css') ?>">
    <link rel="stylesheet" href="<?= url('assets/auth/auth.css') . '?v=' . filemtime(FCPATH . 'assets/auth/auth.css') ?>">
    <link rel="stylesheet" href="<?= url('assets/auth/onboarding.css') . '?v=' . filemtime(FCPATH . 'assets/auth/onboarding.css') ?>">
</head>
<body>
<main class="auth-shell onboarding-shell">
    <aside class="auth-brand" aria-label="About the e-Barangay portal">
        <img class="brand-photo" src="<?= url('assets/auth/barangay-hall.jpg') ?>" alt="" width="1600" height="1000">
        <div class="brand-scrim" aria-hidden="true"></div>
        <div class="brand-content">
            <a class="brand" href="<?= home_url() ?>">
                <span class="brand-mark">
                    <svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z"/>
                        <path d="m9 12 2 2 4-4"/>
                    </svg>
                </span>
                <span class="brand-text">
                    <strong>e-Barangay</strong>
                    <small>Bucana · Nasugbu</small>
                </span>
            </a>

            <div class="brand-copy">
                <?php if ($hideSteps): ?>
                    <p class="eyebrow"><span class="rule" aria-hidden="true"></span>Welcome to e-Barangay</p>
                    <h2>Ready when<br><em>you are.</em></h2>
                    <p class="brand-lead">Your resident profile is complete. Request documents, follow announcements, and stay connected with Barangay Bucana.</p>
                <?php else: ?>
                    <p class="eyebrow"><span class="rule" aria-hidden="true"></span>Resident profile setup</p>
                    <h2>Almost there,<br><em>ka-barangay.</em></h2>
                    <p class="brand-lead">Complete your resident profile so Barangay Bucana can keep accurate records and serve you faster.</p>
                <?php endif; ?>

                <?php if (($registration['resident_code'] ?? '') !== '' || ($registration['email'] ?? '') !== '' || ($registration['household_number'] ?? '') !== '' || ($registration['address_line'] ?? '') !== ''): ?>
                    <ul class="trust onboarding-trust" aria-label="Your registration details">
                        <?php if (($registration['resident_code'] ?? '') !== ''): ?>
                            <li>
                                <span class="trust-mark" aria-hidden="true">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg>
                                </span>
                                <span>Resident ID <strong><?= $esc($registration['resident_code']) ?></strong></span>
                            </li>
                        <?php endif; ?>
                        <?php if (($registration['email'] ?? '') !== ''): ?>
                            <li>
                                <span class="trust-mark" aria-hidden="true">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg>
                                </span>
                                <span>Email <strong><?= $esc($registration['email']) ?></strong></span>
                            </li>
                        <?php endif; ?>
                        <?php if (($registration['household_number'] ?? '') !== ''): ?>
                            <li>
                                <span class="trust-mark" aria-hidden="true">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg>
                                </span>
                                <span>Household <strong><?= $esc($registration['household_number']) ?></strong></span>
                            </li>
                        <?php endif; ?>
                        <?php if (($registration['address_line'] ?? '') !== ''): ?>
                            <li>
                                <span class="trust-mark" aria-hidden="true">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M20 6 9 17l-5-5"/></svg>
                                </span>
                                <span>Address <strong><?= $esc($registration['address_line']) ?></strong></span>
                            </li>
                        <?php endif; ?>
                    </ul>
                <?php endif; ?>
            </div>

            <div class="brand-foot">
                <span>Office of the Punong Barangay</span>
                <span>Bayan ng Nasugbu, Batangas</span>
            </div>
        </div>
    </aside>

    <section class="auth-side">
        <div class="auth-top onboarding-top">
            <span class="onboarding-signed-in">Signed in as <strong><?= $esc($signedInEmail) ?></strong></span>
            <form class="onboarding-signout" method="post" action="<?= url('onboarding/logout') ?>">
                <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">
                <button class="link-button onboarding-signout-btn" type="submit">Sign out</button>
            </form>
        </div>

        <div class="auth-center">
            <div class="auth-card onboarding-card">
                <a class="mobile-brand" href="<?= home_url() ?>">
                    <span class="brand-mark">
                        <svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z"/>
                            <path d="m9 12 2 2 4-4"/>
                        </svg>
                    </span>
                    <span>
                        <strong>e-Barangay</strong>
                        <small>Bucana · Nasugbu</small>
                    </span>
                </a>

                <header class="auth-head onboarding-head">
                    <p class="eyebrow"><span class="rule" aria-hidden="true"></span><?= $esc($eyebrow) ?></p>
                    <h1><?= $esc($heading) ?></h1>
                    <p class="onboarding-lead"><?= $esc($sub) ?></p>
                </header>

                <?php if (! $hideSteps): ?>
                    <ol class="onboarding-steps" aria-label="Profile setup steps">
                        <?php $position = 0; ?>
                        <?php foreach ($steps as $number => $item): ?>
                            <?php
                            $position++;
                            $state = $number < $step ? 'done' : ($number === $step ? 'current' : 'upcoming');
                            $isCurrent = $number === $step;
                            ?>
                            <li class="onboarding-step is-<?= $state ?>"<?= $isCurrent ? ' aria-current="step"' : '' ?>>
                                <?php if ($number < $step): ?>
                                    <a class="onboarding-step-link" href="<?= url($item['path']) ?>">
                                        <span class="onboarding-step-bar"></span>
                                        <span class="onboarding-step-label"><span class="onboarding-step-no"><?= $position ?></span><?= $esc($item['label']) ?></span>
                                    </a>
                                <?php else: ?>
                                    <span class="onboarding-step-link">
                                        <span class="onboarding-step-bar"></span>
                                        <span class="onboarding-step-label"><span class="onboarding-step-no"><?= $position ?></span><?= $esc($item['label']) ?></span>
                                    </span>
                                <?php endif; ?>
                            </li>
                        <?php endforeach; ?>
                    </ol>
                <?php endif; ?>

                <?php if (! empty($formError)): ?>
                    <p class="err onboarding-alert" role="alert"><?= $esc($formError) ?></p>
                <?php endif; ?>

                <?= $this->renderSection('content') ?>

                <p class="secure-note">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <rect x="3" y="11" width="18" height="11" rx="2"/>
                        <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                    </svg>
                    Your information is private and only visible to authorized barangay staff.
                </p>
            </div>
        </div>

        <footer class="auth-foot">
            <span>&copy; <?= date('Y') ?> Barangay Bucana</span>
            <span class="dot" aria-hidden="true"></span>
            <a href="#">Privacy</a>
            <span class="dot" aria-hidden="true"></span>
            <a href="#">Accessibility</a>
        </footer>
    </section>
</main>
</body>
</html>
