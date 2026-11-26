USE [master]
GO
/****** Object:  Database [SHUSH]    Script Date: 12/3/2026 8:21:37 PM ******/
CREATE DATABASE [SHUSH]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'SHUSH', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\SHUSH.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'SHUSH_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\SHUSH_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [SHUSH] SET COMPATIBILITY_LEVEL = 170
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [SHUSH].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [SHUSH] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [SHUSH] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [SHUSH] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [SHUSH] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [SHUSH] SET ARITHABORT OFF 
GO
ALTER DATABASE [SHUSH] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [SHUSH] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [SHUSH] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [SHUSH] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [SHUSH] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [SHUSH] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [SHUSH] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [SHUSH] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [SHUSH] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [SHUSH] SET  ENABLE_BROKER 
GO
ALTER DATABASE [SHUSH] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [SHUSH] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [SHUSH] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [SHUSH] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [SHUSH] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [SHUSH] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [SHUSH] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [SHUSH] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [SHUSH] SET  MULTI_USER 
GO
ALTER DATABASE [SHUSH] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [SHUSH] SET DB_CHAINING OFF 
GO
ALTER DATABASE [SHUSH] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [SHUSH] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [SHUSH] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [SHUSH] SET OPTIMIZED_LOCKING = OFF 
GO
ALTER DATABASE [SHUSH] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [SHUSH] SET QUERY_STORE = ON
GO
ALTER DATABASE [SHUSH] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [SHUSH]
GO
/****** Object:  User [shush_app]    Script Date: 12/3/2026 8:21:37 PM ******/
CREATE USER [shush_app] FOR LOGIN [shush_app] WITH DEFAULT_SCHEMA=[dbo]
GO
/****** Object:  Table [dbo].[Alert]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Alert](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[DeviceId] [int] NOT NULL,
	[TableId] [int] NOT NULL,
	[SessionId] [bigint] NULL,
	[Level] [int] NOT NULL,
	[Threshold] [int] NOT NULL,
	[TriggeredAt] [datetime2](0) NOT NULL,
	[IsSample] [bit] NOT NULL,
 CONSTRAINT [PK_Alert] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Device]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Device](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[DeviceCode] [nvarchar](20) NOT NULL,
	[TableId] [int] NULL,
	[Threshold] [int] NOT NULL,
	[LastStatus] [nvarchar](12) NULL,
	[LastLevel] [int] NULL,
	[LastSeenAt] [datetime2](0) NULL,
	[IsSample] [bit] NOT NULL,
	[LoudSince] [datetime2](0) NULL,
 CONSTRAINT [PK_Device] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DeviceHourlyReading]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DeviceHourlyReading](
	[TableId] [int] NULL,
	[DeviceId] [int] NOT NULL,
	[HourUtc] [datetime2](0) NOT NULL,
	[ReadingCount] [int] NOT NULL,
	[LevelSum] [bigint] NOT NULL,
	[MinLevel] [int] NOT NULL,
	[MaxLevel] [int] NOT NULL,
	[IsSample] [bit] NOT NULL,
 CONSTRAINT [PK_DeviceHourlyReading] PRIMARY KEY CLUSTERED 
(
	[DeviceId] ASC,
	[HourUtc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Faculty]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Faculty](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[FacultyId] [nvarchar](30) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[LastName] [nvarchar](50) NOT NULL,
	[MiddleInitial] [nvarchar](2) NULL,
	[Email] [nvarchar](254) NOT NULL,
	[PasswordHash] [varbinary](64) NOT NULL,
	[PasswordSalt] [uniqueidentifier] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedAt] [datetime2](0) NOT NULL,
	[LastLoginAt] [datetime2](0) NULL,
 CONSTRAINT [PK_Faculty] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LibrarySession]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LibrarySession](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[TableId] [int] NOT NULL,
	[StartedAt] [datetime2](0) NOT NULL,
	[EndedAt] [datetime2](0) NULL,
	[AvgLevel] [int] NULL,
	[HadAlert] [bit] NOT NULL,
	[IsSample] [bit] NOT NULL,
 CONSTRAINT [PK_LibrarySession] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LibrarySetting]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LibrarySetting](
	[Id] [int] NOT NULL,
	[WorkStartHour] [tinyint] NOT NULL,
	[WorkEndHour] [tinyint] NOT NULL,
	[ExcludeWeekends] [bit] NOT NULL,
	[UpdatedAt] [datetime2](0) NOT NULL,
 CONSTRAINT [PK_LibrarySetting] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[LibraryTable]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[LibraryTable](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TableNo] [int] NOT NULL,
	[SeatCount] [tinyint] NOT NULL,
	[GridCol] [tinyint] NOT NULL,
	[GridRow] [tinyint] NOT NULL,
	[GridWidth] [tinyint] NOT NULL,
	[GridHeight] [tinyint] NOT NULL,
	[IsActive] [bit] NOT NULL,
	[IsSample] [bit] NOT NULL,
 CONSTRAINT [PK_LibraryTable] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[MaintenanceWindow]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[MaintenanceWindow](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[TableId] [int] NULL,
	[Reason] [nvarchar](200) NOT NULL,
	[StartsAt] [datetime2](0) NOT NULL,
	[EndsAt] [datetime2](0) NOT NULL,
	[EndedEarlyAt] [datetime2](0) NULL,
	[CreatedBy] [nvarchar](30) NOT NULL,
	[CreatedAt] [datetime2](0) NOT NULL,
 CONSTRAINT [PK_MaintenanceWindow] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[SessionMember]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[SessionMember](
	[SessionId] [bigint] NOT NULL,
	[StudentId] [int] NOT NULL,
 CONSTRAINT [PK_SessionMember] PRIMARY KEY CLUSTERED 
(
	[SessionId] ASC,
	[StudentId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Student]    Script Date: 12/3/2026 8:21:37 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Student](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[StudentNo] [nvarchar](30) NOT NULL,
	[FullName] [nvarchar](100) NOT NULL,
	[IsSample] [bit] NOT NULL,
	[FirstName] [nvarchar](50) NULL,
	[LastName] [nvarchar](50) NULL,
	[MiddleInitial] [nvarchar](2) NULL,
	[Section] [nvarchar](20) NULL,
	[RegisteredAt] [datetime2](0) NULL,
 CONSTRAINT [PK_Student] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Alert] ON 

INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (3, 6, 6, NULL, 99, 50, CAST(N'2026-11-25T12:15:00.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (4, 6, 6, NULL, 88, 50, CAST(N'2026-11-25T04:47:59.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (5, 6, 6, NULL, 11, 50, CAST(N'2026-11-25T04:48:01.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (6, 6, 6, NULL, 60, 50, CAST(N'2026-11-25T04:50:14.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (7, 6, 6, NULL, 5, 50, CAST(N'2026-11-25T04:50:16.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (8, 6, 6, NULL, 100, 50, CAST(N'2026-11-25T05:14:52.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (9, 6, 6, NULL, 38, 50, CAST(N'2026-11-25T05:14:53.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (10, 6, 6, NULL, 100, 50, CAST(N'2026-11-25T05:19:23.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (11, 6, 6, NULL, 14, 50, CAST(N'2026-11-25T05:19:25.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (12, 6, 6, NULL, 32, 50, CAST(N'2026-11-26T04:39:56.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (13, 6, 6, NULL, 52, 50, CAST(N'2026-11-26T04:40:20.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (14, 6, 6, NULL, 25, 50, CAST(N'2026-11-26T04:40:22.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (15, 6, 6, NULL, 70, 50, CAST(N'2026-11-26T04:41:24.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (16, 6, 6, NULL, 12, 50, CAST(N'2026-11-26T04:41:28.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (17, 6, 6, NULL, 84, 395, CAST(N'2026-11-26T04:42:14.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (18, 6, 6, NULL, 21, 395, CAST(N'2026-11-26T04:42:17.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (19, 6, 6, NULL, 16, 395, CAST(N'2026-11-26T04:42:17.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (20, 6, 6, NULL, 50, 70, CAST(N'2026-11-26T04:51:27.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (21, 6, 6, NULL, 13, 70, CAST(N'2026-11-26T04:51:29.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (22, 6, 6, NULL, 22, 70, CAST(N'2026-11-26T04:51:29.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (23, 6, 6, NULL, 100, 90, CAST(N'2026-11-26T21:42:04.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (24, 6, 6, NULL, 16, 90, CAST(N'2026-11-26T21:42:06.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (25, 6, 6, NULL, 100, 80, CAST(N'2026-11-27T07:40:29.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (26, 6, 6, NULL, 66, 80, CAST(N'2026-11-27T07:40:31.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (27, 6, 6, NULL, 100, 80, CAST(N'2026-11-27T07:40:41.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (28, 6, 6, NULL, 48, 80, CAST(N'2026-11-27T07:40:44.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (29, 6, 6, NULL, 100, 80, CAST(N'2026-11-27T07:40:59.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (30, 6, 6, NULL, 46, 80, CAST(N'2026-11-27T07:41:01.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (31, 6, 6, NULL, 82, 80, CAST(N'2026-11-27T08:39:54.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (32, 6, 6, NULL, 100, 80, CAST(N'2026-11-27T11:09:59.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (33, 6, 6, NULL, 100, 80, CAST(N'2026-11-27T11:11:12.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (34, 6, 6, NULL, 75, 80, CAST(N'2026-11-27T11:11:14.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (35, 6, 6, NULL, 100, 80, CAST(N'2026-11-27T11:11:23.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (36, 6, 6, NULL, 100, 80, CAST(N'2026-11-27T13:23:49.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (37, 6, 6, NULL, 75, 50, CAST(N'2026-11-27T13:38:48.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (38, 6, 6, NULL, 43, 50, CAST(N'2026-11-27T13:38:50.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (39, 6, 6, NULL, 51, 50, CAST(N'2026-11-27T13:39:28.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (40, 6, 6, NULL, 22, 50, CAST(N'2026-11-27T13:39:30.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (41, 6, 6, NULL, 70, 50, CAST(N'2026-11-27T13:39:56.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (42, 6, 6, NULL, 36, 50, CAST(N'2026-11-27T13:39:58.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (43, 6, 6, NULL, 87, 60, CAST(N'2026-11-27T13:43:19.0000000' AS DateTime2), 0)
INSERT [dbo].[Alert] ([Id], [DeviceId], [TableId], [SessionId], [Level], [Threshold], [TriggeredAt], [IsSample]) VALUES (44, 6, 6, NULL, 27, 60, CAST(N'2026-11-27T13:43:21.0000000' AS DateTime2), 0)
SET IDENTITY_INSERT [dbo].[Alert] OFF
GO
SET IDENTITY_INSERT [dbo].[Device] ON 

INSERT [dbo].[Device] ([Id], [DeviceCode], [TableId], [Threshold], [LastStatus], [LastLevel], [LastSeenAt], [IsSample], [LoudSince]) VALUES (6, N'SHUSH-T03', 6, 60, N'LOUD', 67, CAST(N'2026-11-27T13:43:58.0000000' AS DateTime2), 0, CAST(N'2026-11-27T13:43:58.0000000' AS DateTime2))
SET IDENTITY_INSERT [dbo].[Device] OFF
GO
INSERT [dbo].[DeviceHourlyReading] ([TableId], [DeviceId], [HourUtc], [ReadingCount], [LevelSum], [MinLevel], [MaxLevel], [IsSample]) VALUES (6, 6, CAST(N'2026-11-26T21:00:00.0000000' AS DateTime2), 189, 3328, 12, 100, 0)
INSERT [dbo].[DeviceHourlyReading] ([TableId], [DeviceId], [HourUtc], [ReadingCount], [LevelSum], [MinLevel], [MaxLevel], [IsSample]) VALUES (6, 6, CAST(N'2026-11-26T22:00:00.0000000' AS DateTime2), 52, 791, 13, 18, 0)
INSERT [dbo].[DeviceHourlyReading] ([TableId], [DeviceId], [HourUtc], [ReadingCount], [LevelSum], [MinLevel], [MaxLevel], [IsSample]) VALUES (6, 6, CAST(N'2026-11-27T07:00:00.0000000' AS DateTime2), 312, 11264, 15, 100, 0)
INSERT [dbo].[DeviceHourlyReading] ([TableId], [DeviceId], [HourUtc], [ReadingCount], [LevelSum], [MinLevel], [MaxLevel], [IsSample]) VALUES (6, 6, CAST(N'2026-11-27T08:00:00.0000000' AS DateTime2), 203, 8188, 13, 100, 0)
INSERT [dbo].[DeviceHourlyReading] ([TableId], [DeviceId], [HourUtc], [ReadingCount], [LevelSum], [MinLevel], [MaxLevel], [IsSample]) VALUES (6, 6, CAST(N'2026-11-27T11:00:00.0000000' AS DateTime2), 321, 9680, 9, 100, 0)
INSERT [dbo].[DeviceHourlyReading] ([TableId], [DeviceId], [HourUtc], [ReadingCount], [LevelSum], [MinLevel], [MaxLevel], [IsSample]) VALUES (6, 6, CAST(N'2026-11-27T13:00:00.0000000' AS DateTime2), 722, 24474, 11, 100, 0)
GO
SET IDENTITY_INSERT [dbo].[Faculty] ON 

INSERT [dbo].[Faculty] ([Id], [FacultyId], [FirstName], [LastName], [MiddleInitial], [Email], [PasswordHash], [PasswordSalt], [IsActive], [CreatedAt], [LastLoginAt]) VALUES (1, N'FAC-2421-2112', N'Du-ay', N'Jerick', NULL, N'duay.jerick.santamena@gmail.com', 0x52496BBF4F506D681D390883307FB5D96A2C0E59DDF04685966FDE87B12CE897D75E7CB6AD752E3DDE331F97025985A96579485629AB12B84056E4504878A9D6, N'e1434b62-1188-4e9f-9d20-494d42291275', 1, CAST(N'2026-11-25T02:20:43.0000000' AS DateTime2), CAST(N'2026-11-27T13:41:37.0000000' AS DateTime2))
SET IDENTITY_INSERT [dbo].[Faculty] OFF
GO
SET IDENTITY_INSERT [dbo].[LibrarySession] ON 

INSERT [dbo].[LibrarySession] ([Id], [TableId], [StartedAt], [EndedAt], [AvgLevel], [HadAlert], [IsSample]) VALUES (15, 6, CAST(N'2026-11-25T03:39:36.0000000' AS DateTime2), CAST(N'2026-11-25T05:39:36.0000000' AS DateTime2), 8, 0, 0)
INSERT [dbo].[LibrarySession] ([Id], [TableId], [StartedAt], [EndedAt], [AvgLevel], [HadAlert], [IsSample]) VALUES (16, 6, CAST(N'2026-11-26T21:46:15.0000000' AS DateTime2), CAST(N'2026-11-26T23:46:15.0000000' AS DateTime2), 46, 0, 0)
INSERT [dbo].[LibrarySession] ([Id], [TableId], [StartedAt], [EndedAt], [AvgLevel], [HadAlert], [IsSample]) VALUES (17, 6, CAST(N'2026-11-27T07:38:15.0000000' AS DateTime2), CAST(N'2026-11-27T09:38:15.0000000' AS DateTime2), 63, 0, 0)
INSERT [dbo].[LibrarySession] ([Id], [TableId], [StartedAt], [EndedAt], [AvgLevel], [HadAlert], [IsSample]) VALUES (18, 7, CAST(N'2026-11-27T12:28:22.0000000' AS DateTime2), CAST(N'2026-11-27T12:28:36.0000000' AS DateTime2), NULL, 0, 0)
INSERT [dbo].[LibrarySession] ([Id], [TableId], [StartedAt], [EndedAt], [AvgLevel], [HadAlert], [IsSample]) VALUES (19, 7, CAST(N'2026-11-27T13:02:10.0000000' AS DateTime2), CAST(N'2026-11-27T13:02:39.0000000' AS DateTime2), NULL, 0, 0)
SET IDENTITY_INSERT [dbo].[LibrarySession] OFF
GO
INSERT [dbo].[LibrarySetting] ([Id], [WorkStartHour], [WorkEndHour], [ExcludeWeekends], [UpdatedAt]) VALUES (1, 8, 17, 0, CAST(N'2026-11-25T02:17:49.0000000' AS DateTime2))
GO
SET IDENTITY_INSERT [dbo].[LibraryTable] ON 

INSERT [dbo].[LibraryTable] ([Id], [TableNo], [SeatCount], [GridCol], [GridRow], [GridWidth], [GridHeight], [IsActive], [IsSample]) VALUES (6, 3, 4, 4, 0, 2, 2, 1, 0)
INSERT [dbo].[LibraryTable] ([Id], [TableNo], [SeatCount], [GridCol], [GridRow], [GridWidth], [GridHeight], [IsActive], [IsSample]) VALUES (7, 1, 4, 0, 0, 2, 2, 1, 0)
INSERT [dbo].[LibraryTable] ([Id], [TableNo], [SeatCount], [GridCol], [GridRow], [GridWidth], [GridHeight], [IsActive], [IsSample]) VALUES (8, 2, 4, 2, 0, 2, 2, 1, 0)
SET IDENTITY_INSERT [dbo].[LibraryTable] OFF
GO
SET IDENTITY_INSERT [dbo].[MaintenanceWindow] ON 

INSERT [dbo].[MaintenanceWindow] ([Id], [TableId], [Reason], [StartsAt], [EndsAt], [EndedEarlyAt], [CreatedBy], [CreatedAt]) VALUES (1, NULL, N'zxcc', CAST(N'2026-11-25T05:12:49.0000000' AS DateTime2), CAST(N'2026-11-25T05:42:49.0000000' AS DateTime2), CAST(N'2026-11-25T05:13:28.0000000' AS DateTime2), N'FAC-2421-2112', CAST(N'2026-11-25T05:12:49.0000000' AS DateTime2))
INSERT [dbo].[MaintenanceWindow] ([Id], [TableId], [Reason], [StartsAt], [EndsAt], [EndedEarlyAt], [CreatedBy], [CreatedAt]) VALUES (2, NULL, N'dsa', CAST(N'2026-11-25T05:15:19.0000000' AS DateTime2), CAST(N'2026-11-25T05:45:19.0000000' AS DateTime2), CAST(N'2026-11-25T05:16:54.0000000' AS DateTime2), N'FAC-2421-2112', CAST(N'2026-11-25T05:15:19.0000000' AS DateTime2))
INSERT [dbo].[MaintenanceWindow] ([Id], [TableId], [Reason], [StartsAt], [EndsAt], [EndedEarlyAt], [CreatedBy], [CreatedAt]) VALUES (3, NULL, N'aadas', CAST(N'2026-11-25T05:18:44.0000000' AS DateTime2), CAST(N'2026-11-25T05:48:44.0000000' AS DateTime2), CAST(N'2026-11-25T05:18:52.0000000' AS DateTime2), N'FAC-2421-2112', CAST(N'2026-11-25T05:18:44.0000000' AS DateTime2))
INSERT [dbo].[MaintenanceWindow] ([Id], [TableId], [Reason], [StartsAt], [EndsAt], [EndedEarlyAt], [CreatedBy], [CreatedAt]) VALUES (4, NULL, N'sdsa', CAST(N'2026-11-25T05:19:30.0000000' AS DateTime2), CAST(N'2026-11-25T05:49:30.0000000' AS DateTime2), CAST(N'2026-11-25T05:19:37.0000000' AS DateTime2), N'FAC-2421-2112', CAST(N'2026-11-25T05:19:30.0000000' AS DateTime2))
INSERT [dbo].[MaintenanceWindow] ([Id], [TableId], [Reason], [StartsAt], [EndsAt], [EndedEarlyAt], [CreatedBy], [CreatedAt]) VALUES (5, NULL, N'cascax', CAST(N'2026-11-26T04:43:15.0000000' AS DateTime2), CAST(N'2026-11-26T05:13:15.0000000' AS DateTime2), CAST(N'2026-11-26T04:48:11.0000000' AS DateTime2), N'FAC-2421-2112', CAST(N'2026-11-26T04:43:15.0000000' AS DateTime2))
INSERT [dbo].[MaintenanceWindow] ([Id], [TableId], [Reason], [StartsAt], [EndsAt], [EndedEarlyAt], [CreatedBy], [CreatedAt]) VALUES (6, NULL, N'dsfds', CAST(N'2026-11-26T04:48:18.0000000' AS DateTime2), CAST(N'2026-11-26T05:18:18.0000000' AS DateTime2), CAST(N'2026-11-26T04:49:40.0000000' AS DateTime2), N'FAC-2421-2112', CAST(N'2026-11-26T04:48:18.0000000' AS DateTime2))
INSERT [dbo].[MaintenanceWindow] ([Id], [TableId], [Reason], [StartsAt], [EndsAt], [EndedEarlyAt], [CreatedBy], [CreatedAt]) VALUES (7, NULL, N'dasdsad', CAST(N'2026-11-26T04:49:54.0000000' AS DateTime2), CAST(N'2026-11-26T05:19:54.0000000' AS DateTime2), CAST(N'2026-11-26T04:51:00.0000000' AS DateTime2), N'FAC-2421-2112', CAST(N'2026-11-26T04:49:54.0000000' AS DateTime2))
INSERT [dbo].[MaintenanceWindow] ([Id], [TableId], [Reason], [StartsAt], [EndsAt], [EndedEarlyAt], [CreatedBy], [CreatedAt]) VALUES (8, NULL, N'SAS', CAST(N'2026-11-26T04:55:00.0000000' AS DateTime2), CAST(N'2026-11-26T05:25:00.0000000' AS DateTime2), CAST(N'2026-11-26T04:57:54.0000000' AS DateTime2), N'FAC-2421-2112', CAST(N'2026-11-26T04:55:00.0000000' AS DateTime2))
SET IDENTITY_INSERT [dbo].[MaintenanceWindow] OFF
GO
INSERT [dbo].[SessionMember] ([SessionId], [StudentId]) VALUES (15, 1)
INSERT [dbo].[SessionMember] ([SessionId], [StudentId]) VALUES (16, 1)
INSERT [dbo].[SessionMember] ([SessionId], [StudentId]) VALUES (17, 1)
INSERT [dbo].[SessionMember] ([SessionId], [StudentId]) VALUES (18, 10)
INSERT [dbo].[SessionMember] ([SessionId], [StudentId]) VALUES (19, 14)
GO
SET IDENTITY_INSERT [dbo].[Student] ON 

INSERT [dbo].[Student] ([Id], [StudentNo], [FullName], [IsSample], [FirstName], [LastName], [MiddleInitial], [Section], [RegisteredAt]) VALUES (1, N'24-1755', N'Jerick, Du-ay', 0, N'Du-ay', N'Jerick', NULL, N'BSIT-3D', CAST(N'2026-11-25T02:19:56.0000000' AS DateTime2))
INSERT [dbo].[Student] ([Id], [StudentNo], [FullName], [IsSample], [FirstName], [LastName], [MiddleInitial], [Section], [RegisteredAt]) VALUES (10, N'24-1679', N'FELIX, CHIPER M.', 0, N'CHIPER', N'FELIX', N'M', N'BSIT-3D', CAST(N'2026-11-27T12:06:02.0000000' AS DateTime2))
INSERT [dbo].[Student] ([Id], [StudentNo], [FullName], [IsSample], [FirstName], [LastName], [MiddleInitial], [Section], [RegisteredAt]) VALUES (11, N'24-1111', N'Felix, Chiper M.', 0, N'Chiper', N'Felix', N'M', N'BSIT-3D', CAST(N'2026-11-27T12:45:23.0000000' AS DateTime2))
INSERT [dbo].[Student] ([Id], [StudentNo], [FullName], [IsSample], [FirstName], [LastName], [MiddleInitial], [Section], [RegisteredAt]) VALUES (12, N'24-1010', N'felix, chiper M.', 0, N'chiper', N'felix', N'M', N'BSIT-3D', CAST(N'2026-11-27T12:55:45.0000000' AS DateTime2))
INSERT [dbo].[Student] ([Id], [StudentNo], [FullName], [IsSample], [FirstName], [LastName], [MiddleInitial], [Section], [RegisteredAt]) VALUES (13, N'24-2222', N'Felix, Chiper M.', 0, N'Chiper', N'Felix', N'M', N'BSIT-3D', CAST(N'2026-11-27T12:58:08.0000000' AS DateTime2))
INSERT [dbo].[Student] ([Id], [StudentNo], [FullName], [IsSample], [FirstName], [LastName], [MiddleInitial], [Section], [RegisteredAt]) VALUES (14, N'24-9999', N'FELIX, CHIPER M.', 0, N'CHIPER', N'FELIX', N'M', N'BSIT-3D', CAST(N'2026-11-27T13:01:18.0000000' AS DateTime2))
SET IDENTITY_INSERT [dbo].[Student] OFF
GO
/****** Object:  Index [IX_Alert_TriggeredAt]    Script Date: 12/3/2026 8:21:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_Alert_TriggeredAt] ON [dbo].[Alert]
(
	[TriggeredAt] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Device_Code]    Script Date: 12/3/2026 8:21:38 PM ******/
