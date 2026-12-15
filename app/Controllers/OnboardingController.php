<?php

namespace App\Controllers;

use App\Models\ResidentModel;
use DateTimeImmutable;

class OnboardingController extends LegacyController
{
    public function index(): string
    {
        [, $userId] = $this->requireOnboardingAccount();
        $this->redirectToCurrentStep($this->draftFor($userId));
        return '';
    }

    public function name(): string
    {
        [$account, $userId] = $this->requireOnboardingAccount();
        $draft = $this->draftFor($userId);
        $includeHousehold = $this->householdStepEnabled($draft);
        $values = $draft;
        $errors = [];
        $formError = '';

        if ($this->isPost()) {
            $posted = [
                'first_name' => $this->postText('first_name'),
                'middle_name' => $this->postText('middle_name'),
                'last_name' => $this->postText('last_name'),
                'suffix' => $this->postText('suffix'),
            ];
            $values = array_merge($draft, $posted);

            if (! $this->verifyFormCsrf()) {
                http_response_code(419);
                $formError = 'Your session has expired. Refresh the page and try again.';
            } else {
                $errors = $this->validateName(
                    $posted['first_name'],
                    $posted['middle_name'],
                    $posted['last_name'],
                    $posted['suffix']
                );

                if ($errors === []) {
                    $nextStep = $includeHousehold ? 2 : 3;
                    $draft = array_merge($draft, $posted, ['step' => $nextStep]);
                    $this->storeDraft($userId, $draft);
                    eb_redirect($includeHousehold ? 'onboarding/household' : 'onboarding/details');
                }
            }
        }

        return $this->renderOnboarding('onboarding/name', $account, $userId, [
            'title' => 'Your name',
            'step' => 1,
            'includeHousehold' => $includeHousehold,
            'heading' => "What's your legal name?",
            'sub' => 'Use the name on your valid ID so your barangay records stay accurate. You can review it on the last step.',
            'values' => $values,
            'errors' => $errors,
            'formError' => $formError,
        ]);
    }

    public function household(): string
    {
        [$account, $userId] = $this->requireOnboardingAccount();
        $draft = $this->draftFor($userId);
        $includeHousehold = $this->householdStepEnabled($draft);

        if (! $includeHousehold) {
            $this->redirectToCurrentStep($draft);
        }
        if ((int) ($draft['step'] ?? 1) < 2) {
            eb_redirect('onboarding/name');
        }

        $values = $draft;
        $errors = [];
        $formError = '';

        if ($this->isPost()) {
            $householdNumber = $this->postText('household_number');
            $parentName = $this->postText('parent_name');
            $values = array_merge($draft, [
                'household_number' => $householdNumber,
                'parent_name' => $parentName,
            ]);

            if (! $this->verifyFormCsrf()) {
                http_response_code(419);
                $formError = 'Your session has expired. Refresh the page and try again.';
            } else {
                $resolved = (new ResidentModel())->resolve_household_link($householdNumber, $parentName, $userId);
                if (($resolved['ok'] ?? false) !== true) {
                    $message = (string) ($resolved['error'] ?? 'Unable to link your parent household.');
                    if ($householdNumber !== '') {
                        $errors['household_number'] = $message;
                    } else {
                        $errors['parent_name'] = $message;
                    }
                } else {
                    $draft = array_merge($draft, [
                        'household_number' => $householdNumber,
                        'parent_name' => $parentName,
                        'step' => 3,
                    ]);
                    $this->storeDraft($userId, $draft);
                    eb_redirect('onboarding/details');
                }
            }
        }

        return $this->renderOnboarding('onboarding/household', $account, $userId, [
            'title' => 'Household',
            'step' => 2,
            'includeHousehold' => true,
            'heading' => "Link to your parent's household",
            'sub' => "Optional. Enter your parent's household number or full name so your name appears under their household. Leave both blank if you're not sure.",
            'values' => $values,
            'errors' => $errors,
            'formError' => $formError,
        ]);
    }

