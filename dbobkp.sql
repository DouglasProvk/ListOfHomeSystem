/*
 Navicat Premium Dump SQL

 Source Server         : Yusuf
 Source Server Type    : SQL Server
 Source Server Version : 16001000 (16.00.1000)
 Source Host           : 194.15.52.40:1433
 Source Catalog        : ListOfHomeDB
 Source Schema         : dbo

 Target Server Type    : SQL Server
 Target Server Version : 16001000 (16.00.1000)
 File Encoding         : 65001

 Date: 20/10/2025 20:01:58
*/


-- ----------------------------
-- Table structure for Presents
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[Presents]') AND type IN ('U'))
	DROP TABLE [dbo].[Presents]
GO

CREATE TABLE [dbo].[Presents] (
  [Id] int  IDENTITY(1,1) NOT NULL,
  [Name] nvarchar(100) COLLATE Latin1_General_CI_AS  NOT NULL,
  [Description] nvarchar(500) COLLATE Latin1_General_CI_AS  NOT NULL,
  [IsReserved] bit DEFAULT 0 NOT NULL,
  [ReservedByUserId] int  NULL
)
GO

ALTER TABLE [dbo].[Presents] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of Presents
-- ----------------------------
SET IDENTITY_INSERT [dbo].[Presents] ON
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'7', N'Liquidificador', N'Preto, inox e bambu', N'1', N'9')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'8', N'Sanduicheira', N'Preto, inox e bambu', N'1', N'10')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'9', N'Microondas', N'Preto, inox e bambu', N'1', N'4')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'10', N'Cafeteira', N'Preto, inox e bambu', N'1', N'23')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'11', N'Chaleira elétrica', N'Preto, inox e bambu', N'1', N'15')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'12', N'Panela de pressão', N'Preto, inox e bambu', N'1', N'43')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'13', N'Jogo de taças', N'-', N'1', N'13')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'14', N'Jogo de jantar', N'-', N'0', NULL)
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'15', N'Jogo de sobremesa', N'-', N'1', N'44')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'16', N'Jogo de xícaras', N'-', N'1', N'41')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'17', N'Escorredor de macarrão', N'-', N'1', N'17')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'18', N'Escorredor de arroz', N'-', N'1', N'30')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'19', N'Escorredor de louça', N'-', N'1', N'41')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'20', N'Porta condimentos', N'-', N'1', N'32')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'21', N'Potes multiuso', N'-', N'1', N'34')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'22', N'Jogo de tabuleiro redondo', N'-', N'1', N'47')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'23', N'Jogo de tabuleiro quadrado', N'-', N'1', N'18')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'24', N'Jogo de canecão', N'-', N'0', NULL)
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'25', N'Jarra de vidro', N'-', N'1', N'20')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'26', N'Garrafa térmica', N'Preto, inox e bambu', N'1', N'23')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'27', N'Lixeira de pia', N'Preto, inox e bambu', N'1', N'26')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'28', N'Mix', N'Preto, inox e bambu', N'1', N'36')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'29', N'Açucareiro/ Saleiro', N'-', N'1', N'11')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'30', N'Porta bolo', N'-', N'1', N'14')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'31', N'Cuscuzeira', N'Preto, inox e bambu', N'1', N'28')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'32', N'Travessa de vidro', N'-', N'1', N'23')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'33', N'Jogo de panela', N'Preto, inox e bambu', N'0', NULL)
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'34', N'Forma de pudim', N'Preto, inox e bambu', N'1', N'40')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'35', N'Jogo de copos', N'-', N'1', N'24')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'36', N'Galheteiro', N'Preto, inox e bambu', N'1', N'49')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'37', N'Jogo de facas', N'Preto, inox e bambu', N'1', N'8')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'38', N'Tijelas', N'-', N'1', N'12')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'39', N'Espremedor de suco', N'-', N'1', N'45')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'40', N'Fondue', N'-', N'1', N'50')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'41', N'Batedeira', N'Preto, inox e bambu', N'1', N'52')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'42', N'Jogo de utensílios', N'Preto, inox e bambu', N'1', N'48')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'43', N'Abridor de garrafas e lata', N'-', N'1', N'32')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'44', N'Jarra de água', N'-', N'1', N'27')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'45', N'Jogo de frigideira', N'Preto, inox e bambu', N'0', NULL)
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'48', N'Jogo lençol Queen', N'-', N'1', N'16')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'49', N'Jogo lençol Queen', N'-', N'1', N'16')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'50', N'Coberto', N'-', N'0', NULL)
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'52', N'Jogo de toalha', N'-', N'1', N'29')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'53', N'Jogo de toalha', N'-', N'1', N'31')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'54', N'Jogo de banheiro', N'-', N'1', N'12')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'55', N'Cesto de roupa', N'-', N'1', N'39')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'56', N'Cobre leito Queen', N'-', N'0', NULL)
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'57', N'Ferro de passar', N'-', N'1', N'37')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'59', N'Fogão Cooktop', N'Preto, Inox e bambu', N'1', N'5')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'60', N'Forno Embutir', N'Preto, Inox e bambu', N'1', N'5')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'61', N'Pote de café e Açúcar', N'-', N'1', N'7')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'62', N'Jogo de toalha', N'-', N'1', N'38')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'63', N'Jogo de taças', N'-', N'1', N'33')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'65', N'Jogo de sobremesa', N'-', N'1', N'25')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'72', N'Coberto', N'-', N'1', N'43')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'73', N'Travesseiros', N'-', N'1', N'51')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'75', N'Jogo de banheiro', N'-', N'1', N'19')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'77', N'Cobre leito Queen', N'-', N'1', N'53')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'80', N'Edredom', N'-', N'1', N'42')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'82', N'Kit Lavabo', N'-', N'1', N'46')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'83', N'Jarra de suco 
', N'-', N'1', N'21')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'84', N'Lixeira de banheiro', N'-', N'1', N'22')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'88', N'Churrasqueira - Elétrica', N'Preto, Inox e bambu', N'1', N'35')
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'91', N'Processador - Elétrico', N'Preto, Inox e bambu', N'0', NULL)
GO

