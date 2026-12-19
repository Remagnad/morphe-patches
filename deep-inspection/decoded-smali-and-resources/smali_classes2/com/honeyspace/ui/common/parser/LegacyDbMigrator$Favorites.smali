.class final enum Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Favorites"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum APP_WIDGET_ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum APP_WIDGET_PROVIDER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum CELL_X:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum CELL_Y:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum COLOR:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum CONTAINER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum HIDDEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum ICON:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum ICON_PACKAGE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum ICON_RESOURCE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum INTENT:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum ITEM_TYPE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum OPTIONS:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum PROFILE_ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum RANK:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum RESTORED:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum SCREEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum SPAN_X:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum SPAN_Y:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

.field public static final enum TITLE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;


# instance fields
.field private final key:Ljava/lang/String;

.field private final type:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;
    .locals 3

    const/16 v0, 0x15

    new-array v0, v0, [Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->TITLE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->CONTAINER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->SCREEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->CELL_X:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->CELL_Y:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->SPAN_X:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->SPAN_Y:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->RANK:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ITEM_TYPE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->INTENT:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->APP_WIDGET_ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->APP_WIDGET_PROVIDER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ICON_PACKAGE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ICON_RESOURCE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ICON:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->RESTORED:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->PROFILE_ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->OPTIONS:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->COLOR:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->HIDDEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    sget-object v1, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;->INTEGER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    const-string v2, "ID"

    const/4 v3, 0x0

    const-string v4, "_id"

    invoke-direct {v0, v2, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;->TEXT:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    const-string v3, "TITLE"

    const/4 v4, 0x1

    const-string v5, "title"

    invoke-direct {v0, v3, v4, v5, v2}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->TITLE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/4 v3, 0x2

    const-string v4, "container"

    const-string v5, "CONTAINER"

    invoke-direct {v0, v5, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->CONTAINER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/4 v3, 0x3

    const-string v4, "screen"

    const-string v5, "SCREEN"

    invoke-direct {v0, v5, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->SCREEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/4 v3, 0x4

    const-string v4, "cellX"

    const-string v5, "CELL_X"

    invoke-direct {v0, v5, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->CELL_X:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/4 v3, 0x5

    const-string v4, "cellY"

    const-string v5, "CELL_Y"

    invoke-direct {v0, v5, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->CELL_Y:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/4 v3, 0x6

    const-string v4, "spanX"

    const-string v5, "SPAN_X"

    invoke-direct {v0, v5, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->SPAN_X:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/4 v3, 0x7

    const-string v4, "spanY"

    const-string v5, "SPAN_Y"

    invoke-direct {v0, v5, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->SPAN_Y:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v3, 0x8

    const-string v4, "rank"

    const-string v5, "RANK"

    invoke-direct {v0, v5, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->RANK:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v3, 0x9

    const-string v4, "itemType"

    const-string v5, "ITEM_TYPE"

    invoke-direct {v0, v5, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ITEM_TYPE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v3, 0xa

    const-string v4, "intent"

    const-string v5, "INTENT"

    invoke-direct {v0, v5, v3, v4, v2}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->INTENT:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v3, 0xb

    const-string v4, "appWidgetId"

    const-string v5, "APP_WIDGET_ID"

    invoke-direct {v0, v5, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->APP_WIDGET_ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v3, 0xc

    const-string v4, "appWidgetProvider"

    const-string v5, "APP_WIDGET_PROVIDER"

    invoke-direct {v0, v5, v3, v4, v2}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->APP_WIDGET_PROVIDER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v3, 0xd

    const-string v4, "iconPackage"

    const-string v5, "ICON_PACKAGE"

    invoke-direct {v0, v5, v3, v4, v2}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ICON_PACKAGE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v3, 0xe

    const-string v4, "iconResource"

    const-string v5, "ICON_RESOURCE"

    invoke-direct {v0, v5, v3, v4, v2}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ICON_RESOURCE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const-string v2, "icon"

    sget-object v3, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;->BLOB:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    const-string v4, "ICON"

    const/16 v5, 0xf

    invoke-direct {v0, v4, v5, v2, v3}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->ICON:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v2, 0x10

    const-string v3, "restored"

    const-string v4, "RESTORED"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->RESTORED:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v2, 0x11

    const-string v3, "profileId"

    const-string v4, "PROFILE_ID"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->PROFILE_ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v2, 0x12

    const-string v3, "options"

    const-string v4, "OPTIONS"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->OPTIONS:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v2, 0x13

    const-string v3, "color"

    const-string v4, "COLOR"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->COLOR:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    const/16 v2, 0x14

    const-string v3, "hidden"

    const-string v4, "HIDDEN"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->HIDDEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    invoke-static {}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->$values()[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->$VALUES:[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->key:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->type:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->$VALUES:[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;

    return-object v0
.end method


# virtual methods
.method public final getKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->key:Ljava/lang/String;

    return-object p0
.end method

.method public final getType()Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$Favorites;->type:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    return-object p0
.end method