    public function details(): string
    {
        [$account, $userId] = $this->requireOnboardingAccount();
        $draft = $this->draftFor($userId);
        $includeHousehold = $this->householdStepEnabled($draft);
        $step = (int) ($draft['step'] ?? 1);
        if ($step < 2) {
            eb_redirect('onboarding/name');
        }
        if ($includeHousehold && $step < 3) {
            eb_redirect('onboarding/household');
        }

        $values = $draft;
        $errors = [];
        $formError = '';

        if ($this->isPost()) {
            $rawBirthDate = $this->postText('birth_date');
            $sex = strtolower($this->postText('sex'));
            $civilStatus = strtolower($this->postText('civil_status'));

            $parsedBirthDate = $this->parseBirthDate($rawBirthDate);
            $normalizedBirthDate = $parsedBirthDate ? $parsedBirthDate->format('Y-m-d') : '';
            $values = array_merge($draft, [
                'birth_date' => $normalizedBirthDate !== '' ? $normalizedBirthDate : $rawBirthDate,
                'sex' => $sex,
                'civil_status' => $civilStatus,
            ]);

            if (! $this->verifyFormCsrf()) {
                http_response_code(419);
                $formError = 'Your session has expired. Refresh the page and try again.';
            } else {
                if ($rawBirthDate === '') {
                    $errors['birth_date'] = 'Select your date of birth.';
                } elseif ($parsedBirthDate === null) {
                    $errors['birth_date'] = 'Enter a valid birth date.';
                } else {
                    $today = new DateTimeImmutable('today');
                    if ($parsedBirthDate > $today) {
                        $errors['birth_date'] = 'Birth date cannot be in the future.';
                    } elseif ($parsedBirthDate->diff($today)->y > 130) {
                        $errors['birth_date'] = 'Enter a valid birth date.';
                    }
                }

                if (! in_array($sex, ['male', 'female'], true)) {
                    $errors['sex'] = 'Select your sex.';
                }
                if (! in_array($civilStatus, ['single', 'married', 'widowed', 'separated', 'annulled'], true)) {
                    $errors['civil_status'] = 'Select your civil status.';
                }

                if ($errors === []) {
                    $draft = array_merge($draft, [
                        'birth_date' => $normalizedBirthDate,
                        'sex' => $sex,
                        'civil_status' => $civilStatus,
                        'step' => 4,
                    ]);
                    $this->storeDraft($userId, $draft);
                    eb_redirect('onboarding/review');
                }
            }
        }

        return $this->renderOnboarding('onboarding/details', $account, $userId, [
            'title' => 'About you',
            'step' => 3,
            'includeHousehold' => $includeHousehold,
            'heading' => 'Tell us a little about you',
            'sub' => 'These details appear on your barangay records and help staff verify your identity.',
            'values' => $values,
            'errors' => $errors,
            'formError' => $formError,
            'today' => (new DateTimeImmutable('today'))->format('Y-m-d'),
        ]);
    }