ALTER TABLE [dbo].[Device] ADD  CONSTRAINT [UQ_Device_Code] UNIQUE NONCLUSTERED 
(
	[DeviceCode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ_Device_Table]    Script Date: 12/3/2026 8:21:38 PM ******/
ALTER TABLE [dbo].[Device] ADD  CONSTRAINT [UQ_Device_Table] UNIQUE NONCLUSTERED 
(
	[TableId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_DeviceHourlyReading_HourUtc]    Script Date: 12/3/2026 8:21:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_DeviceHourlyReading_HourUtc] ON [dbo].[DeviceHourlyReading]
(
	[HourUtc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Faculty_Email]    Script Date: 12/3/2026 8:21:38 PM ******/
ALTER TABLE [dbo].[Faculty] ADD  CONSTRAINT [UQ_Faculty_Email] UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Faculty_FacultyId]    Script Date: 12/3/2026 8:21:38 PM ******/
ALTER TABLE [dbo].[Faculty] ADD  CONSTRAINT [UQ_Faculty_FacultyId] UNIQUE NONCLUSTERED 
(
	[FacultyId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_LibrarySession_Open]    Script Date: 12/3/2026 8:21:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_LibrarySession_Open] ON [dbo].[LibrarySession]
(
	[EndedAt] ASC,
	[StartedAt] ASC
)
INCLUDE([TableId]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_LibrarySession_Table_Started]    Script Date: 12/3/2026 8:21:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_LibrarySession_Table_Started] ON [dbo].[LibrarySession]
(
	[TableId] ASC,
	[StartedAt] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [UQ_LibraryTable_No]    Script Date: 12/3/2026 8:21:38 PM ******/
ALTER TABLE [dbo].[LibraryTable] ADD  CONSTRAINT [UQ_LibraryTable_No] UNIQUE NONCLUSTERED 
(
	[TableNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Object:  Index [IX_SessionMember_Student]    Script Date: 12/3/2026 8:21:38 PM ******/
CREATE NONCLUSTERED INDEX [IX_SessionMember_Student] ON [dbo].[SessionMember]
(
	[StudentId] ASC,
	[SessionId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Index [UQ_Student_No]    Script Date: 12/3/2026 8:21:38 PM ******/
ALTER TABLE [dbo].[Student] ADD  CONSTRAINT [UQ_Student_No] UNIQUE NONCLUSTERED 
(
	[StudentNo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Alert] ADD  CONSTRAINT [DF_Alert_Sample]  DEFAULT ((0)) FOR [IsSample]
GO
ALTER TABLE [dbo].[Device] ADD  CONSTRAINT [DF_Device_Threshold]  DEFAULT ((1600)) FOR [Threshold]
GO
ALTER TABLE [dbo].[Device] ADD  CONSTRAINT [DF_Device_Sample]  DEFAULT ((0)) FOR [IsSample]
GO
ALTER TABLE [dbo].[DeviceHourlyReading] ADD  CONSTRAINT [DF_DeviceHourlyReading_Sample]  DEFAULT ((0)) FOR [IsSample]
GO
ALTER TABLE [dbo].[Faculty] ADD  CONSTRAINT [DF_Faculty_IsActive]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[Faculty] ADD  CONSTRAINT [DF_Faculty_CreatedAt]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[LibrarySession] ADD  CONSTRAINT [DF_LibrarySession_Alert]  DEFAULT ((0)) FOR [HadAlert]
GO
ALTER TABLE [dbo].[LibrarySession] ADD  CONSTRAINT [DF_LibrarySession_Sample]  DEFAULT ((0)) FOR [IsSample]
GO
ALTER TABLE [dbo].[LibrarySetting] ADD  CONSTRAINT [DF_LibrarySetting_WorkStart]  DEFAULT ((8)) FOR [WorkStartHour]
GO
ALTER TABLE [dbo].[LibrarySetting] ADD  CONSTRAINT [DF_LibrarySetting_WorkEnd]  DEFAULT ((17)) FOR [WorkEndHour]
GO
ALTER TABLE [dbo].[LibrarySetting] ADD  CONSTRAINT [DF_LibrarySetting_Weekends]  DEFAULT ((0)) FOR [ExcludeWeekends]
GO
ALTER TABLE [dbo].[LibrarySetting] ADD  CONSTRAINT [DF_LibrarySetting_Updated]  DEFAULT (sysutcdatetime()) FOR [UpdatedAt]
GO
ALTER TABLE [dbo].[LibraryTable] ADD  CONSTRAINT [DF_LibraryTable_W]  DEFAULT ((2)) FOR [GridWidth]
GO
ALTER TABLE [dbo].[LibraryTable] ADD  CONSTRAINT [DF_LibraryTable_H]  DEFAULT ((2)) FOR [GridHeight]
GO
ALTER TABLE [dbo].[LibraryTable] ADD  CONSTRAINT [DF_LibraryTable_Active]  DEFAULT ((1)) FOR [IsActive]
GO
ALTER TABLE [dbo].[LibraryTable] ADD  CONSTRAINT [DF_LibraryTable_Sample]  DEFAULT ((0)) FOR [IsSample]
GO
ALTER TABLE [dbo].[MaintenanceWindow] ADD  CONSTRAINT [DF_Maintenance_Created]  DEFAULT (sysutcdatetime()) FOR [CreatedAt]
GO
ALTER TABLE [dbo].[Student] ADD  CONSTRAINT [DF_Student_Sample]  DEFAULT ((0)) FOR [IsSample]
GO
ALTER TABLE [dbo].[Alert]  WITH CHECK ADD  CONSTRAINT [FK_Alert_Device] FOREIGN KEY([DeviceId])
REFERENCES [dbo].[Device] ([Id])
GO
ALTER TABLE [dbo].[Alert] CHECK CONSTRAINT [FK_Alert_Device]
GO
ALTER TABLE [dbo].[Alert]  WITH CHECK ADD  CONSTRAINT [FK_Alert_Session] FOREIGN KEY([SessionId])
REFERENCES [dbo].[LibrarySession] ([Id])
GO
ALTER TABLE [dbo].[Alert] CHECK CONSTRAINT [FK_Alert_Session]
GO
ALTER TABLE [dbo].[Alert]  WITH CHECK ADD  CONSTRAINT [FK_Alert_Table] FOREIGN KEY([TableId])
REFERENCES [dbo].[LibraryTable] ([Id])
GO
ALTER TABLE [dbo].[Alert] CHECK CONSTRAINT [FK_Alert_Table]
GO
ALTER TABLE [dbo].[Device]  WITH CHECK ADD  CONSTRAINT [FK_Device_Table] FOREIGN KEY([TableId])
REFERENCES [dbo].[LibraryTable] ([Id])
GO
ALTER TABLE [dbo].[Device] CHECK CONSTRAINT [FK_Device_Table]
GO
ALTER TABLE [dbo].[DeviceHourlyReading]  WITH CHECK ADD  CONSTRAINT [FK_DeviceHourlyReading_Device] FOREIGN KEY([DeviceId])
REFERENCES [dbo].[Device] ([Id])
GO
ALTER TABLE [dbo].[DeviceHourlyReading] CHECK CONSTRAINT [FK_DeviceHourlyReading_Device]
GO
ALTER TABLE [dbo].[DeviceHourlyReading]  WITH CHECK ADD  CONSTRAINT [FK_DeviceHourlyReading_Table] FOREIGN KEY([TableId])
REFERENCES [dbo].[LibraryTable] ([Id])
GO
ALTER TABLE [dbo].[DeviceHourlyReading] CHECK CONSTRAINT [FK_DeviceHourlyReading_Table]
GO
ALTER TABLE [dbo].[LibrarySession]  WITH CHECK ADD  CONSTRAINT [FK_LibrarySession_Table] FOREIGN KEY([TableId])
REFERENCES [dbo].[LibraryTable] ([Id])
GO
ALTER TABLE [dbo].[LibrarySession] CHECK CONSTRAINT [FK_LibrarySession_Table]
GO
ALTER TABLE [dbo].[MaintenanceWindow]  WITH CHECK ADD  CONSTRAINT [FK_Maintenance_Table] FOREIGN KEY([TableId])
REFERENCES [dbo].[LibraryTable] ([Id])
GO
ALTER TABLE [dbo].[MaintenanceWindow] CHECK CONSTRAINT [FK_Maintenance_Table]
GO
ALTER TABLE [dbo].[SessionMember]  WITH CHECK ADD  CONSTRAINT [FK_SessionMember_Session] FOREIGN KEY([SessionId])
REFERENCES [dbo].[LibrarySession] ([Id])
GO
ALTER TABLE [dbo].[SessionMember] CHECK CONSTRAINT [FK_SessionMember_Session]
GO
ALTER TABLE [dbo].[SessionMember]  WITH CHECK ADD  CONSTRAINT [FK_SessionMember_Student] FOREIGN KEY([StudentId])
REFERENCES [dbo].[Student] ([Id])
GO
ALTER TABLE [dbo].[SessionMember] CHECK CONSTRAINT [FK_SessionMember_Student]
GO
ALTER TABLE [dbo].[Device]  WITH CHECK ADD  CONSTRAINT [CK_Device_Status] CHECK  (([LastStatus]=N'MAINTENANCE' OR [LastStatus]=N'ALERT' OR [LastStatus]=N'LOUD' OR [LastStatus]=N'QUIET'))
GO
ALTER TABLE [dbo].[Device] CHECK CONSTRAINT [CK_Device_Status]
GO
ALTER TABLE [dbo].[Device]  WITH CHECK ADD  CONSTRAINT [CK_Device_Threshold] CHECK  (([Threshold]>=(0) AND [Threshold]<=(4095)))
GO
ALTER TABLE [dbo].[Device] CHECK CONSTRAINT [CK_Device_Threshold]
GO
ALTER TABLE [dbo].[LibrarySession]  WITH CHECK ADD  CONSTRAINT [CK_LibrarySession_Times] CHECK  (([EndedAt] IS NULL OR [EndedAt]>=[StartedAt]))
GO
ALTER TABLE [dbo].[LibrarySession] CHECK CONSTRAINT [CK_LibrarySession_Times]
GO
ALTER TABLE [dbo].[LibrarySetting]  WITH CHECK ADD  CONSTRAINT [CK_LibrarySetting_End] CHECK  (([WorkEndHour]>=(1) AND [WorkEndHour]<=(23)))
GO
ALTER TABLE [dbo].[LibrarySetting] CHECK CONSTRAINT [CK_LibrarySetting_End]
GO
ALTER TABLE [dbo].[LibrarySetting]  WITH CHECK ADD  CONSTRAINT [CK_LibrarySetting_Range] CHECK  (([WorkEndHour]>[WorkStartHour]))
GO
ALTER TABLE [dbo].[LibrarySetting] CHECK CONSTRAINT [CK_LibrarySetting_Range]
GO
ALTER TABLE [dbo].[LibrarySetting]  WITH CHECK ADD  CONSTRAINT [CK_LibrarySetting_Singleton] CHECK  (([Id]=(1)))
GO
ALTER TABLE [dbo].[LibrarySetting] CHECK CONSTRAINT [CK_LibrarySetting_Singleton]
GO
ALTER TABLE [dbo].[LibrarySetting]  WITH CHECK ADD  CONSTRAINT [CK_LibrarySetting_Start] CHECK  (([WorkStartHour]>=(0) AND [WorkStartHour]<=(22)))
GO
ALTER TABLE [dbo].[LibrarySetting] CHECK CONSTRAINT [CK_LibrarySetting_Start]
GO
ALTER TABLE [dbo].[LibraryTable]  WITH CHECK ADD  CONSTRAINT [CK_LibraryTable_Seats] CHECK  (([SeatCount]>=(1) AND [SeatCount]<=(20)))
GO
ALTER TABLE [dbo].[LibraryTable] CHECK CONSTRAINT [CK_LibraryTable_Seats]
GO
ALTER TABLE [dbo].[MaintenanceWindow]  WITH CHECK ADD  CONSTRAINT [CK_Maintenance_Times] CHECK  (([EndsAt]>[StartsAt]))
GO
ALTER TABLE [dbo].[MaintenanceWindow] CHECK CONSTRAINT [CK_Maintenance_Times]
GO
/****** Object:  StoredProcedure [dbo].[usp_Alert_Log]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[usp_Alert_Log]
    @DeviceCode NVARCHAR(20),
    @Level INT,
    @AlertedAt DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @DeviceId INT;
    DECLARE @TableId INT;
    DECLARE @Threshold INT; -- NEW: We need to grab the threshold

    -- Find the DeviceId, TableId, and the Threshold from the Device table
    SELECT @DeviceId = Id, @TableId = TableId, @Threshold = Threshold 
    FROM dbo.Device 
    WHERE DeviceCode = @DeviceCode;

    -- Only insert if the device exists
    IF @DeviceId IS NOT NULL
    BEGIN
        -- Check if Threshold is null in the device table just in case. If so, default to 50.
        IF @Threshold IS NULL SET @Threshold = 50; 

        INSERT INTO dbo.Alert (DeviceId, TableId, Level, TriggeredAt, Threshold)
        VALUES (@DeviceId, @TableId, @Level, @AlertedAt, @Threshold);
    END
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Alert_Recent]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 14) RECENT ALERTS -----------------------------------------------------------
CREATE   PROCEDURE [dbo].[usp_Alert_Recent]
    @Since DATETIME2(0),
    @Top   INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (@Top)
           CAST(a.Id AS BIGINT) AS Id, t.TableNo, d.DeviceCode,
           a.Level, a.Threshold, a.TriggeredAt, a.IsSample
    FROM dbo.Alert AS a
    JOIN dbo.LibraryTable AS t ON t.Id = a.TableId
    JOIN dbo.Device AS d       ON d.Id = a.DeviceId
    WHERE a.TriggeredAt >= @Since
    ORDER BY a.TriggeredAt DESC, a.Id DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Certificate_ByStudent]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[usp_Certificate_ByStudent]
    @StudentId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT c.Id, c.PeriodId, c.Category, c.StudentId, c.Value, c.SessionCount, c.IssuedAt,
           p.StartedAt AS PeriodStartedAt, p.EndedAt AS PeriodEndedAt, p.EndReason AS PeriodEndReason,
           st.StudentNo, st.FullName, st.FirstName, st.MiddleInitial, st.LastName, st.Section
    FROM dbo.Certificate  AS c
    JOIN dbo.RewardPeriod AS p  ON p.Id = c.PeriodId
    JOIN dbo.Student      AS st ON st.Id = c.StudentId
    WHERE c.StudentId = @StudentId
    ORDER BY p.EndedAt DESC, CASE c.Category WHEN N'frequent' THEN 0 ELSE 1 END;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Dashboard_Summary]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE   PROCEDURE [dbo].[usp_Dashboard_Summary]
    @DayStart DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        (SELECT COUNT(*) FROM dbo.LibrarySession WHERE StartedAt >= @DayStart) AS SessionsToday,
        (SELECT COUNT(DISTINCT sm.StudentId)
           FROM dbo.SessionMember AS sm
           JOIN dbo.LibrarySession AS s ON s.Id = sm.SessionId
          WHERE s.StartedAt >= @DayStart)                                       AS StudentsToday,
        (SELECT COUNT(*) FROM dbo.Alert WHERE TriggeredAt >= @DayStart)         AS AlertsToday,
        
        -- Calculate Devices Online strictly by LastSeenAt (last 2 minutes)
        (SELECT COUNT(*) FROM dbo.Device) AS DevicesTotal,
        (SELECT COUNT(*) FROM dbo.Device WHERE LastSeenAt >= DATEADD(MINUTE, -2, SYSUTCDATETIME())) AS DevicesOnline;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Device_Assign]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 3. Update the Assign Device procedure to handle reconnecting old devices
CREATE   PROCEDURE [dbo].[usp_Device_Assign]
    @TableNo    INT,
    @DeviceCode NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    SET @DeviceCode = LTRIM(RTRIM(@DeviceCode));
    IF @DeviceCode IS NULL OR LEN(@DeviceCode) < 1 OR LEN(@DeviceCode) > 20
       OR @DeviceCode LIKE N'%[^A-Za-z0-9-]%'
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Device code must be 1 to 20 letters, numbers or dashes.' AS Message; RETURN;
    END

    DECLARE @TableId INT, @CurrentId INT, @OrphanId INT;
    SELECT @TableId = Id FROM dbo.LibraryTable WHERE TableNo = @TableNo AND IsActive = 1;
    IF @TableId IS NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That table does not exist.' AS Message; RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Device WHERE DeviceCode = @DeviceCode AND TableId IS NOT NULL AND TableId <> @TableId)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, CONCAT(N'Device ', @DeviceCode, N' is already connected to another table.') AS Message; RETURN;
    END

    SELECT @CurrentId = Id FROM dbo.Device WHERE TableId = @TableId;
    IF @CurrentId IS NOT NULL AND EXISTS (SELECT 1 FROM dbo.Device WHERE Id = @CurrentId AND DeviceCode = @DeviceCode)
    BEGIN
        SELECT CAST(1 AS BIT) AS Success, CONCAT(N'Device ', @DeviceCode, N' is already connected to Table ', @TableNo, N'.') AS Message; RETURN;
    END

    SELECT @OrphanId = Id FROM dbo.Device WHERE DeviceCode = @DeviceCode AND TableId IS NULL;

    BEGIN TRANSACTION;

    IF @OrphanId IS NOT NULL
    BEGIN
        IF @CurrentId IS NOT NULL
        BEGIN
            IF EXISTS (SELECT 1 FROM dbo.Alert WHERE DeviceId = @CurrentId)
               OR EXISTS (SELECT 1 FROM dbo.DeviceHourlyReading WHERE DeviceId = @CurrentId)
                UPDATE dbo.Device
                   SET TableId = NULL, LastStatus = NULL, LastLevel = NULL, LastSeenAt = NULL, LoudSince = NULL
                 WHERE Id = @CurrentId;
            ELSE
                DELETE FROM dbo.Device WHERE Id = @CurrentId;
        END
        UPDATE dbo.Device
           SET TableId = @TableId, LastStatus = NULL, LastLevel = NULL, LastSeenAt = NULL, LoudSince = NULL, IsSample = 0
         WHERE Id = @OrphanId;
    END
    ELSE IF @CurrentId IS NOT NULL
        UPDATE dbo.Device
           SET DeviceCode = @DeviceCode, LastLevel = NULL, LastStatus = NULL, LastSeenAt = NULL, IsSample = 0
         WHERE TableId = @TableId;
    ELSE
        INSERT INTO dbo.Device (DeviceCode, TableId, IsSample) VALUES (@DeviceCode, @TableId, 0);

    COMMIT;

    SELECT CAST(1 AS BIT) AS Success, CONCAT(N'Device ', @DeviceCode, N' is now connected to Table ', @TableNo, N'.') AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Device_Get]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- FIX 3: usp_Device_Get (Makes getting the device threshold easier)
CREATE   PROCEDURE [dbo].[usp_Device_Get]
    @DeviceCode NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT DeviceCode, Threshold, TableId 
    FROM dbo.Device 
    WHERE DeviceCode = @DeviceCode;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Device_Reading]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 4. Update the Reading procedure to safely ignore disconnected devices
CREATE   PROCEDURE [dbo].[usp_Device_Reading]
    @DeviceCode NVARCHAR(20),
    @Level      INT,
    @ReceivedAt DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @DeviceId INT, @TableId INT, @Threshold INT, @LoudSince DATETIME2(0);
    DECLARE @Status NVARCHAR(12), @HourUtc DATETIME2(0), @OpenSessionId BIGINT;

    SELECT @DeviceId = Id, @TableId = TableId, @Threshold = Threshold, @LoudSince = LoudSince
    FROM dbo.Device
    WHERE DeviceCode = @DeviceCode;

    IF @DeviceId IS NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That device does not exist.' AS Message, CAST(NULL AS INT) AS Threshold, CAST(NULL AS NVARCHAR(12)) AS Status;
        RETURN;
    END

    -- If TableId is NULL, the device is disconnected. We just update LastSeenAt and exit.
    IF @TableId IS NULL
    BEGIN
        UPDATE dbo.Device SET LastSeenAt = @ReceivedAt WHERE Id = @DeviceId;
        SELECT CAST(1 AS BIT) AS Success, N'Device is disconnected, reading ignored.' AS Message, @Threshold AS Threshold, N'QUIET' AS Status;
        RETURN;
    END

    SET @HourUtc = DATEADD(HOUR, DATEDIFF(HOUR, 0, @ReceivedAt), 0);

    BEGIN TRANSACTION;

    UPDATE dbo.DeviceHourlyReading
       SET DeviceId     = @DeviceId,
           ReadingCount = ReadingCount + 1,
           LevelSum     = LevelSum + @Level,
           MinLevel     = CASE WHEN @Level < MinLevel THEN @Level ELSE MinLevel END,
           MaxLevel     = CASE WHEN @Level > MaxLevel THEN @Level ELSE MaxLevel END,
           IsSample     = 0
     WHERE TableId = @TableId AND HourUtc = @HourUtc;

    IF @@ROWCOUNT = 0
        INSERT INTO dbo.DeviceHourlyReading (TableId, DeviceId, HourUtc, ReadingCount, LevelSum, MinLevel, MaxLevel, IsSample)
        VALUES (@TableId, @DeviceId, @HourUtc, 1, @Level, @Level, @Level, 0);

    UPDATE dbo.LibrarySession
       SET AvgLevel = CASE WHEN AvgLevel IS NULL THEN @Level ELSE (AvgLevel + @Level) / 2 END
     WHERE TableId = @TableId AND EndedAt IS NULL;

    IF @Level > @Threshold
    BEGIN
        IF @LoudSince IS NULL
        BEGIN
            SET @LoudSince = @ReceivedAt;
            SET @Status = N'LOUD';
        END
        ELSE IF DATEDIFF(SECOND, @LoudSince, @ReceivedAt) >= 5
        BEGIN
            SET @Status = N'ALERT';
            IF NOT EXISTS (SELECT 1 FROM dbo.Alert WHERE DeviceId = @DeviceId AND TriggeredAt > DATEADD(SECOND, -5, @ReceivedAt))
            BEGIN
                SELECT TOP (1) @OpenSessionId = Id
                FROM dbo.LibrarySession
                WHERE TableId = @TableId AND EndedAt IS NULL
                ORDER BY StartedAt DESC;

                INSERT INTO dbo.Alert (DeviceId, TableId, SessionId, Level, Threshold, TriggeredAt, IsSample)
                VALUES (@DeviceId, @TableId, @OpenSessionId, @Level, @Threshold, @ReceivedAt, 0);
            END
            UPDATE dbo.LibrarySession
               SET HadAlert = 1
             WHERE TableId = @TableId AND EndedAt IS NULL;
        END
        ELSE
            SET @Status = N'LOUD';
    END
    ELSE
    BEGIN
        SET @LoudSince = NULL;
        SET @Status = CASE WHEN @Level >= (@Threshold * 85) / 100 THEN N'LOUD' ELSE N'QUIET' END;
    END

    UPDATE dbo.Device
       SET LastLevel = @Level,
           LastStatus = @Status,
           LastSeenAt = @ReceivedAt,
           LoudSince = @LoudSince,
           IsSample = 0
     WHERE Id = @DeviceId;

    COMMIT;

    SELECT CAST(1 AS BIT) AS Success, N'Reading recorded.' AS Message, @Threshold AS Threshold, @Status AS Status;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Device_Remove]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- FIX 1: usp_Device_Remove (Allows removing a device from a table)
CREATE   PROCEDURE [dbo].[usp_Device_Remove]
    @TableNo INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @TableId INT, @DeviceId INT, @DeviceCode NVARCHAR(20);
    SELECT @TableId = Id FROM dbo.LibraryTable WHERE TableNo = @TableNo AND IsActive = 1;
    IF @TableId IS NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That table does not exist.' AS Message; RETURN;
    END

    SELECT @DeviceId = Id, @DeviceCode = DeviceCode FROM dbo.Device WHERE TableId = @TableId;
    IF @DeviceId IS NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, CONCAT(N'Table ', @TableNo, N' has no device.') AS Message; RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Alert WHERE DeviceId = @DeviceId)
       OR EXISTS (SELECT 1 FROM dbo.DeviceHourlyReading WHERE DeviceId = @DeviceId)
        UPDATE dbo.Device
           SET TableId = NULL, LastStatus = NULL, LastLevel = NULL, LastSeenAt = NULL, LoudSince = NULL
         WHERE Id = @DeviceId;
    ELSE
        DELETE FROM dbo.Device WHERE Id = @DeviceId;

    SELECT CAST(1 AS BIT) AS Success,
           CONCAT(N'Device ', @DeviceCode, N' removed from Table ', @TableNo, N'. The table and its records were kept.') AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Device_SetThreshold]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 18) DEVICE SETTINGS: change a device's threshold ----------------------------
-- Returns: Success, Message
CREATE   PROCEDURE [dbo].[usp_Device_SetThreshold]
    @DeviceCode NVARCHAR(20),
    @Threshold  INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @Threshold IS NULL OR @Threshold < 0 OR @Threshold > 4095
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Threshold must be a whole number from 0 to 4095.' AS Message;
        RETURN;
    END

    IF NOT EXISTS (SELECT 1 FROM dbo.Device WHERE DeviceCode = @DeviceCode)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That device does not exist.' AS Message;
        RETURN;
    END

    UPDATE dbo.Device SET Threshold = @Threshold WHERE DeviceCode = @DeviceCode;

    SELECT CAST(1 AS BIT) AS Success, N'Threshold saved.' AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Faculty_Students_Overview]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 31) FACULTY CONSOLE: students, active sessions and recent visits -----------
CREATE   PROCEDURE [dbo].[usp_Faculty_Students_Overview]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT s.Id AS SessionId,
           st.Id AS StudentId,
           st.StudentNo,
           st.FullName,
           st.FirstName,
           st.LastName,
           st.MiddleInitial,
           st.Section,
           t.TableNo,
           s.StartedAt,
           s.EndedAt,
           s.AvgLevel,
           s.HadAlert,
           CAST(CASE WHEN s.IsSample = 1 OR st.IsSample = 1 THEN 1 ELSE 0 END AS BIT) AS IsSample
    FROM dbo.SessionMember AS sm
    JOIN dbo.LibrarySession AS s  ON s.Id = sm.SessionId
    JOIN dbo.Student        AS st ON st.Id = sm.StudentId
    JOIN dbo.LibraryTable   AS t  ON t.Id = s.TableId
    ORDER BY CASE WHEN s.EndedAt IS NULL THEN 0 ELSE 1 END, s.StartedAt DESC, s.Id DESC;

    SELECT st.Id AS StudentId,
           st.StudentNo,
           st.FullName,
           st.FirstName,
           st.LastName,
           st.MiddleInitial,
           st.Section,
           st.RegisteredAt,
           st.IsSample
    FROM dbo.Student AS st
    ORDER BY st.FullName, st.Id;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_History_Get]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 20) HISTORY: alerts, maintenance and sessions in one timeline ---------------
-- @Kind: NULL (all), 'alert', 'maintenance' or 'session'. @TableNo: NULL = all tables.
-- A table filter also includes maintenance that covers all tables.
CREATE   PROCEDURE [dbo].[usp_History_Get]
    @From    DATETIME2(0),
    @To      DATETIME2(0),
    @Kind    NVARCHAR(12) = NULL,
    @TableNo INT          = NULL,
    @Top     INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @TableId INT = NULL;
    IF @TableNo IS NOT NULL
        SELECT @TableId = Id FROM dbo.LibraryTable WHERE TableNo = @TableNo;

    ;WITH Events AS
    (
        SELECT N'alert' AS Kind,
               a.TriggeredAt AS OccurredAt,
               t.TableNo,
               CAST(N'Noise above threshold' AS NVARCHAR(200)) AS Summary,
               CAST(CONCAT(N'Level ', a.Level, N' (threshold ', a.Threshold, N') on ', d.DeviceCode) AS NVARCHAR(400)) AS Detail,
               a.IsSample
        FROM dbo.Alert AS a
        JOIN dbo.LibraryTable AS t ON t.Id = a.TableId
        JOIN dbo.Device AS d       ON d.Id = a.DeviceId
        WHERE (@Kind IS NULL OR @Kind = N'alert')
          AND (@TableId IS NULL OR a.TableId = @TableId)

        UNION ALL

        SELECT N'maintenance',
               m.StartsAt,
               t.TableNo,
               CAST(CASE WHEN m.TableId IS NULL
                         THEN N'Maintenance: all tables'
                         ELSE CONCAT(N'Maintenance: table ', t.TableNo) END AS NVARCHAR(200)),
               CAST(CONCAT(m.Reason, N' (by ', m.CreatedBy, N')') AS NVARCHAR(400)),
               CAST(0 AS BIT)
        FROM dbo.MaintenanceWindow AS m
        LEFT JOIN dbo.LibraryTable AS t ON t.Id = m.TableId
        WHERE (@Kind IS NULL OR @Kind = N'maintenance')
          AND (@TableId IS NULL OR m.TableId IS NULL OR m.TableId = @TableId)

        UNION ALL

        SELECT N'session',
               s.StartedAt,
               t.TableNo,
               CAST(N'Student session' AS NVARCHAR(200)),
               CAST(CASE WHEN s.EndedAt IS NULL
                         THEN N'In progress'
                         ELSE CONCAT(N'Average level ', s.AvgLevel, N' over ',
                                     DATEDIFF(MINUTE, s.StartedAt, s.EndedAt), N' min') END AS NVARCHAR(400)),
               s.IsSample
        FROM dbo.LibrarySession AS s
        JOIN dbo.LibraryTable AS t ON t.Id = s.TableId
        WHERE (@Kind IS NULL OR @Kind = N'session')
          AND (@TableId IS NULL OR s.TableId = @TableId)
    )
    SELECT TOP (@Top) Kind, OccurredAt, TableNo, Summary, Detail, IsSample
    FROM Events
    WHERE OccurredAt >= @From AND OccurredAt < @To
    ORDER BY OccurredAt DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Layout_Get]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* ============================================================================
   FACULTY CONSOLE - stored procedures
   The Node server can only run procedures (see create_app_login.sql), so every
   query the console needs lives here.
   ============================================================================ */

-- 12) LAYOUT: every table with its device, seats taken and any session in progress
CREATE   PROCEDURE [dbo].[usp_Layout_Get]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT t.TableNo, t.SeatCount, t.GridCol, t.GridRow, t.GridWidth, t.GridHeight,
           t.IsSample AS TableIsSample,
           d.DeviceCode, d.Threshold, d.LastStatus, d.LastLevel, d.LastSeenAt, d.IsSample,
           s.Id AS SessionId, s.StartedAt AS SessionStartedAt,
           occ.Occupied
    FROM dbo.LibraryTable AS t
    LEFT JOIN dbo.Device AS d ON d.TableId = t.Id
    OUTER APPLY
    (
        SELECT TOP (1) ls.Id, ls.StartedAt
        FROM dbo.LibrarySession AS ls
        WHERE ls.TableId = t.Id AND ls.EndedAt IS NULL
        ORDER BY ls.StartedAt DESC
    ) AS s
    OUTER APPLY
    (
        SELECT COUNT(*) AS Occupied
        FROM dbo.LibrarySession AS ls2
        WHERE ls2.TableId = t.Id AND ls2.EndedAt IS NULL
    ) AS occ
    WHERE t.IsActive = 1
    ORDER BY t.TableNo;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Layout_Save]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 30) LAYOUT: save moved / resized tables in one step ---------------------------
-- @Json is an array of { tableNo, col, row, width, height, seats } (changed tables only; seats optional).
-- All or nothing: if anything is wrong, nothing is saved. The overlap check looks at the FINAL layout
-- (every active table with the changes applied), so two tables can swap places in one save.
-- Needs SQL Server 2016+ and database compatibility level 130+ (OPENJSON).
-- Returns: Success, Message
CREATE   PROCEDURE [dbo].[usp_Layout_Save]
    @Json NVARCHAR(MAX)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF @Json IS NULL OR ISJSON(@Json) <> 1 OR LEFT(LTRIM(@Json), 1) <> N'['
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'The layout data is not valid.' AS Message; RETURN;
    END

    CREATE TABLE #Change
    (
        TableNo INT NULL,
        Col     INT NULL,
        [Row]   INT NULL,
        Width   INT NULL,
        Height  INT NULL,
        Seats   INT NULL
    );

    INSERT INTO #Change (TableNo, Col, [Row], Width, Height, Seats)
    SELECT TableNo, Col, [Row], Width, Height, Seats
    FROM OPENJSON(@Json)
    WITH (
        TableNo INT '$.tableNo',
        Col     INT '$.col',
        [Row]   INT '$.row',
        Width   INT '$.width',
        Height  INT '$.height',
        Seats   INT '$.seats'
    );

    IF NOT EXISTS (SELECT 1 FROM #Change)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'There are no changes to save.' AS Message; RETURN;
    END

    IF EXISTS (SELECT 1 FROM #Change WHERE TableNo IS NULL)
       OR EXISTS (SELECT 1 FROM #Change GROUP BY TableNo HAVING COUNT(*) > 1)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Each table can appear only once in a layout.' AS Message; RETURN;
    END

    -- 1) every table exists and is active
    DECLARE @MissingNo INT;
    SELECT TOP (1) @MissingNo = c.TableNo
    FROM #Change AS c
    WHERE NOT EXISTS (SELECT 1 FROM dbo.LibraryTable AS t WHERE t.TableNo = c.TableNo AND t.IsActive = 1)
    ORDER BY c.TableNo;
    IF @MissingNo IS NOT NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, CONCAT(N'Table ', @MissingNo, N' does not exist.') AS Message; RETURN;
    END

    -- 2) inside the 12-column grid
    DECLARE @BadNo INT;
    SELECT TOP (1) @BadNo = TableNo
    FROM #Change
    WHERE Col IS NULL OR [Row] IS NULL OR Width IS NULL OR Height IS NULL
       OR Col < 0 OR [Row] < 0
       OR Width < 1 OR Width > 12 OR Height < 1 OR Height > 12
       OR Col + Width > 12 OR [Row] + Height > 100
    ORDER BY TableNo;
    IF @BadNo IS NOT NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, CONCAT(N'Table ', @BadNo, N' would be outside the floor plan grid.') AS Message; RETURN;
    END

    -- 2b) every table is exactly 2 rows tall (only the width can change)
    SET @BadNo = NULL;
    SELECT TOP (1) @BadNo = TableNo FROM #Change WHERE Height <> 2 ORDER BY TableNo;
    IF @BadNo IS NOT NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, CONCAT(N'Table ', @BadNo, N' must be 2 rows tall. Only the width can change.') AS Message; RETURN;
    END

    -- 3) seats: 1-20, and not below the students seated right now
    SET @BadNo = NULL;
    SELECT TOP (1) @BadNo = TableNo FROM #Change WHERE Seats IS NOT NULL AND (Seats < 1 OR Seats > 20) ORDER BY TableNo;
    IF @BadNo IS NOT NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Seats must be between 1 and 20.' AS Message; RETURN;
    END

    DECLARE @SeatedNo INT, @Seated INT;
    SELECT TOP (1) @SeatedNo = c.TableNo, @Seated = o.Occupied
    FROM #Change AS c
    JOIN dbo.LibraryTable AS t ON t.TableNo = c.TableNo AND t.IsActive = 1
    CROSS APPLY
    (
        SELECT COUNT(*) AS Occupied FROM dbo.LibrarySession AS s WHERE s.TableId = t.Id AND s.EndedAt IS NULL
    ) AS o
    WHERE c.Seats IS NOT NULL AND c.Seats < o.Occupied
    ORDER BY c.TableNo;
    IF @SeatedNo IS NOT NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success,
               CONCAT(N'Table ', @SeatedNo, N' has ', @Seated, N' students seated, so it cannot have fewer than ', @Seated, N' seats.') AS Message;
        RETURN;
    END

    -- 4) no overlaps in the final layout
    SELECT t.TableNo,
           COALESCE(c.Col, t.GridCol)    AS Col,
           COALESCE(c.[Row], t.GridRow)  AS [Row],
           COALESCE(c.Width, t.GridWidth)   AS Width,
           COALESCE(c.Height, t.GridHeight) AS Height
    INTO #Final
    FROM dbo.LibraryTable AS t
    LEFT JOIN #Change AS c ON c.TableNo = t.TableNo
    WHERE t.IsActive = 1;

    DECLARE @NoA INT, @NoB INT;
    SELECT TOP (1) @NoA = a.TableNo, @NoB = b.TableNo
    FROM #Final AS a
    JOIN #Final AS b
      ON a.TableNo < b.TableNo
     AND a.Col < b.Col + b.Width AND a.Col + a.Width > b.Col
     AND a.[Row] < b.[Row] + b.Height AND a.[Row] + a.Height > b.[Row]
    ORDER BY a.TableNo, b.TableNo;
    IF @NoA IS NOT NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success,
               CONCAT(N'Table ', @NoA, N' and Table ', @NoB, N' would overlap: that spot on the floor plan is already taken.') AS Message;
        RETURN;
    END

    DECLARE @Updated INT;
    BEGIN TRANSACTION;

    UPDATE t
       SET GridCol = c.Col, GridRow = c.[Row], GridWidth = c.Width, GridHeight = c.Height,
           SeatCount = COALESCE(c.Seats, t.SeatCount)
    FROM dbo.LibraryTable AS t
    JOIN #Change AS c ON c.TableNo = t.TableNo
    WHERE t.IsActive = 1;

    SET @Updated = @@ROWCOUNT;
    COMMIT;

    SELECT CAST(1 AS BIT) AS Success, CONCAT(N'Layout saved. ', @Updated, N' table(s) updated.') AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Login]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 4) LOG IN -------------------------------------------------------------------
