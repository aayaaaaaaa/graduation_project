CREATE TABLE authorizations (
  `id` INT AUTO_INCREMENT PRIMARY KEY,

  `user_id` INT NOT NULL,              -- معرف المستخدم المرتبط بجدول users
  `lawyer_id` INT NOT NULL,            -- معرف المحامي المرتبط بجدول lawyers

  `case_description` TEXT,             -- شرح القضية
  `payment_method` VARCHAR(100),       -- طريقة الدفع (مثل PayPal، نقدًا، حوالة)
  `payment_amount` DECIMAL(10,2),      -- قيمة الدفع
  `transaction_number` VARCHAR(100),   -- رقم عملية الدفع

  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

  -- ربط المفتاحين الأجنبيين
  FOREIGN KEY (`user_id`) REFERENCES users(`id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

  FOREIGN KEY (`lawyer_id`) REFERENCES lawyers(`id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE lawyers_accounts (
  `id` INT AUTO_INCREMENT PRIMARY KEY,

  `lawyer_id` INT NOT NULL,                 -- معرف المحامي
  `account_name` VARCHAR(255) NOT NULL,     -- اسم الحساب
  `balance` DECIMAL(12,2) DEFAULT 0.00,     -- الرصيد الحالي
  `account_number` VARCHAR(100) NOT NULL,   -- رقم الحساب

  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

  FOREIGN KEY (`lawyer_id`) REFERENCES lawyers(`id`)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);