    public function review(): string
    {
        [$account, $userId] = $this->requireOnboardingAccount();
        $draft = $this->draftFor($userId);
        $includeHousehold = $this->householdStepEnabled($draft);
        $step = (int) ($draft['step'] ?? 1);
        if ($step < 4) {
            if ($step >= 3) {
                eb_redirect('onboarding/details');
            }
            if ($step === 2 && $includeHousehold) {
                eb_redirect('onboarding/household');
            }
            eb_redirect('onboarding/name');
        }

        $formError = '';

        if ($this->isPost()) {
            if (! $this->verifyFormCsrf()) {
                http_response_code(419);
                $formError = 'Your session has expired. Refresh the page and try again.';
            } else {
                $result = save_resident_profile($userId, [
                    'first_name' => (string) ($draft['first_name'] ?? ''),
                    'middle_name' => (string) ($draft['middle_name'] ?? ''),
                    'last_name' => (string) ($draft['last_name'] ?? ''),
                    'suffix' => (string) ($draft['suffix'] ?? ''),
                    'birth_date' => (string) ($draft['birth_date'] ?? ''),
                    'sex' => (string) ($draft['sex'] ?? ''),
                    'civil_status' => (string) ($draft['civil_status'] ?? ''),
                    'household_number' => $includeHousehold ? (string) ($draft['household_number'] ?? '') : '',
                    'parent_name' => $includeHousehold ? (string) ($draft['parent_name'] ?? '') : '',
                ]);

                if (($result['ok'] ?? false) === true) {
                    $this->clearDraft($userId);
                    $_SESSION['onboarding_completed_uid'] = $userId;
                    eb_redirect('onboarding/complete');
                }

                $formError = (string) ($result['error'] ?? 'We could not save your profile. Please try again.');
            }
        }

        return $this->renderOnboarding('onboarding/review', $account, $userId, [
            'title' => 'Review your details',
            'step' => 4,
            'includeHousehold' => $includeHousehold,
            'heading' => 'Does everything look right?',
            'sub' => 'Review your details before saving. You can go back and edit any step.',
            'review' => $this->reviewValues($draft),
            'household' => $this->householdReviewData($draft, $userId, $includeHousehold),
            'formError' => $formError,
        ]);
    }

    public function complete(): string
    {
        $account = active_account();
        if ($account === null) {
            eb_redirect('login');
        }

        $userId = (int) ($account['user_id'] ?? 0);
        $completedUserId = (int) ($_SESSION['onboarding_completed_uid'] ?? 0);
        if ($userId < 1 || $completedUserId !== $userId) {
            eb_redirect('dashboard');
        }

        unset($_SESSION['onboarding_completed_uid']);
        if (resident_needs_profile($userId)) {
            eb_redirect('onboarding');
        }

        $payload = resident_profile_payload($userId);
        $profile = $payload['profile'] ?? [];
        $firstName = trim((string) ($profile['first_name'] ?? ''));
        $heading = $firstName !== '' ? "You're all set, {$firstName}." : "You're all set.";
        $registration = $this->registrationDetails($userId);

        return $this->renderOnboarding('onboarding/complete', $account, $userId, [
            'title' => 'Profile complete',
            'heading' => $heading,
            'sub' => 'Your resident profile is complete. You can now request documents, track requests, and receive barangay updates.',
            'hideSteps' => true,
            'includeHousehold' => false,
            'eyebrow' => 'Profile complete',
            'residentCode' => $registration['resident_code'],
        ]);
    }

    public function logout(): string
    {
        if ($this->isPost() && $this->verifyFormCsrf()) {
            sign_out_user();
            eb_redirect('login');
        }
        eb_redirect('onboarding');
    }

    private function requireOnboardingAccount(): array
    {
        $account = active_account();
        if ($account === null) {
            eb_redirect('login');
        }

        $roleCode = (string) ($account['role_code'] ?? '');
        if (in_array($roleCode, ['admin', 'captain', 'super_admin'], true)) {
            eb_redirect('admin/dashboard');
        }
        if (in_array($roleCode, ['official', 'staff', 'kagawad', 'secretary', 'treasurer'], true)) {
            eb_redirect('official/dashboard');
        }

        $userId = (int) ($account['user_id'] ?? 0);
        if ($userId < 1) {
            eb_redirect('login');
        }
        if (! resident_needs_profile($userId)) {
            eb_redirect('dashboard');
        }

        return [$account, $userId];
    }

    private function redirectToCurrentStep(array $draft): void
    {
        $step = (int) ($draft['step'] ?? 1);
        if ($step >= 4) {
            eb_redirect('onboarding/review');
        }
        if ($step >= 3) {
            eb_redirect('onboarding/details');
        }
        if ($step === 2) {
            eb_redirect($this->householdStepEnabled($draft) ? 'onboarding/household' : 'onboarding/details');
        }
        eb_redirect('onboarding/name');
    }