-- Returns one row: Success (1/0), Message, plus user details when successful
CREATE   PROCEDURE [dbo].[usp_Login]
    @FacultyId NVARCHAR(30),
    @Password  NVARCHAR(128)
AS
BEGIN
    SET NOCOUNT ON;

    SET @FacultyId = UPPER(LTRIM(RTRIM(@FacultyId)));

    DECLARE @Id INT, @Salt UNIQUEIDENTIFIER, @StoredHash VARBINARY(64), @IsActive BIT;

    SELECT @Id = Id, @Salt = PasswordSalt, @StoredHash = PasswordHash, @IsActive = IsActive
    FROM dbo.Faculty
    WHERE FacultyId = @FacultyId;

    -- Same message for "no such user" and "wrong password" so IDs can't be guessed
    IF @Id IS NULL
       OR @StoredHash <> HASHBYTES('SHA2_512', @Password + CAST(@Salt AS NVARCHAR(36)))
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Invalid Faculty ID or password.' AS Message,
               CAST(NULL AS INT) AS Id, CAST(NULL AS NVARCHAR(30)) AS FacultyId,
               CAST(NULL AS NVARCHAR(50)) AS FirstName, CAST(NULL AS NVARCHAR(50)) AS LastName,
               CAST(NULL AS NVARCHAR(254)) AS Email;
        RETURN;
    END

    IF @IsActive = 0
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'This account has been deactivated.' AS Message,
               CAST(NULL AS INT) AS Id, CAST(NULL AS NVARCHAR(30)) AS FacultyId,
               CAST(NULL AS NVARCHAR(50)) AS FirstName, CAST(NULL AS NVARCHAR(50)) AS LastName,
               CAST(NULL AS NVARCHAR(254)) AS Email;
        RETURN;
    END

    UPDATE dbo.Faculty SET LastLoginAt = SYSUTCDATETIME() WHERE Id = @Id;

    SELECT CAST(1 AS BIT) AS Success, N'Login successful.' AS Message,
           Id, FacultyId, FirstName, LastName, Email
    FROM dbo.Faculty
    WHERE Id = @Id;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Maintenance_Active]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 15) MAINTENANCE: windows in effect at @Now ----------------------------------
