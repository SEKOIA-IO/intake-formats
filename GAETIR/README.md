# Gaetir

[Gaetir](https://gaetir.com/) provides email security analysis for Microsoft 365.
This integration receives email decisions and observed mailbox feedback over HTTPS.

## Gaetir Email Security

The `gaetir-email` format accepts `gaetir.decision.v2` and `gaetir.feedback.v1`.
It maps email addresses, subjects, attachment metadata and indicators to ECS fields,
and retains Gaetir verdicts, mailbox actions and feedback attributes.
Threat decisions are alerts. Processing and mailbox action failures use
`event.outcome: failure` and `error.*`; incomplete inspection remains a distinct class.

Configure the Sekoia HTTPS live feed in Gaetir with the intake key. Disclosure choices
are applied by Gaetir before sending; the parser normalizes the fields it receives.
Email bodies and attachment contents are not sent.

The fixtures include anonymised events derived from real benign and phishing emails,
plus focused parser edge cases. Attachment names and identities use replacement values.

Contact: support@gaetir.com.