    private function householdStepEnabled(array $draft): bool
    {
        return strtolower(trim((string) ($draft['resident_type'] ?? ''))) !== 'parent';
    }

    private function renderOnboarding(string $view, array $account, int $userId, array $data): string
    {
        $esc = static function ($value): string {
            return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
        };

        return view($view, array_merge([
            'esc' => $esc,
            'csrf' => eb_csrf_token(),
            'registration' => $this->registrationDetails($userId),
            'signedInEmail' => (string) ($account['email'] ?? ''),
        ], $data));
    }

    private function registrationDetails(int $userId): array
    {
        $payload = resident_profile_payload($userId);
        $profile = $payload['profile'] ?? [];

        return [
            'resident_code' => (string) ($profile['resident_code'] ?? ''),
            'email' => (string) ($profile['email'] ?? ''),
            'household_number' => (string) ($profile['household_number'] ?? ''),
            'address_line' => (string) ($profile['address_line'] ?? ''),
        ];
    }

    private function draftFor(int $userId): array
    {
        $existing = $_SESSION['onboarding_drafts'][$userId] ?? null;
        if (is_array($existing)) {
            return $existing;
        }

        $payload = resident_profile_payload($userId);
        $profile = $payload['profile'] ?? [];
        $birthDate = $this->parseBirthDate((string) ($profile['birth_date'] ?? ''));
        $draft = [
            'first_name' => trim((string) ($profile['first_name'] ?? '')),
            'middle_name' => trim((string) ($profile['middle_name'] ?? '')),
            'last_name' => trim((string) ($profile['last_name'] ?? '')),
            'suffix' => trim((string) ($profile['suffix'] ?? '')),
            'birth_date' => $birthDate ? $birthDate->format('Y-m-d') : '',
            'sex' => strtolower(trim((string) ($profile['sex'] ?? ''))),
            'civil_status' => strtolower(trim((string) ($profile['civil_status'] ?? ''))),
            'household_number' => trim((string) ($profile['household_number'] ?? '')),
            'parent_name' => '',
            'resident_type' => strtolower(trim((string) ($profile['resident_type'] ?? ''))),
            'step' => 1,
        ];

        $this->storeDraft($userId, $draft);
        return $draft;
    }

    private function storeDraft(int $userId, array $draft): void
    {
        if (! isset($_SESSION['onboarding_drafts']) || ! is_array($_SESSION['onboarding_drafts'])) {
            $_SESSION['onboarding_drafts'] = [];
        }
        $_SESSION['onboarding_drafts'][$userId] = $draft;
    }

    private function clearDraft(int $userId): void
    {
        unset($_SESSION['onboarding_drafts'][$userId]);
    }

    private function validateName(string $firstName, string $middleName, string $lastName, string $suffix): array
    {
        $errors = [];
        $namePattern = "/^[\p{L}\s.'-]+$/u";

        if ($firstName === '') {
            $errors['first_name'] = 'Enter your first name.';
        } elseif (mb_strlen($firstName) > 80 || ! preg_match($namePattern, $firstName)) {
            $errors['first_name'] = 'Enter a valid first name.';
        }

        if ($lastName === '') {
            $errors['last_name'] = 'Enter your last name.';
        } elseif (mb_strlen($lastName) > 80 || ! preg_match($namePattern, $lastName)) {
            $errors['last_name'] = 'Enter a valid last name.';
        }

        if ($middleName !== '' && (mb_strlen($middleName) > 80 || ! preg_match($namePattern, $middleName))) {
            $errors['middle_name'] = 'Enter a valid middle name.';
        }

        if ($suffix !== '' && (mb_strlen($suffix) > 20 || ! preg_match("/^[\p{L}.'-]+$/u", $suffix))) {
            $errors['suffix'] = 'Enter a valid suffix.';
        }

        return $errors;
    }