CREATE   PROCEDURE [dbo].[usp_Maintenance_Active]
    @Now DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT m.Id,
           t.TableNo,
           CAST(CASE WHEN m.TableId IS NULL THEN 1 ELSE 0 END AS BIT) AS AllTables,
           m.Reason, m.StartsAt, m.EndsAt, m.CreatedBy
    FROM dbo.MaintenanceWindow AS m
    LEFT JOIN dbo.LibraryTable AS t ON t.Id = m.TableId
    WHERE m.EndedEarlyAt IS NULL
      AND m.StartsAt <= @Now
      AND m.EndsAt > @Now
    ORDER BY m.EndsAt, m.Id;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Maintenance_End]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 17) MAINTENANCE: end a window early -----------------------------------------
-- Returns: Success, Message
CREATE   PROCEDURE [dbo].[usp_Maintenance_End]
    @Id  INT,
    @Now DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.MaintenanceWindow
       SET EndedEarlyAt = @Now
     WHERE Id = @Id
       AND EndedEarlyAt IS NULL
       AND StartsAt <= @Now
       AND EndsAt > @Now;

    IF @@ROWCOUNT = 0
        SELECT CAST(0 AS BIT) AS Success, N'That maintenance period is not active.' AS Message;
    ELSE
        SELECT CAST(1 AS BIT) AS Success, N'Maintenance ended.' AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Maintenance_Start]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 16) MAINTENANCE: start a window (@TableNo NULL = all tables) ---------------
