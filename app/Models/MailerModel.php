<?php

declare(strict_types=1);

namespace App\Models;

use DateTime;
use DateTimeImmutable;
use InvalidArgumentException;
use PDO;
use PDOException;
use RuntimeException;
use Throwable;
use PHPMailer\PHPMailer\Exception as MailException;
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP as SMTPClient;

class MailerModel extends BaseModel
{
public function send_email(string $to, string $subject, string $text, string $html = ''): array
{
    $recipient = trim(str_replace(["\r", "\n"], '', $to));
    if (!filter_var($recipient, FILTER_VALIDATE_EMAIL) || strlen($recipient) > 190) {
        log_line('mail.log', 'Invalid SMTP recipient address: ' . $recipient);
        return ['sent' => false, 'reason' => 'invalid_recipient'];
    }

    $host = trim(str_replace(["\r", "\n"], '', (string) env('SMTP_HOST', 'smtp.gmail.com')));
    if ($host === '') {
        $host = 'smtp.gmail.com';
    }
    $user = trim(str_replace(["\r", "\n"], '', (string) env('SMTP_USER', '')));
    $pass = (string) env('SMTP_PASS', '');
    $fromName = trim(str_replace(["\r", "\n"], ' ', (string) env('SMTP_FROM_NAME', 'e-Barangay Bucana')));
    if ($fromName === '') {
        $fromName = 'e-Barangay Bucana';
    }

    if (
        $user === ''
        || $pass === ''
        || $user === 'your.address@gmail.com'
        || str_starts_with($pass, 'replace-with')
        || str_starts_with($pass, 'your-')
    ) {
        log_line('mail.log', 'SMTP credentials are not configured.');
        return ['sent' => false, 'reason' => 'missing_credentials'];
    }

    if (!filter_var($user, FILTER_VALIDATE_EMAIL)) {
        log_line('mail.log', 'SMTP sender address is not a valid email address.');
        return ['sent' => false, 'reason' => 'invalid_sender'];
    }

    if (!class_exists(PHPMailer::class)) {
        log_line('mail.log', 'PHPMailer is not available. Upload the backend/vendor directory to deployment.');
        return ['sent' => false, 'reason' => 'mailer_unavailable'];
    }

    $subject = trim(str_replace(["\r", "\n"], ' ', $subject));
    if ($subject === '') {
        $subject = 'e-Barangay notification';
    }

    try {
        $mail = new PHPMailer(true);
        $mail->CharSet = PHPMailer::CHARSET_UTF8;
        $mail->isSMTP();
        $mail->Host = $host;
        $mail->SMTPAuth = true;
        $mail->Username = $user;
        $mail->Password = $pass;
        $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
        $mail->Port = 587;
        $mail->Timeout = 25;
        if (in_array(strtolower(trim((string) env('SMTP_DEBUG', '0'))), ['1', 'true', 'yes', 'on'], true)) {
            $mail->SMTPDebug = SMTPClient::DEBUG_SERVER;
            $mail->Debugoutput = static function (string $line, int $level): void {
                log_line('mail.log', 'SMTP debug [' . $level . ']: ' . str_replace(["\r", "\n"], ' ', $line));
            };
        }
        $mail->setFrom($user, $fromName);
        $mail->addAddress($recipient);
        $mail->addReplyTo($user, $fromName);
        $mail->Subject = $subject;
        $mail->isHTML($html !== '');
        $mail->Body = $html !== '' ? $html : $text;
        if ($html !== '') {
            $mail->AltBody = $text;
        }

        $mail->send();

        log_line('mail.log', 'SMTP message sent to ' . $recipient . ' via ' . $host . ':587');
        return ['sent' => true];
    } catch (MailException $exception) {
        $reason = str_replace(["\r", "\n"], ' ', $exception->getMessage());
        $info = isset($mail) ? str_replace(["\r", "\n"], ' ', (string) $mail->ErrorInfo) : '';
        log_line('mail.log', 'PHPMailer send failed for ' . $recipient . ': ' . $reason . ($info !== '' ? ' | ' . $info : ''));
        return ['sent' => false, 'reason' => 'smtp_error', 'error' => 'Unable to send email through the configured SMTP server.'];
    } catch (Throwable $exception) {
        $reason = str_replace(["\r", "\n"], ' ', $exception->getMessage());
        log_line('mail.log', 'Unexpected mailer failure for ' . $recipient . ': ' . $reason);
        return ['sent' => false, 'reason' => 'mailer_error', 'error' => 'Unable to send email right now.'];
    }
}
}
