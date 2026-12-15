<?php
declare(strict_types=1);
?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Terms and Service | e-Barangay Bucana</title>
    <link rel="icon" type="image/png" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
    <link rel="apple-touch-icon" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
    <meta name="description" content="Terms governing the use of the e-Barangay Bucana resident portal.">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,400;0,9..144,600&family=Manrope:wght@400;500;600;700;800&display=swap">
    <link rel="stylesheet" href="<?= url('assets/auth/styles.css') ?>">
    <link rel="stylesheet" href="<?= url('assets/auth/auth.css') . '?v=' . filemtime(FCPATH . 'assets/auth/auth.css') ?>">
</head>
<body>
<main class="terms-shell">
    <header class="terms-header">
        <a class="mobile-brand terms-brand" href="<?= home_url() ?>">
            <span class="brand-mark">
                <svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.1 1.1 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z"/>
                    <path d="m9 12 2 2 4-4"/>
                </svg>
            </span>
            <span>
                <strong>e-Barangay</strong>
                <small>Bucana · Nasugbu</small>
            </span>
        </a>
        <p class="eyebrow"><span class="rule" aria-hidden="true"></span>Resident portal</p>
        <h1>Terms and Service</h1>
        <p>These terms govern your access to and use of the e-Barangay Bucana online services.</p>
        <p class="terms-updated">Effective date: <time datetime="2026-12-16">December 16, 2026</time></p>
    </header>

    <article class="terms-content">
        <section>
            <h2>1. Acceptance of these terms</h2>
            <p>By creating an account or using the e-Barangay Bucana portal, you agree to these Terms of Service and all applicable laws and barangay policies. If you do not agree, do not create an account or use the portal.</p>
        </section>

        <section>
            <h2>2. Eligibility and registration</h2>
            <p>You must be a resident of Barangay Bucana or otherwise eligible to use its services. You must provide accurate and current information, keep your account secure, and notify the barangay office of any unauthorized use of your account. A parent or legal guardian may register an eligible child and must ensure that the information provided is accurate.</p>
        </section>

        <section>
            <h2>3. Personal information and privacy</h2>
            <p>Information you submit is collected and processed for verification, account administration, delivery of online services, communication of announcements, and other legitimate public-sector purposes. You authorize the barangay to validate the information required to process your requests. Personal information will be handled in accordance with applicable Philippine laws and barangay privacy and data-protection policies.</p>
        </section>

        <section>
            <h2>4. Permitted use of the portal</h2>
            <p>You may use the portal only for lawful, personal, and legitimate barangay-related purposes. You must not:
            </p>
            <ul>
                <li>submit false, misleading, or fraudulent information;</li>
                <li>access or use another resident's account or information without authorization;</li>
                <li>attempt to disrupt, overload, probe, or gain unauthorized access to the portal;</li>
                <li>copy, reverse engineer, misuse, or commercially exploit the portal; or</li>
                <li>upload malicious code or use the portal for unlawful or harmful activity.</li>
            </ul>
        </section>

        <section>
            <h2>5. Online services and requests</h2>
            <p>The portal is a convenience channel and does not guarantee that every service, request, transaction, or response will be available continuously. Requests may require verification, supporting documents, payment of applicable fees, or confirmation by authorized barangay personnel. The portal's status or submission of a request does not itself constitute approval, issuance, or completion of the requested service.</p>
        </section>

        <section>
            <h2>6. Security and account responsibility</h2>
            <p>You are responsible for activity performed through your account and for keeping your password and verification codes confidential. You must not share your credentials. The barangay may take reasonable measures to protect its systems, but you should promptly report suspected account compromise, inaccurate information, or unauthorized transactions.</p>
        </section>

        <section>
            <h2>7. Intellectual property</h2>
            <p>The portal's software, design, text, logos, and other materials belong to the barangay or their respective owners. No right or license is granted except the limited right to use the portal under these terms. Public-sector records and announcements remain subject to applicable law and official verification.</p>
        </section>

        <section>
            <h2>8. Suspension and termination</h2>
            <p>You may stop using the portal at any time. The barangay may suspend, limit, or close an account when necessary to protect the portal, comply with law, investigate misuse, correct inaccurate records, or enforce these terms. Where appropriate, the account holder will be notified of the reason and available next steps.</p>
        </section>

        <section>
            <h2>9. Disclaimers and limitation of liability</h2>
            <p>To the extent permitted by law, the portal is provided on an “as is” and “as available” basis. The barangay does not guarantee that the portal will always be uninterrupted, error-free, or available. The portal does not replace official documents, legal advice, or the exercise of discretion by authorized barangay personnel. The barangay will not be liable for indirect or consequential losses to the extent such limitation is lawful.</p>
        </section>

        <section>
            <h2>10. Changes to these terms</h2>
            <p>These terms may be updated to reflect changes in the portal, services, or applicable law. The effective date on this page identifies the current version. Continued use of the portal after an update means that you accept the revised terms.</p>
        </section>

        <section>
            <h2>11. Governing law and contact</h2>
            <p>These terms are governed by the laws of the Republic of the Philippines and applicable local ordinances and issuances. Questions, concerns, or requests concerning these terms may be directed to the Office of the Punong Barangay, Barangay Bucana, Nasugbu, Batangas.</p>
        </section>
    </article>

    <footer class="terms-footer">
        <a class="btn btn-primary" href="<?= url('signup') ?>">Create an account</a>
        <a class="btn btn-outline" href="<?= home_url() ?>">Back to home</a>
    </footer>
</main>
</body>
</html>