-- Returns: Success, Message, Id
CREATE   PROCEDURE [dbo].[usp_Maintenance_Start]
    @TableNo   INT = NULL,
    @Reason    NVARCHAR(200),
    @StartsAt  DATETIME2(0),
    @EndsAt    DATETIME2(0),
    @CreatedBy NVARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @TableId INT = NULL;

    IF @TableNo IS NOT NULL
    BEGIN
        SELECT @TableId = Id FROM dbo.LibraryTable WHERE TableNo = @TableNo AND IsActive = 1;
        IF @TableId IS NULL
        BEGIN
            SELECT CAST(0 AS BIT) AS Success, N'That table does not exist.' AS Message, CAST(NULL AS INT) AS Id;
            RETURN;
        END
    END

    IF @EndsAt <= @StartsAt
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'The end time must be after the start time.' AS Message, CAST(NULL AS INT) AS Id;
        RETURN;
    END

    INSERT INTO dbo.MaintenanceWindow (TableId, Reason, StartsAt, EndsAt, CreatedBy)
    VALUES (@TableId, @Reason, @StartsAt, @EndsAt, @CreatedBy);

    SELECT CAST(1 AS BIT) AS Success, N'Maintenance started.' AS Message, CAST(SCOPE_IDENTITY() AS INT) AS Id;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Noise_HourlyReadings]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 18c) WORKING-HOURS ANALYTICS: hourly rolled-up sensor readings --------------
