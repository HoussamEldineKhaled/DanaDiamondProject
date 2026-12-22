CREATE TABLE [user] (
  [id] int PRIMARY KEY,
  [first_name] nvarchar(255) NOT NULL,
  [last_name] nvarchar(255) NOT NULL,
  [phone_number] nvarchar(255) UNIQUE NOT NULL,
  [is_admin] bool NOT NULL
)
GO

CREATE TABLE [address] (
  [id] int PRIMARY KEY,
  [user_id] int UNIQUE,
  [city_town] nvarchar(255) NOT NULL,
  [area] nvarchar(255) NOT NULL,
  [street] nvarchar(255) NOT NULL,
  [building_name] nvarchar(255) NOT NULL,
  [floor_number] int
)
GO

CREATE TABLE [order] (
  [id] int PRIMARY KEY,
  [user_id] int NOT NULL,
  [address_id] int NOT NULL,
  [status] int NOT NULL,
  [delivery_time] datetime NOT NULL,
  [order_type] nvarchar(255) CHECK ([order_type] IN ('diamond_paintings', 'tools', 'storage', 'frames')) NOT NULL
)
GO

CREATE TABLE [product] (
  [id] int PRIMARY KEY,
  [product_name] nvarchar(255) NOT NULL,
  [product_category] nvarchar(255) NOT NULL,
  [price] decimal(10,2) NOT NULL,
  [total_number_available] int NOT NULL
)
GO

CREATE TABLE [order_product] (
  [order_id] int NOT NULL,
  [product_id] int NOT NULL,
  [quantity] int NOT NULL,
  [unit_price] decimal(10,2) NOT NULL
)
GO

CREATE TABLE [rating] (
  [id] int PRIMARY KEY,
  [user_id] int NOT NULL,
  [product_id] int NOT NULL,
  [value] nvarchar(255) CHECK ([value] IN ('one', 'two', 'three', 'four', 'five')) NOT NULL,
  [rating_time] datetime NOT NULL
)
GO

ALTER TABLE [address] ADD FOREIGN KEY ([user_id]) REFERENCES [user] ([id])
GO

ALTER TABLE [order] ADD FOREIGN KEY ([user_id]) REFERENCES [user] ([id])
GO

ALTER TABLE [order] ADD FOREIGN KEY ([address_id]) REFERENCES [address] ([id])
GO

ALTER TABLE [order_product] ADD FOREIGN KEY ([order_id]) REFERENCES [order] ([id])
GO

ALTER TABLE [order_product] ADD FOREIGN KEY ([product_id]) REFERENCES [product] ([id])
GO

ALTER TABLE [rating] ADD FOREIGN KEY ([user_id]) REFERENCES [user] ([id])
GO

ALTER TABLE [rating] ADD FOREIGN KEY ([product_id]) REFERENCES [product] ([id])
GO
