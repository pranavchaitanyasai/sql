select * from telcocustomerchurn;
-- regularexpraCTION
select *from telcocustomerchurn  where PaymentMethod regexp'^e';

select count(*) from telcocustomerchurn  where PaymentMethod regexp'^e';
-- multipul expation
-- using like
select*from  telcocustomerchurn where PaymentMethod like'M%' or PaymentMethod like'B%' or PaymentMethod like'E%';
-- using regular
select count(*) from telcocustomerchurn where PaymentMethod regexp'[MBE]';
-- range
select * from telcocustomerchurn where PaymentMethod regexp'[A-Z]';