CREATE   PROCEDURE [dbo].[usp_Noise_HourlyReadings]
    @From    DATETIME2(0),
    @To      DATETIME2(0),
    @TableNo INT = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT hr.HourUtc,
           t.TableNo,
           CAST(ROUND(hr.LevelSum * 1.0 / NULLIF(hr.ReadingCount, 0), 0) AS INT) AS AvgLevel,
           hr.MinLevel,
           hr.MaxLevel,
           hr.ReadingCount,
           hr.IsSample
    FROM dbo.DeviceHourlyReading AS hr
    JOIN dbo.LibraryTable AS t ON t.Id = hr.TableId
    WHERE hr.HourUtc >= @From
      AND hr.HourUtc < @To
      AND (@TableNo IS NULL OR t.TableNo = @TableNo)
    ORDER BY hr.HourUtc, t.TableNo;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_RewardPeriod_Current]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- FIX 2: usp_RewardPeriod_Current (Fixes the rewards crash)
CREATE   PROCEDURE [dbo].[usp_RewardPeriod_Current]
    @Now          DATETIME2(0),
    @DefaultStart DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;

    IF NOT EXISTS (SELECT 1 FROM dbo.RewardPeriod WHERE EndedAt IS NULL)
    BEGIN
        BEGIN TRY
            INSERT INTO dbo.RewardPeriod (StartedAt)
            VALUES (ISNULL((SELECT MAX(EndedAt) FROM dbo.RewardPeriod), @DefaultStart));
        END TRY
        BEGIN CATCH
            IF ERROR_NUMBER() NOT IN (2601, 2627) THROW;
        END CATCH
    END

    SELECT TOP (1) Id, StartedAt
    FROM dbo.RewardPeriod
    WHERE EndedAt IS NULL;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Rewards_Sessions]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 19) REWARDS: completed sessions with each member, all time ------------------
-- The server works out the leaderboards from these rows (server/src/services/rewards.js).
CREATE   PROCEDURE [dbo].[usp_Rewards_Sessions]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT st.Id AS StudentId, st.FullName, st.Section,
           s.Id AS SessionId, t.TableNo,
           s.StartedAt, s.EndedAt, s.AvgLevel, s.HadAlert,
           CAST(CASE WHEN s.IsSample = 1 OR st.IsSample = 1 THEN 1 ELSE 0 END AS BIT) AS IsSample
    FROM dbo.SessionMember AS sm
    JOIN dbo.LibrarySession AS s ON s.Id = sm.SessionId
    JOIN dbo.Student        AS st ON st.Id = sm.StudentId
    JOIN dbo.LibraryTable   AS t  ON t.Id = s.TableId
    WHERE s.EndedAt IS NOT NULL
    ORDER BY st.Id, s.StartedAt;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_SampleData_Clear]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 29) SAMPLE DATA: remove everything flagged IsSample --------------------------
