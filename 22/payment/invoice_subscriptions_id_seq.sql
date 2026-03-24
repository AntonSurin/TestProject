create sequence payment.invoice_subscriptions_id_seq;

alter sequence payment.invoice_subscriptions_id_seq owner to postgres;

alter sequence payment.invoice_subscriptions_id_seq owned by payment.invoice_subscriptions.id;

