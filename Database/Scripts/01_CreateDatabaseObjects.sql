USE [SupplyChainDB]
GO
/****** Object:  Table [dbo].[Products]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Products](
	[ProductId] [int] IDENTITY(1,1) NOT NULL,
	[ProductName] [nvarchar](150) NOT NULL,
	[UnitId] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ProductId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PurchaseRequests]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PurchaseRequests](
	[RequestId] [int] IDENTITY(1,1) NOT NULL,
	[RequestDate] [date] NOT NULL,
	[PurchaseType] [char](1) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[RequestId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PurchaseRequestItems]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PurchaseRequestItems](
	[RequestItemId] [int] IDENTITY(1,1) NOT NULL,
	[RequestId] [int] NOT NULL,
	[ProductId] [int] NOT NULL,
	[RequestedQuantity] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[RequestItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[RequestId] ASC,
	[ProductId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_PurchaseRequestItems_RequestId_RequestItemId] UNIQUE NONCLUSTERED 
(
	[RequestId] ASC,
	[RequestItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[RequestItems_View]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[RequestItems_View] 
AS
select
	case
		when PurchaseRequests.PurchaseType = 'D' then N'خرید داخلی'
		when PurchaseRequests.PurchaseType = 'F' then N'خرید خارجی'
	end AS [نوع خرید],
	PurchaseRequests.RequestDate AS [تاریخ درخواست],
	PurchaseRequests.RequestId AS [شماره درخواست],
	PurchaseRequestItems.RequestItemId As [شناسه ردیف درخواست],
	Products.ProductName AS [کالای درخواست],
	PurchaseRequestItems.RequestedQuantity AS [مقدار درخواست]
	
from PurchaseRequests
left join PurchaseRequestItems ON PurchaseRequestItems.RequestId = PurchaseRequests.RequestId
left join Products ON PurchaseRequestItems.ProductId = Products.ProductId
GO
/****** Object:  Table [dbo].[CustomsShipments]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CustomsShipments](
	[CustomsShipmentId] [int] IDENTITY(1,1) NOT NULL,
	[OrderItemId] [int] NOT NULL,
	[CustomsEntryDate] [date] NOT NULL,
	[ShipmentQuantity] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomsShipmentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PurchaseOrders]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PurchaseOrders](
	[OrderId] [int] IDENTITY(1,1) NOT NULL,
	[OrderDate] [date] NOT NULL,
	[RequestId] [int] NOT NULL,
	[SupplierId] [int] NOT NULL,
	[ExpectedDeliveryDate] [date] NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [UQ_PurchaseOrders_OrderId_RequestId] UNIQUE NONCLUSTERED 
(
	[OrderId] ASC,
	[RequestId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PurchaseOrderItems]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PurchaseOrderItems](
	[OrderItemId] [int] IDENTITY(1,1) NOT NULL,
	[OrderId] [int] NOT NULL,
	[RequestItemId] [int] NOT NULL,
	[OrderedQuantity] [int] NOT NULL,
	[RequestId] [int] NOT NULL,
	[UnitPrice] [decimal](18, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[OrderItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[OrderId] ASC,
	[RequestItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[Shipments_View]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create view [dbo].[Shipments_View] As
select
	case
		when PurchaseRequests.PurchaseType = 'D' then N'خرید داخلی'
		when PurchaseRequests.PurchaseType = 'F' then N'خرید خارجی'
	end As [نوع خرید],
	PurchaseOrders.OrderId AS [شماره سفارش],
	PurchaseOrderItems.OrderItemId As [شناسه ردیف سفارش],
	PurchaseOrderItems.OrderedQuantity AS [مقدار سفارش],
	CustomsShipments.CustomsShipmentId AS [شناسه حمل کالا],
	CustomsShipments.ShipmentQuantity AS [مقدار حمل شده],
	CustomsShipments.CustomsEntryDate AS [تاریخ ورود محموله]
from [dbo].[CustomsShipments]
left join PurchaseOrderItems ON PurchaseOrderItems.OrderItemId = CustomsShipments.OrderItemId
left join PurchaseOrders ON PurchaseOrders.OrderId = PurchaseOrderItems.OrderId
left join PurchaseRequests ON PurchaseRequests.RequestId = PurchaseOrders.RequestId
GO
/****** Object:  Table [dbo].[CustomsClearances]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CustomsClearances](
	[CustomsClearanceId] [int] IDENTITY(1,1) NOT NULL,
	[CustomsShipmentId] [int] NOT NULL,
	[ClearanceDate] [date] NOT NULL,
	[ClearedQuantity] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CustomsClearanceId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[CustomsClearances_View]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE VIEW [dbo].[CustomsClearances_View]
AS
SELECT
    CS.CustomsShipmentId AS [شناسه محموله],
    CS.CustomsEntryDate AS [تاریخ ورود محموله],
    CS.ShipmentQuantity AS [مقدار محموله],
    CC.CustomsClearanceId AS [شناسه ترخیص],
    CC.ClearanceDate AS [تاریخ ترخیص],
    CC.ClearedQuantity AS [مقدار ترخیص]
FROM dbo.CustomsShipments AS CS
LEFT JOIN dbo.CustomsClearances AS CC
    ON CS.CustomsShipmentId = CC.CustomsShipmentId;
GO
/****** Object:  Table [dbo].[WarehouseReceipts]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[WarehouseReceipts](
	[WarehouseReceiptId] [int] IDENTITY(1,1) NOT NULL,
	[ReceivedQuantity] [int] NOT NULL,
	[ReceiptDate] [date] NOT NULL,
	[OrderItemId] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[WarehouseReceiptId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[WarehouseReceipts_View]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create view [dbo].[WarehouseReceipts_View] as
select
	PurchaseOrders.OrderId AS [شناسه سفارش],
	PurchaseOrders.OrderDate As [تاریخ سفارش],
	PurchaseOrderItems.OrderItemId AS [شناسه ردیف سفارش],
	PurchaseOrderItems.OrderedQuantity AS [مقدار سفارش],
	WarehouseReceipts.WarehouseReceiptId as [شناسه رسید انبار],
	WarehouseReceipts.ReceiptDate as [تاریخ رسید انبار],
	WarehouseReceipts.ReceivedQuantity as [مقدار رسید انبار]
	
from WarehouseReceipts
left join PurchaseOrderItems On PurchaseOrderItems.OrderItemId = WarehouseReceipts.OrderItemId
left join PurchaseOrders on PurchaseOrders.OrderId = PurchaseOrderItems.OrderId
GO
/****** Object:  Table [dbo].[UnitsOfMeasure]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[UnitsOfMeasure](
	[UnitId] [int] IDENTITY(1,1) NOT NULL,
	[UnitName] [nvarchar](50) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[UnitId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[UnitName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Suppliers]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Suppliers](
	[SupplierId] [int] IDENTITY(1,1) NOT NULL,
	[SupplierName] [nvarchar](250) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[SupplierId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  View [dbo].[PurchaseOrderItems_View]    Script Date: 12/17/2026 12:29:20 AM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


CREATE View [dbo].[PurchaseOrderItems_View]
AS
select
	case
			when PurchaseRequests.PurchaseType = 'D' then N'خرید داخلی'
			when PurchaseRequests.PurchaseType = 'F' then N'خرید خارجی'
	end AS [نوع خرید],
	[dbo].[PurchaseRequests].requestid As [شماره درخواست],
	PurchaseRequestItems.RequestItemId AS [شناسه ردیف درخواست],
	[dbo].[PurchaseRequests].RequestDate As [تاریخ درخواست],
	[dbo].[PurchaseRequestItems].RequestedQuantity AS [مقدار درخواست],
	Products.ProductId As [شناسه کالا],
	Products.ProductName AS [کالا],
	UnitsOfMeasure.UnitName AS [واحد],
	[PurchaseOrders].OrderId AS [شماره سفارش],
	PurchaseOrderItems.OrderItemId As [شناسه ردیف سفارش],
	[PurchaseOrders].OrderDate AS [تاریخ سفارش],
	PurchaseOrderItems.OrderedQuantity AS [مقدار سفارش],
	PurchaseOrderItems.UnitPrice AS [قیمت واحد],
	Suppliers.SupplierName AS [تامین کننده],
	PurchaseOrders.ExpectedDeliveryDate As [تاریخ تحویل مورد انتظار]

	from [dbo].[PurchaseRequests]

	-- اتصال درخواست به ردیف‌های درخواست
	-- هر درخواست می‌تواند چند ردیف کالا داشته باشد.
	left join [dbo].[PurchaseRequestItems]
		ON PurchaseRequests.RequestId = PurchaseRequestItems.RequestId

	-- اتصال ردیف درخواست به اطلاعات کالا
	-- شناسه کالا در ردیف درخواست به شناسه کالا در جدول محصولات متصل می‌شود.
	left join [dbo].[Products]
		ON PurchaseRequestItems.ProductId = Products.ProductId

	left join dbo.UnitsOfMeasure 
		ON Products.UnitId = UnitsOfMeasure.UnitId

	-- اتصال ردیف درخواست به ردیف سفارش
	-- هر ردیف درخواست می‌تواند در چند سفارش مختلف ثبت شود.
	-- استفاده از هر دو ستون RequestId و RequestItemId
	-- باعث می‌شود فقط ردیف سفارش متعلق به همان درخواست و همان ردیف کالا متصل شود.
	left join [dbo].[PurchaseOrderItems]
		ON PurchaseRequestItems.RequestItemId = PurchaseOrderItems.RequestItemId
		AND PurchaseRequestItems.RequestId = PurchaseOrderItems.RequestId

	-- اتصال ردیف سفارش به سفارش
	-- هر ردیف سفارش باید به سفارش واقعی خودش متصل شود.
	-- استفاده از OrderId و RequestId مطابق کلید خارجی مرکب تعریف‌شده در دیتابیس است.
	left join [dbo].[PurchaseOrders]
		ON PurchaseOrderItems.OrderId = PurchaseOrders.OrderId
		AND PurchaseOrderItems.RequestId = PurchaseOrders.RequestId

	left join [dbo].Suppliers 
		ON PurchaseOrders.SupplierId = Suppliers.SupplierId



GO
ALTER TABLE [dbo].[CustomsClearances]  WITH CHECK ADD FOREIGN KEY([CustomsShipmentId])
REFERENCES [dbo].[CustomsShipments] ([CustomsShipmentId])
GO
ALTER TABLE [dbo].[CustomsShipments]  WITH CHECK ADD FOREIGN KEY([OrderItemId])
REFERENCES [dbo].[PurchaseOrderItems] ([OrderItemId])
GO
ALTER TABLE [dbo].[Products]  WITH CHECK ADD FOREIGN KEY([UnitId])
REFERENCES [dbo].[UnitsOfMeasure] ([UnitId])
GO
ALTER TABLE [dbo].[PurchaseOrderItems]  WITH CHECK ADD  CONSTRAINT [FK_POI_PurchaseOrders] FOREIGN KEY([OrderId], [RequestId])
REFERENCES [dbo].[PurchaseOrders] ([OrderId], [RequestId])
GO
ALTER TABLE [dbo].[PurchaseOrderItems] CHECK CONSTRAINT [FK_POI_PurchaseOrders]
GO
ALTER TABLE [dbo].[PurchaseOrderItems]  WITH CHECK ADD  CONSTRAINT [FK_POI_PurchaseRequestItems] FOREIGN KEY([RequestId], [RequestItemId])
REFERENCES [dbo].[PurchaseRequestItems] ([RequestId], [RequestItemId])
GO
ALTER TABLE [dbo].[PurchaseOrderItems] CHECK CONSTRAINT [FK_POI_PurchaseRequestItems]
GO
ALTER TABLE [dbo].[PurchaseOrders]  WITH CHECK ADD FOREIGN KEY([RequestId])
REFERENCES [dbo].[PurchaseRequests] ([RequestId])
GO
ALTER TABLE [dbo].[PurchaseOrders]  WITH CHECK ADD FOREIGN KEY([SupplierId])
REFERENCES [dbo].[Suppliers] ([SupplierId])
GO
ALTER TABLE [dbo].[PurchaseRequestItems]  WITH CHECK ADD FOREIGN KEY([ProductId])
REFERENCES [dbo].[Products] ([ProductId])
GO
ALTER TABLE [dbo].[PurchaseRequestItems]  WITH CHECK ADD FOREIGN KEY([RequestId])
REFERENCES [dbo].[PurchaseRequests] ([RequestId])
GO
ALTER TABLE [dbo].[WarehouseReceipts]  WITH CHECK ADD FOREIGN KEY([OrderItemId])
REFERENCES [dbo].[PurchaseOrderItems] ([OrderItemId])
GO
ALTER TABLE [dbo].[CustomsClearances]  WITH CHECK ADD  CONSTRAINT [CK_CustomsClearances_ClearedQuantity] CHECK  (([ClearedQuantity]>(0)))
GO
ALTER TABLE [dbo].[CustomsClearances] CHECK CONSTRAINT [CK_CustomsClearances_ClearedQuantity]
GO
ALTER TABLE [dbo].[CustomsShipments]  WITH CHECK ADD  CONSTRAINT [CK_CustomsShipments_ShipmentQuantity] CHECK  (([ShipmentQuantity]>(0)))
GO
ALTER TABLE [dbo].[CustomsShipments] CHECK CONSTRAINT [CK_CustomsShipments_ShipmentQuantity]
GO
ALTER TABLE [dbo].[PurchaseOrderItems]  WITH CHECK ADD  CONSTRAINT [CK_PurchaseOrderItems_OrderedQuantity] CHECK  (([OrderedQuantity]>(0)))
GO
ALTER TABLE [dbo].[PurchaseOrderItems] CHECK CONSTRAINT [CK_PurchaseOrderItems_OrderedQuantity]
GO
ALTER TABLE [dbo].[PurchaseOrderItems]  WITH CHECK ADD  CONSTRAINT [CK_PurchaseOrderItems_UnitPrice] CHECK  (([UnitPrice]>=(0)))
GO
ALTER TABLE [dbo].[PurchaseOrderItems] CHECK CONSTRAINT [CK_PurchaseOrderItems_UnitPrice]
GO
ALTER TABLE [dbo].[PurchaseOrders]  WITH CHECK ADD  CONSTRAINT [CK_PurchaseOrders_ExpectedDeliveryDate] CHECK  (([ExpectedDeliveryDate] IS NULL OR [ExpectedDeliveryDate]>=[OrderDate]))
GO
ALTER TABLE [dbo].[PurchaseOrders] CHECK CONSTRAINT [CK_PurchaseOrders_ExpectedDeliveryDate]
GO
ALTER TABLE [dbo].[PurchaseRequestItems]  WITH CHECK ADD  CONSTRAINT [CK_PurchaseRequestItems_RequestedQuantity] CHECK  (([RequestedQuantity]>(0)))
GO
ALTER TABLE [dbo].[PurchaseRequestItems] CHECK CONSTRAINT [CK_PurchaseRequestItems_RequestedQuantity]
GO
ALTER TABLE [dbo].[PurchaseRequests]  WITH CHECK ADD CHECK  (([PurchaseType]='F' OR [PurchaseType]='D'))
GO
ALTER TABLE [dbo].[WarehouseReceipts]  WITH CHECK ADD  CONSTRAINT [CK_WarehouseReceipts_ReceivedQuantity] CHECK  (([ReceivedQuantity]>(0)))
GO
ALTER TABLE [dbo].[WarehouseReceipts] CHECK CONSTRAINT [CK_WarehouseReceipts_ReceivedQuantity]
GO


GO

CREATE OR ALTER TRIGGER dbo.TR_CustomsClearances_ValidateTotal
ON dbo.CustomsClearances
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @AffectedShipments TABLE
    (
        CustomsShipmentId INT PRIMARY KEY
    );

    INSERT INTO @AffectedShipments (CustomsShipmentId)
    SELECT CustomsShipmentId
    FROM inserted

    UNION

    SELECT CustomsShipmentId
    FROM deleted;

    -- قفل‌گذاری روی محموله‌های مرتبط
    -- برای کاهش احتمال ثبت هم‌زمان ترخیص بیش از ظرفیت
    DECLARE @ShipmentId INT;

    DECLARE ShipmentLockCursor CURSOR LOCAL FAST_FORWARD FOR
        SELECT CustomsShipmentId
        FROM @AffectedShipments
        ORDER BY CustomsShipmentId;

    OPEN ShipmentLockCursor;

    FETCH NEXT FROM ShipmentLockCursor INTO @ShipmentId;

    WHILE @@FETCH_STATUS = 0
    BEGIN
        DECLARE @LockedShipmentId INT;

        SELECT @LockedShipmentId = CustomsShipmentId
        FROM dbo.CustomsShipments WITH (UPDLOCK, HOLDLOCK)
        WHERE CustomsShipmentId = @ShipmentId;

        FETCH NEXT FROM ShipmentLockCursor INTO @ShipmentId;
    END;

    CLOSE ShipmentLockCursor;
    DEALLOCATE ShipmentLockCursor;

    -- کنترل مجموع ترخیص هر محموله
    IF EXISTS
    (
        SELECT 1
        FROM @AffectedShipments AS A
        INNER JOIN dbo.CustomsShipments AS CS
            ON CS.CustomsShipmentId = A.CustomsShipmentId
        INNER JOIN dbo.CustomsClearances AS CC
            ON CC.CustomsShipmentId = A.CustomsShipmentId
        GROUP BY
            A.CustomsShipmentId,
            CS.ShipmentQuantity
        HAVING
            SUM(CONVERT(BIGINT, CC.ClearedQuantity))
            > CS.ShipmentQuantity
    )
    BEGIN
        THROW 50001,
            N'مجموع مقدار ترخیص نمی‌تواند از مقدار محموله بیشتر باشد.',
            1;
    END;
END;
GO

--ارائه یک نمای تحلیلی از وضعیت هر ردیف سفارش، از زمان ثبت سفارش تا ارسال، ترخیص و دریافت کالا
CREATE OR ALTER VIEW [dbo].[OrderItemAnalysis_View]
AS
WITH ShipmentSummary AS
(
    SELECT
        OrderItemId,
        SUM(ShipmentQuantity) AS TotalShipped
    FROM dbo.CustomsShipments
    GROUP BY OrderItemId
),

ClearanceSummary AS
(
    SELECT
        CustomsShipments.OrderItemId,
        SUM(CustomsClearances.ClearedQuantity) AS TotalCleared
    FROM dbo.CustomsClearances
    INNER JOIN dbo.CustomsShipments
        ON CustomsShipments.CustomsShipmentId =
           CustomsClearances.CustomsShipmentId
    GROUP BY CustomsShipments.OrderItemId
),

ReceiptSummary AS
(
    SELECT
        OrderItemId,
        SUM(ReceivedQuantity) AS TotalReceived
    FROM dbo.WarehouseReceipts
    GROUP BY OrderItemId
),

ReceiptRunningTotal AS
(
    SELECT
        WarehouseReceipts.OrderItemId,
        WarehouseReceipts.ReceiptDate,
        WarehouseReceipts.WarehouseReceiptId,
        PurchaseOrderItems.OrderedQuantity,

        SUM(WarehouseReceipts.ReceivedQuantity) OVER
        (
            PARTITION BY WarehouseReceipts.OrderItemId
            ORDER BY
                WarehouseReceipts.ReceiptDate,
                WarehouseReceipts.WarehouseReceiptId
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS RunningReceivedQuantity

    FROM dbo.WarehouseReceipts
    INNER JOIN dbo.PurchaseOrderItems
        ON PurchaseOrderItems.OrderItemId =
           WarehouseReceipts.OrderItemId
),

CompletionSummary AS
(
    SELECT
        OrderItemId,
        MIN
        (
            CASE
                WHEN RunningReceivedQuantity >= OrderedQuantity
                THEN ReceiptDate
            END
        ) AS CompletionDate
    FROM ReceiptRunningTotal
    GROUP BY OrderItemId
)

SELECT
    PurchaseRequests.PurchaseType AS PurchaseType,

    PurchaseOrders.OrderId AS OrderId,
    PurchaseOrders.OrderDate AS OrderDate,

    PurchaseOrderItems.OrderItemId AS OrderItemId,
    PurchaseOrderItems.OrderedQuantity AS OrderedQuantity,

    ISNULL(ShipmentSummary.TotalShipped, 0) AS TotalShipped,
    ISNULL(ClearanceSummary.TotalCleared, 0) AS TotalCleared,
    ISNULL(ReceiptSummary.TotalReceived, 0) AS TotalReceived,

    CASE
        WHEN PurchaseRequests.PurchaseType = 'F'
        THEN PurchaseOrderItems.OrderedQuantity
             - ISNULL(ShipmentSummary.TotalShipped, 0)
        ELSE 0
    END AS UnshippedQuantity,

    CASE
        WHEN PurchaseRequests.PurchaseType = 'F'
        THEN ISNULL(ShipmentSummary.TotalShipped, 0)
             - ISNULL(ClearanceSummary.TotalCleared, 0)
        ELSE 0
    END AS UnclearedQuantity,

    PurchaseOrderItems.OrderedQuantity
        - ISNULL(ReceiptSummary.TotalReceived, 0)
        AS UnreceivedQuantity,

    CompletionSummary.CompletionDate AS CompletionDate,

    CASE
        WHEN ISNULL(ReceiptSummary.TotalReceived, 0)
             >= PurchaseOrderItems.OrderedQuantity
            THEN N'تکمیل‌شده'

        WHEN ISNULL(ReceiptSummary.TotalReceived, 0) > 0
            THEN N'دریافت جزئی'

        ELSE N'در انتظار دریافت'
    END AS ReceiptStatus

FROM dbo.PurchaseOrderItems

INNER JOIN dbo.PurchaseOrders
    ON PurchaseOrders.OrderId = PurchaseOrderItems.OrderId

INNER JOIN dbo.PurchaseRequests
    ON PurchaseRequests.RequestId = PurchaseOrders.RequestId

LEFT JOIN ShipmentSummary
    ON ShipmentSummary.OrderItemId =
       PurchaseOrderItems.OrderItemId

LEFT JOIN ClearanceSummary
    ON ClearanceSummary.OrderItemId =
       PurchaseOrderItems.OrderItemId

LEFT JOIN ReceiptSummary
    ON ReceiptSummary.OrderItemId =
       PurchaseOrderItems.OrderItemId

LEFT JOIN CompletionSummary
    ON CompletionSummary.OrderItemId =
       PurchaseOrderItems.OrderItemId;
GO

--وضعیت هر ردیف درخواست خرید را بررسی می‌کند
CREATE OR ALTER VIEW [dbo].[RequestItemAnalysis_View]
AS

WITH OrderItemSummary AS
(
    SELECT
        RequestItemId,
        COUNT(OrderItemId) AS OrderCount,
        SUM(OrderedQuantity) AS TotalOrdered
    FROM dbo.PurchaseOrderItems
    GROUP BY RequestItemId
)

SELECT
    PurchaseRequests.PurchaseType AS PurchaseType,
    PurchaseRequests.RequestId AS RequestId,
    PurchaseRequests.RequestDate AS RequestDate,

    PurchaseRequestItems.RequestItemId AS RequestItemId,
    PurchaseRequestItems.ProductId AS ProductId,
    Products.ProductName AS ProductName,

    PurchaseRequestItems.RequestedQuantity AS RequestedQuantity,

    ISNULL(OrderItemSummary.OrderCount, 0) AS OrderCount,

    ISNULL(OrderItemSummary.TotalOrdered, 0) AS TotalOrdered,

    PurchaseRequestItems.RequestedQuantity
        - ISNULL(OrderItemSummary.TotalOrdered, 0)
        AS UnorderedQuantity,

    CASE
        WHEN ISNULL(OrderItemSummary.OrderCount, 0) = 0
            THEN N'بدون سفارش'

        WHEN ISNULL(OrderItemSummary.TotalOrdered, 0)
             >= PurchaseRequestItems.RequestedQuantity
            THEN N'تکمیل سفارش'

        ELSE N'سفارش جزئی'
    END AS OrderStatus

FROM dbo.PurchaseRequestItems

INNER JOIN dbo.PurchaseRequests
    ON PurchaseRequests.RequestId =
       PurchaseRequestItems.RequestId

INNER JOIN dbo.Products
    ON Products.ProductId =
       PurchaseRequestItems.ProductId

LEFT JOIN OrderItemSummary
    ON OrderItemSummary.RequestItemId =
       PurchaseRequestItems.RequestItemId;
GO

--تحلیل در سطح سفارش خرید
--هر ردیف خروجی نماینده یک OrderId باشد
CREATE OR ALTER VIEW [dbo].[PurchaseOrderAnalysis_View]
AS

SELECT
    OrderItemAnalysis_View.PurchaseType,

    OrderItemAnalysis_View.OrderId,

    OrderItemAnalysis_View.OrderDate,

    PurchaseOrders.RequestId,

    COUNT(OrderItemAnalysis_View.OrderItemId) AS OrderItemCount,

    SUM(OrderItemAnalysis_View.OrderedQuantity) AS TotalOrdered,

    SUM(OrderItemAnalysis_View.TotalShipped) AS TotalShipped,

    SUM(OrderItemAnalysis_View.TotalCleared) AS TotalCleared,

    SUM(OrderItemAnalysis_View.TotalReceived) AS TotalReceived,

    CASE
        WHEN SUM(OrderItemAnalysis_View.TotalReceived)
             >= SUM(OrderItemAnalysis_View.OrderedQuantity)
        THEN MAX(OrderItemAnalysis_View.CompletionDate)
        ELSE NULL
    END AS CompletionDate,

    CASE
        WHEN SUM(OrderItemAnalysis_View.TotalReceived) = 0
            THEN N'بدون دریافت'

        WHEN SUM(OrderItemAnalysis_View.TotalReceived)
             < SUM(OrderItemAnalysis_View.OrderedQuantity)
            THEN N'دریافت جزئی'

        ELSE N'تکمیل‌شده'
    END AS OrderStatus

FROM dbo.OrderItemAnalysis_View

INNER JOIN dbo.PurchaseOrders
    ON PurchaseOrders.OrderId =
       OrderItemAnalysis_View.OrderId

GROUP BY
    OrderItemAnalysis_View.PurchaseType,
    OrderItemAnalysis_View.OrderId,
    OrderItemAnalysis_View.OrderDate,
    PurchaseOrders.RequestId;

GO

--تحلیل وضعیت ارسال کالا برای هر ردیف سفارش خرید
CREATE OR ALTER VIEW [dbo].[CustomsShipmentAnalysis_View]
AS

WITH ShipmentSummary AS
(
    SELECT
        OrderItemId,

        COUNT(CustomsShipmentId) AS ShipmentCount,

        SUM(ShipmentQuantity) AS TotalShipped,

        MIN(CustomsEntryDate) AS FirstCustomsEntryDate,

        MAX(CustomsEntryDate) AS LastCustomsEntryDate

    FROM dbo.CustomsShipments
    GROUP BY OrderItemId
)

SELECT
    PurchaseRequests.PurchaseType AS PurchaseType,

    PurchaseOrders.OrderId AS OrderId,

    PurchaseOrderItems.OrderItemId AS OrderItemId,

    PurchaseOrderItems.OrderedQuantity AS OrderedQuantity,

    CASE
        WHEN PurchaseRequests.PurchaseType = 'F'
        THEN ISNULL(ShipmentSummary.ShipmentCount, 0)
        ELSE 0
    END AS ShipmentCount,

    CASE
        WHEN PurchaseRequests.PurchaseType = 'F'
        THEN ISNULL(ShipmentSummary.TotalShipped, 0)
        ELSE 0
    END AS TotalShipped,

    CASE
        WHEN PurchaseRequests.PurchaseType = 'F'
        THEN PurchaseOrderItems.OrderedQuantity
             - ISNULL(ShipmentSummary.TotalShipped, 0)
        ELSE 0
    END AS UnshippedQuantity,

    CASE
        WHEN PurchaseRequests.PurchaseType = 'F'
        THEN ShipmentSummary.FirstCustomsEntryDate
        ELSE NULL
    END AS FirstCustomsEntryDate,

    CASE
        WHEN PurchaseRequests.PurchaseType = 'F'
        THEN ShipmentSummary.LastCustomsEntryDate
        ELSE NULL
    END AS LastCustomsEntryDate,

    CASE
        WHEN PurchaseRequests.PurchaseType = 'D'
            THEN N'نیازی به ارسال ندارد'

        WHEN ISNULL(ShipmentSummary.TotalShipped, 0) = 0
            THEN N'در انتظار ارسال'

        WHEN ShipmentSummary.TotalShipped
             < PurchaseOrderItems.OrderedQuantity
            THEN N'ارسال جزئی'

        ELSE N'ارسال کامل'
    END AS ShipmentStatus

FROM dbo.PurchaseOrderItems

INNER JOIN dbo.PurchaseOrders
    ON PurchaseOrders.OrderId =
       PurchaseOrderItems.OrderId

INNER JOIN dbo.PurchaseRequests
    ON PurchaseRequests.RequestId =
       PurchaseOrders.RequestId

LEFT JOIN ShipmentSummary
    ON ShipmentSummary.OrderItemId =
       PurchaseOrderItems.OrderItemId;

GO