-- Real students, sessions and tables are never touched.
CREATE   PROCEDURE [dbo].[usp_SampleData_Clear]
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRANSACTION;

    DELETE sm
    FROM dbo.SessionMember AS sm
    JOIN dbo.LibrarySession AS s ON s.Id = sm.SessionId
    WHERE s.IsSample = 1;

    DELETE FROM dbo.DeviceHourlyReading WHERE IsSample = 1;
    DELETE FROM dbo.Alert WHERE IsSample = 1;
    DELETE FROM dbo.LibrarySession WHERE IsSample = 1;
    DELETE FROM dbo.Student
    WHERE IsSample = 1 AND NOT EXISTS (SELECT 1 FROM dbo.SessionMember AS sm WHERE sm.StudentId = Student.Id);
    DELETE FROM dbo.Device
    WHERE IsSample = 1
      AND NOT EXISTS (SELECT 1 FROM dbo.Alert AS a WHERE a.DeviceId = Device.Id)
      AND NOT EXISTS (SELECT 1 FROM dbo.DeviceHourlyReading AS hr WHERE hr.DeviceId = Device.Id);
    DELETE FROM dbo.LibraryTable
    WHERE IsSample = 1
      AND NOT EXISTS (SELECT 1 FROM dbo.Device AS d WHERE d.TableId = LibraryTable.Id)
      AND NOT EXISTS (SELECT 1 FROM dbo.LibrarySession AS s WHERE s.TableId = LibraryTable.Id)
      AND NOT EXISTS (SELECT 1 FROM dbo.Alert AS a WHERE a.TableId = LibraryTable.Id)
      AND NOT EXISTS (SELECT 1 FROM dbo.MaintenanceWindow AS m WHERE m.TableId = LibraryTable.Id)
      AND NOT EXISTS (SELECT 1 FROM dbo.DeviceHourlyReading AS hr WHERE hr.TableId = LibraryTable.Id);

    COMMIT;

    SELECT CAST(1 AS BIT) AS Success, N'Sample data removed. Real records were kept.' AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Schema_Version]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 4. Also, fix the schema version so the server stops warning you
CREATE   PROCEDURE [dbo].[usp_Schema_Version]
AS
BEGIN
    SET NOCOUNT ON;
    SELECT CAST(4 AS INT) AS SchemaVersion;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Session_CloseStale]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 26) CLOSE SESSIONS LEFT OPEN -------------------------------------------------
-- A session can run for at most @MaxHours; longer ones are closed at that limit.
CREATE   PROCEDURE [dbo].[usp_Session_CloseStale]
    @Now      DATETIME2(0),
    @MaxHours INT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE dbo.LibrarySession
       SET EndedAt = DATEADD(HOUR, @MaxHours, StartedAt)
     WHERE EndedAt IS NULL
       AND StartedAt <= DATEADD(HOUR, -@MaxHours, @Now);   -- same rule, written so the index can be used
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Session_End]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 25) END A SESSION (student leaves the table) --------------------------------
-- Returns: Success, Message
CREATE   PROCEDURE [dbo].[usp_Session_End]
    @StudentId INT,
    @Now       DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE s
       SET s.EndedAt = @Now
    FROM dbo.LibrarySession AS s
    WHERE s.EndedAt IS NULL
      AND EXISTS (SELECT 1 FROM dbo.SessionMember AS sm WHERE sm.SessionId = s.Id AND sm.StudentId = @StudentId);

    IF @@ROWCOUNT = 0
        SELECT CAST(0 AS BIT) AS Success, N'You do not have a table in use.' AS Message;
    ELSE
        SELECT CAST(1 AS BIT) AS Success, N'Session ended.' AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Session_Start]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 24) START A SESSION (choose table, confirm) ---------------------------------
-- Checks the student is free, the table exists, is not under maintenance, and has
-- a free seat (one student takes one seat). Runs in one transaction with a row lock on the table.
-- Returns: Success, Message, SessionId
CREATE   PROCEDURE [dbo].[usp_Session_Start]
    @StudentId INT,
    @TableNo   INT,
    @Now       DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @TableId INT, @Seats INT, @Occupied INT, @SessionId BIGINT;

    BEGIN TRANSACTION;

    IF EXISTS (SELECT 1 FROM dbo.SessionMember AS sm
               JOIN dbo.LibrarySession AS s ON s.Id = sm.SessionId
               WHERE sm.StudentId = @StudentId AND s.EndedAt IS NULL)
    BEGIN
        ROLLBACK;
        SELECT CAST(0 AS BIT) AS Success, N'You already have a table. End your current session first.' AS Message,
               CAST(NULL AS BIGINT) AS SessionId;
        RETURN;
    END

    SELECT @TableId = t.Id, @Seats = t.SeatCount
    FROM dbo.LibraryTable AS t WITH (UPDLOCK, HOLDLOCK)
    WHERE t.TableNo = @TableNo AND t.IsActive = 1;

    IF @TableId IS NULL
    BEGIN
        ROLLBACK;
        SELECT CAST(0 AS BIT) AS Success, N'That table does not exist.' AS Message, CAST(NULL AS BIGINT) AS SessionId;
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.MaintenanceWindow
               WHERE EndedEarlyAt IS NULL AND StartsAt <= @Now AND EndsAt > @Now
                 AND (TableId IS NULL OR TableId = @TableId))
    BEGIN
        ROLLBACK;
        SELECT CAST(0 AS BIT) AS Success, N'That table is under maintenance right now.' AS Message,
               CAST(NULL AS BIGINT) AS SessionId;
        RETURN;
    END

    SELECT @Occupied = COUNT(*)
    FROM dbo.LibrarySession
    WHERE TableId = @TableId AND EndedAt IS NULL;

    IF @Occupied >= @Seats
    BEGIN
        ROLLBACK;
        SELECT CAST(0 AS BIT) AS Success,
               CONCAT(N'Table ', @TableNo, N' is full.') AS Message,
               CAST(NULL AS BIGINT) AS SessionId;
        RETURN;
    END

    INSERT INTO dbo.LibrarySession (TableId, StartedAt, IsSample)
    VALUES (@TableId, @Now, 0);
    SET @SessionId = CAST(SCOPE_IDENTITY() AS BIGINT);

    INSERT INTO dbo.SessionMember (SessionId, StudentId) VALUES (@SessionId, @StudentId);

    COMMIT;

    SELECT CAST(1 AS BIT) AS Success, N'Session started.' AS Message, @SessionId AS SessionId;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Settings_WorkingHours_Get]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 18d) SETTINGS: get and save working hours -----------------------------------
CREATE   PROCEDURE [dbo].[usp_Settings_WorkingHours_Get]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (1)
           CAST(WorkStartHour AS INT) AS StartHour,
           CAST(WorkEndHour AS INT)   AS EndHour,
           ExcludeWeekends
    FROM dbo.LibrarySetting
    WHERE Id = 1;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Settings_WorkingHours_Set]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[usp_Settings_WorkingHours_Set]
    @StartHour       INT,
    @EndHour         INT,
    @ExcludeWeekends BIT
AS
BEGIN
    SET NOCOUNT ON;

    IF @StartHour IS NULL OR @EndHour IS NULL OR @StartHour < 0 OR @StartHour > 22
       OR @EndHour < 1 OR @EndHour > 23 OR @EndHour <= @StartHour
    BEGIN
        SELECT CAST(0 AS BIT) AS Success,
               N'Opening hour must be earlier than closing hour (0 to 23).' AS Message,
               CAST(NULL AS INT) AS StartHour,
               CAST(NULL AS INT) AS EndHour,
               CAST(NULL AS BIT) AS ExcludeWeekends;
        RETURN;
    END

    UPDATE dbo.LibrarySetting
       SET WorkStartHour   = @StartHour,
           WorkEndHour     = @EndHour,
           ExcludeWeekends = ISNULL(@ExcludeWeekends, 0),
           UpdatedAt       = SYSUTCDATETIME()
     WHERE Id = 1;

    IF @@ROWCOUNT = 0
        INSERT INTO dbo.LibrarySetting (Id, WorkStartHour, WorkEndHour, ExcludeWeekends)
        VALUES (1, @StartHour, @EndHour, ISNULL(@ExcludeWeekends, 0));

    SELECT CAST(1 AS BIT) AS Success,
           N'Working hours saved.' AS Message,
           CAST(@StartHour AS INT) AS StartHour,
           CAST(@EndHour AS INT) AS EndHour,
           CAST(ISNULL(@ExcludeWeekends, 0) AS BIT) AS ExcludeWeekends;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_SignUp]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 3) SIGN UP ------------------------------------------------------------------
-- Returns one row: Success (1/0), Message
CREATE   PROCEDURE [dbo].[usp_SignUp]
    @FacultyId       NVARCHAR(30),
    @FirstName       NVARCHAR(50),
    @LastName        NVARCHAR(50),
    @MiddleInitial   NVARCHAR(2) = NULL,
    @Email           NVARCHAR(254),
    @Password        NVARCHAR(128),
    @ConfirmPassword NVARCHAR(128)
AS
BEGIN
    SET NOCOUNT ON;

    -- Clean up inputs
    SET @FacultyId     = UPPER(LTRIM(RTRIM(@FacultyId)));
    SET @FirstName     = LTRIM(RTRIM(@FirstName));
    SET @LastName      = LTRIM(RTRIM(@LastName));
    SET @MiddleInitial = NULLIF(UPPER(LTRIM(RTRIM(@MiddleInitial))), N'');
    SET @Email         = LOWER(LTRIM(RTRIM(@Email)));

    -- Validation
    IF ISNULL(@FacultyId, N'') = N'' OR ISNULL(@FirstName, N'') = N''
       OR ISNULL(@LastName, N'') = N'' OR ISNULL(@Email, N'') = N''
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Please fill in all required fields.' AS Message;
        RETURN;
    END

    IF @Email NOT LIKE N'_%@_%._%' OR @Email LIKE N'% %'
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Please enter a valid email address.' AS Message;
        RETURN;
    END

    IF LEN(ISNULL(@Password, N'')) < 8
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Password must be at least 8 characters.' AS Message;
        RETURN;
    END

    IF @Password <> @ConfirmPassword
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Passwords do not match.' AS Message;
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Faculty WHERE FacultyId = @FacultyId)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That Faculty ID is already registered.' AS Message;
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Faculty WHERE Email = @Email)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That email address is already registered.' AS Message;
        RETURN;
    END

    -- Salt + hash the password (the plain password is never stored)
    DECLARE @Salt UNIQUEIDENTIFIER = NEWID();
    DECLARE @Hash VARBINARY(64) =
        HASHBYTES('SHA2_512', @Password + CAST(@Salt AS NVARCHAR(36)));

    BEGIN TRY
        INSERT INTO dbo.Faculty
            (FacultyId, FirstName, LastName, MiddleInitial, Email, PasswordHash, PasswordSalt)
        VALUES
            (@FacultyId, @FirstName, @LastName, @MiddleInitial, @Email, @Hash, @Salt);

        SELECT CAST(1 AS BIT) AS Success, N'Account created successfully.' AS Message;
    END TRY
    BEGIN CATCH
        -- 2627 / 2601 = unique constraint violation (e.g. two sign-ups at the same instant)
        IF ERROR_NUMBER() IN (2627, 2601)
            SELECT CAST(0 AS BIT) AS Success, N'Faculty ID or email is already registered.' AS Message;
        ELSE
            SELECT CAST(0 AS BIT) AS Success, N'Something went wrong. Please try again.' AS Message;
    END CATCH
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Student_ActiveSession]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 23) STUDENT'S OPEN SESSION (if any) -----------------------------------------
CREATE   PROCEDURE [dbo].[usp_Student_ActiveSession]
    @StudentId INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (1) s.Id AS SessionId, t.TableNo, s.StartedAt
    FROM dbo.SessionMember AS sm
    JOIN dbo.LibrarySession AS s ON s.Id = sm.SessionId
    JOIN dbo.LibraryTable   AS t ON t.Id = s.TableId
    WHERE sm.StudentId = @StudentId AND s.EndedAt IS NULL
    ORDER BY s.StartedAt DESC;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Student_Find]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 22) STUDENT LOOKUP (login step 1) -------------------------------------------