    private function reviewValues(array $draft): array
    {
        $fullName = implode(' ', array_filter([
            trim((string) ($draft['first_name'] ?? '')),
            trim((string) ($draft['middle_name'] ?? '')),
            trim((string) ($draft['last_name'] ?? '')),
            trim((string) ($draft['suffix'] ?? '')),
        ], static fn (string $part): bool => $part !== ''));

        $birthDate = $this->parseBirthDate((string) ($draft['birth_date'] ?? ''));
        $sex = (string) ($draft['sex'] ?? '');
        $civilStatus = (string) ($draft['civil_status'] ?? '');

        return [
            'full_name' => $fullName !== '' ? $fullName : '—',
            'first_name' => (string) ($draft['first_name'] ?? ''),
            'middle_name' => (string) ($draft['middle_name'] ?? ''),
            'last_name' => (string) ($draft['last_name'] ?? ''),
            'suffix' => (string) ($draft['suffix'] ?? ''),
            'birth_date' => $birthDate ? $birthDate->format('F j, Y') : '—',
            'sex' => $sex !== '' ? ucfirst($sex) : '—',
            'civil_status' => $civilStatus !== '' ? ucfirst($civilStatus) : '—',
        ];
    }

    private function householdReviewData(array $draft, int $userId, bool $includeHousehold): array
    {
        if (! $includeHousehold) {
            return ['show' => false];
        }

        $householdNumber = trim((string) ($draft['household_number'] ?? ''));
        $parentName = trim((string) ($draft['parent_name'] ?? ''));
        if ($householdNumber === '' && $parentName === '') {
            return [
                'show' => true,
                'linked' => false,
                'parent_name' => '',
                'household_number' => '',
                'address_line' => '',
                'error' => '',
            ];
        }

        $resolved = (new ResidentModel())->resolve_household_link($householdNumber, $parentName, $userId);
        if (($resolved['ok'] ?? false) === true && is_array($resolved['parent'] ?? null)) {
            $parent = $resolved['parent'];
            return [
                'show' => true,
                'linked' => true,
                'parent_name' => (string) ($parent['full_name'] ?? ''),
                'household_number' => (string) ($parent['household_number'] ?? ''),
                'address_line' => (string) ($parent['address_line'] ?? ''),
                'error' => '',
            ];
        }

        return [
            'show' => true,
            'linked' => false,
            'parent_name' => $parentName,
            'household_number' => $householdNumber,
            'address_line' => '',
            'error' => (string) ($resolved['error'] ?? 'Unable to verify this household.'),
        ];
    }

    private function parseBirthDate(string $raw): ?DateTimeImmutable
    {
        $raw = trim($raw);
        if ($raw === '') {
            return null;
        }

        if (preg_match('/^(\d{4})-(\d{2})-(\d{2})$/', $raw, $matches)) {
            $year = (int) $matches[1];
            $month = (int) $matches[2];
            $day = (int) $matches[3];
        } elseif (preg_match('/^(\d{1,2})[\/\-.](\d{1,2})[\/\-.](\d{4})$/', $raw, $matches)) {
            $month = (int) $matches[1];
            $day = (int) $matches[2];
            $year = (int) $matches[3];
        } else {
            return null;
        }

        if (! checkdate($month, $day, $year)) {
            return null;
        }

        $date = DateTimeImmutable::createFromFormat('!Y-m-d', sprintf('%04d-%02d-%02d', $year, $month, $day));
        return $date instanceof DateTimeImmutable ? $date : null;
    }

    private function isPost(): bool
    {
        return ($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST';
    }

    private function postText(string $key): string
    {
        $value = $_POST[$key] ?? '';
        return is_string($value) ? trim($value) : '';
    }

    private function verifyFormCsrf(): bool
    {
        $token = $_POST['csrf_token'] ?? '';
        return is_string($token) && $token !== '' && hash_equals(eb_csrf_token(), $token);
    }
}
