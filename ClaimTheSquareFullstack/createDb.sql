CREATE TABLE [dbo].[TextObject](
    [Index] [int] NOT NULL,
    [Text] [nvarchar](max) NOT NULL,
    [ForeColor] [nvarchar](max) NOT NULL,
    [BackColor] [nvarchar](max) NOT NULL
    ) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]