INSERT INTO [dbo].[Presents] ([Id], [Name], [Description], [IsReserved], [ReservedByUserId]) VALUES (N'92', N'Air - Fryer', N'Preto, Inox e Bambu', N'1', N'54')
GO

SET IDENTITY_INSERT [dbo].[Presents] OFF
GO


-- ----------------------------
-- Table structure for Users
-- ----------------------------
IF EXISTS (SELECT * FROM sys.all_objects WHERE object_id = OBJECT_ID(N'[dbo].[Users]') AND type IN ('U'))
	DROP TABLE [dbo].[Users]
GO

CREATE TABLE [dbo].[Users] (
  [Id] int  IDENTITY(1,1) NOT NULL,
  [Username] nvarchar(100) COLLATE Latin1_General_CI_AS  NOT NULL
)
GO

ALTER TABLE [dbo].[Users] SET (LOCK_ESCALATION = TABLE)
GO


-- ----------------------------
-- Records of Users
-- ----------------------------
SET IDENTITY_INSERT [dbo].[Users] ON
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'4', N'Darciane/Bruno')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'5', N'Magno/Misheilla')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'6', N'douglas')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'7', N'Thyago')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'8', N'Jefferson(RN - NATAL)')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'9', N'Bruna')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'10', N'Jefferson')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'11', N'Magrão')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'12', N'Vovó Graca')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'13', N'McLovin')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'14', N'Letícia')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'15', N'Max/Fernanda')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'16', N'NATHALIA/WAGNER/YGOR')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'17', N'Bianca')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'18', N'Irene')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'19', N'Wesley / Letícia')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'20', N'Lidiane')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'21', N'Wesley/Letícia')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'22', N'Jair')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'23', N'Mirian/Fernando')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'24', N'Larissa')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'25', N'Ariana/Luan')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'26', N'Kamilly')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'27', N'Jonas')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'28', N'Lucia')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'29', N'Tia Maria')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'30', N'Flavio')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'31', N'Tia Fátima')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'32', N'Pina')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'33', N'Maria/jader')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'34', N'Simone')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'35', N'Leide')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'36', N'Mãe Leide e John')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'37', N'Regina')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'38', N'Elza Beatriz')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'39', N'Tia Gêmeas (Elza)')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'40', N'Carla')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'41', N'Capela/Marcella')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'42', N'Jandira')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'43', N'Augustin')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'44', N'Gustavo')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'45', N'Leilane')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'46', N'Ellen')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'47', N'Vitória')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'48', N'Tainara')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'49', N'Camilla')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'50', N'Thaynna:)')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'51', N'Letícia Andrade')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'52', N'ROBERTO MILA ALVES')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'53', N'Marco e Thiago')
GO

INSERT INTO [dbo].[Users] ([Id], [Username]) VALUES (N'54', N'Tio(a) Selina/Naldinho')
GO

SET IDENTITY_INSERT [dbo].[Users] OFF
GO


-- ----------------------------
-- Auto increment value for Presents
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[Presents]', RESEED, 92)
GO


-- ----------------------------
-- Primary Key structure for table Presents
-- ----------------------------
ALTER TABLE [dbo].[Presents] ADD CONSTRAINT [PK__Presents__3214EC076267DDAE] PRIMARY KEY CLUSTERED ([Id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Auto increment value for Users
-- ----------------------------
DBCC CHECKIDENT ('[dbo].[Users]', RESEED, 54)
GO


-- ----------------------------
-- Primary Key structure for table Users
-- ----------------------------
ALTER TABLE [dbo].[Users] ADD CONSTRAINT [PK__Users__3214EC0755CD5C96] PRIMARY KEY CLUSTERED ([Id])
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON)  
ON [PRIMARY]
GO


-- ----------------------------
-- Foreign Keys structure for table Presents
-- ----------------------------
ALTER TABLE [dbo].[Presents] ADD CONSTRAINT [FK__Presents__Reserv__3A81B327] FOREIGN KEY ([ReservedByUserId]) REFERENCES [dbo].[Users] ([Id]) ON DELETE NO ACTION ON UPDATE NO ACTION
GO