CREATE   PROCEDURE [dbo].[usp_Student_Find]
    @StudentNo NVARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (1) Id, StudentNo, FirstName, LastName, MiddleInitial, Section, FullName
    FROM dbo.Student
    WHERE StudentNo = LTRIM(RTRIM(@StudentNo));
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Student_Register]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

/* ============================================================================
   STUDENTS, SESSIONS AND TABLE MANAGEMENT
   ============================================================================ */

-- 21) STUDENT SIGN UP ---------------------------------------------------------
-- Student number: XX-XXXX (e.g. 21-0001). Section: BSIT-3D, BSCS-1D, BSEE-2D ...
-- Returns: Success, Message
CREATE   PROCEDURE [dbo].[usp_Student_Register]
    @StudentNo     NVARCHAR(30),
    @LastName      NVARCHAR(50),
    @FirstName     NVARCHAR(50),
    @MiddleInitial NVARCHAR(2) = NULL,
    @Section       NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    SET @StudentNo     = LTRIM(RTRIM(@StudentNo));
    SET @LastName      = LTRIM(RTRIM(@LastName));
    SET @FirstName     = LTRIM(RTRIM(@FirstName));
    SET @MiddleInitial = NULLIF(UPPER(LTRIM(RTRIM(@MiddleInitial))), N'');
    SET @Section       = UPPER(LTRIM(RTRIM(@Section)));

    IF @StudentNo NOT LIKE N'[0-9][0-9]-[0-9][0-9][0-9][0-9]'
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Student number must look like 21-0001.' AS Message;
        RETURN;
    END

    IF ISNULL(@LastName, N'') = N'' OR ISNULL(@FirstName, N'') = N''
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Please enter your first and last name.' AS Message;
        RETURN;
    END

    IF @Section NOT LIKE N'BS[A-Z][A-Z]%-[1-6][A-Z]'
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Section must look like BSIT-3D.' AS Message;
        RETURN;
    END

    IF EXISTS (SELECT 1 FROM dbo.Student WHERE StudentNo = @StudentNo)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That student number is already registered.' AS Message;
        RETURN;
    END

    INSERT INTO dbo.Student (StudentNo, FullName, FirstName, LastName, MiddleInitial, Section, RegisteredAt)
    VALUES (@StudentNo,
            CONCAT(@LastName, N', ', @FirstName,
                   CASE WHEN @MiddleInitial IS NULL THEN N'' ELSE CONCAT(N' ', @MiddleInitial, N'.') END),
            @FirstName, @LastName, @MiddleInitial, @Section, SYSUTCDATETIME());

    SELECT CAST(1 AS BIT) AS Success, N'Account created successfully.' AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Table_Add]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 27) TABLES: add a table ------------------------------------------------------
-- Returns: Success, Message
CREATE   PROCEDURE [dbo].[usp_Table_Add]
    @TableNo   INT,
    @SeatCount INT,
    @GridCol   INT,
    @GridRow   INT,
    @GridWidth INT,
    @GridHeight INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @TableNo IS NULL OR @TableNo < 1 OR @TableNo > 999
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Table number must be between 1 and 999.' AS Message; RETURN;
    END
    IF @SeatCount IS NULL OR @SeatCount < 1 OR @SeatCount > 20
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Seats must be between 1 and 20.' AS Message; RETURN;
    END
    IF @GridCol < 0 OR @GridCol > 11 OR @GridRow < 0 OR @GridRow > 99
       OR @GridWidth < 1 OR @GridWidth > 12 OR @GridHeight < 1 OR @GridHeight > 12
       OR @GridCol + @GridWidth > 12
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That spot on the floor plan is outside the grid.' AS Message; RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.LibraryTable WHERE TableNo = @TableNo)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, CONCAT(N'Table ', @TableNo, N' already exists.') AS Message; RETURN;
    END
    IF EXISTS (SELECT 1 FROM dbo.LibraryTable
               WHERE IsActive = 1
                 AND GridCol < @GridCol + @GridWidth AND GridCol + GridWidth > @GridCol
                 AND GridRow < @GridRow + @GridHeight AND GridRow + GridHeight > @GridRow)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That spot on the floor plan is already taken.' AS Message; RETURN;
    END

    INSERT INTO dbo.LibraryTable (TableNo, SeatCount, GridCol, GridRow, GridWidth, GridHeight, IsActive, IsSample)
    VALUES (@TableNo, @SeatCount, @GridCol, @GridRow, @GridWidth, @GridHeight, 1, 0);

    SELECT CAST(1 AS BIT) AS Success, CONCAT(N'Table ', @TableNo, N' added.') AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Table_Delete]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 28c) TABLES: delete a table ---------------------------------------------------
-- Permanently removes the table, its device and everything recorded for it (sessions, alerts,
-- hourly readings, maintenance windows). A table with students seated right now is refused.
-- All or nothing. The row lock is the same one usp_Session_Start takes, so nobody can sit down mid-delete.
-- Returns: Success, Message
CREATE   PROCEDURE [dbo].[usp_Table_Delete]
    @TableNo INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    BEGIN TRANSACTION;

    DECLARE @TableId INT, @Occupied INT;
    SELECT @TableId = t.Id
    FROM dbo.LibraryTable AS t WITH (UPDLOCK, HOLDLOCK)
    WHERE t.TableNo = @TableNo AND t.IsActive = 1;

    IF @TableId IS NULL
    BEGIN
        ROLLBACK;
        SELECT CAST(0 AS BIT) AS Success, N'That table does not exist.' AS Message; RETURN;
    END

    SELECT @Occupied = COUNT(*) FROM dbo.LibrarySession WHERE TableId = @TableId AND EndedAt IS NULL;
    IF @Occupied > 0
    BEGIN
        ROLLBACK;
        SELECT CAST(0 AS BIT) AS Success,
               CONCAT(N'Table ', @TableNo, N' has ', @Occupied, N' ', CASE WHEN @Occupied = 1 THEN N'student' ELSE N'students' END,
                      N' seated. End their sessions first, then delete the table.') AS Message;
        RETURN;
    END

    DELETE FROM dbo.Alert
    WHERE TableId = @TableId OR DeviceId IN (SELECT Id FROM dbo.Device WHERE TableId = @TableId);

    DELETE FROM dbo.DeviceHourlyReading
    WHERE TableId = @TableId OR DeviceId IN (SELECT Id FROM dbo.Device WHERE TableId = @TableId);

    DELETE sm
    FROM dbo.SessionMember AS sm
    JOIN dbo.LibrarySession AS s ON s.Id = sm.SessionId
    WHERE s.TableId = @TableId;

    DELETE FROM dbo.LibrarySession WHERE TableId = @TableId;
    DELETE FROM dbo.MaintenanceWindow WHERE TableId = @TableId;   -- windows for ALL tables (TableId NULL) stay
    DELETE FROM dbo.Device WHERE TableId = @TableId;
    DELETE FROM dbo.LibraryTable WHERE Id = @TableId;

    COMMIT;

    SELECT CAST(1 AS BIT) AS Success, CONCAT(N'Table ', @TableNo, N' deleted.') AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Table_SetSeats]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 28) TABLES: change seat count ------------------------------------------------
-- Cannot go below the number of people seated right now.
-- Returns: Success, Message
CREATE   PROCEDURE [dbo].[usp_Table_SetSeats]
    @TableNo   INT,
    @SeatCount INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @SeatCount IS NULL OR @SeatCount < 1 OR @SeatCount > 20
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Seats must be between 1 and 20.' AS Message; RETURN;
    END

    DECLARE @TableId INT, @Occupied INT;
    SELECT @TableId = Id FROM dbo.LibraryTable WHERE TableNo = @TableNo AND IsActive = 1;
    IF @TableId IS NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That table does not exist.' AS Message; RETURN;
    END

    SELECT @Occupied = COUNT(*)
    FROM dbo.LibrarySession WHERE TableId = @TableId AND EndedAt IS NULL;

    IF @SeatCount < @Occupied
    BEGIN
        SELECT CAST(0 AS BIT) AS Success,
               CONCAT(N'Table ', @TableNo, N' has ', @Occupied, N' students seated, so it cannot have fewer than ', @Occupied, N' seats.') AS Message;
        RETURN;
    END

    UPDATE dbo.LibraryTable SET SeatCount = @SeatCount WHERE Id = @TableId;

    SELECT CAST(1 AS BIT) AS Success, CONCAT(N'Table ', @TableNo, N' now has ', @SeatCount, N' seats.') AS Message;
END
GO
/****** Object:  StoredProcedure [dbo].[usp_Table_Update]    Script Date: 12/3/2026 8:21:38 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 28b) TABLES: change the table number and/or the seat count in one step ------
-- @NewTableNo NULL = keep the number. @SeatCount NULL = keep the seats.
-- The number must be free, and seats cannot go below the number of people seated right now.
-- Sessions, devices and maintenance point at the table's Id, so renumbering keeps all of them.
-- Returns: Success, Message
CREATE   PROCEDURE [dbo].[usp_Table_Update]
    @TableNo    INT,
    @NewTableNo INT = NULL,
    @SeatCount  INT = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    IF @NewTableNo IS NOT NULL AND (@NewTableNo < 1 OR @NewTableNo > 999)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Table number must be between 1 and 999.' AS Message; RETURN;
    END
    IF @SeatCount IS NOT NULL AND (@SeatCount < 1 OR @SeatCount > 20)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'Seats must be between 1 and 20.' AS Message; RETURN;
    END

    DECLARE @TableId INT, @Occupied INT;
    SELECT @TableId = Id FROM dbo.LibraryTable WHERE TableNo = @TableNo AND IsActive = 1;
    IF @TableId IS NULL
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, N'That table does not exist.' AS Message; RETURN;
    END

    IF @NewTableNo IS NOT NULL AND @NewTableNo <> @TableNo
       AND EXISTS (SELECT 1 FROM dbo.LibraryTable WHERE TableNo = @NewTableNo)
    BEGIN
        SELECT CAST(0 AS BIT) AS Success, CONCAT(N'Table ', @NewTableNo, N' already exists.') AS Message; RETURN;
    END

    IF @SeatCount IS NOT NULL
    BEGIN
        SELECT @Occupied = COUNT(*) FROM dbo.LibrarySession WHERE TableId = @TableId AND EndedAt IS NULL;
        IF @SeatCount < @Occupied
        BEGIN
            SELECT CAST(0 AS BIT) AS Success,
                   CONCAT(N'Table ', @TableNo, N' has ', @Occupied, N' students seated, so it cannot have fewer than ', @Occupied, N' seats.') AS Message;
            RETURN;
        END
    END

    UPDATE dbo.LibraryTable
       SET TableNo   = COALESCE(@NewTableNo, TableNo),
           SeatCount = COALESCE(@SeatCount, SeatCount)
     WHERE Id = @TableId;

    SELECT CAST(1 AS BIT) AS Success,
           CONCAT(N'Table ', @TableNo,
                  CASE WHEN @NewTableNo IS NOT NULL AND @NewTableNo <> @TableNo
                       THEN CONCAT(N' is now Table ', @NewTableNo) ELSE N'' END,
                  CASE WHEN @SeatCount IS NOT NULL
                       THEN CONCAT(CASE WHEN @NewTableNo IS NOT NULL AND @NewTableNo <> @TableNo THEN N', ' ELSE N' ' END,
                                   N'has ', @SeatCount, N' seats')
                       ELSE N'' END,
                  N'.') AS Message;
END
GO
USE [master]
GO
ALTER DATABASE [SHUSH] SET  READ_WRITE 
GO
