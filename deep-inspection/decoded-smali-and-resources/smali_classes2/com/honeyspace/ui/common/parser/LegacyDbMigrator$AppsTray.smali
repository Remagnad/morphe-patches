.class final enum Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/parser/LegacyDbMigrator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AppsTray"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum COLOR:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum COMPONENT_NAME:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum CONTAINER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum HIDDEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum ITEM_TYPE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum OPTIONS:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum PROFILE_ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum RANK:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum RESTORED:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum SCREEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

.field public static final enum TITLE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;


# instance fields
.field private final key:Ljava/lang/String;

.field private final type:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;
    .locals 3

    const/16 v0, 0xc

    new-array v0, v0, [Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->ITEM_TYPE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->COMPONENT_NAME:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->TITLE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->CONTAINER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->SCREEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->RANK:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->OPTIONS:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->COLOR:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->HIDDEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->RESTORED:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->PROFILE_ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    sget-object v1, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;->INTEGER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    const-string v2, "ID"

    const/4 v3, 0x0

    const-string v4, "_id"

    invoke-direct {v0, v2, v3, v4, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/4 v2, 0x1

    const-string v3, "itemType"

    const-string v4, "ITEM_TYPE"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->ITEM_TYPE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    sget-object v2, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;->TEXT:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    const-string v3, "COMPONENT_NAME"

    const/4 v4, 0x2

    const-string v5, "componentName"

    invoke-direct {v0, v3, v4, v5, v2}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->COMPONENT_NAME:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/4 v3, 0x3

    const-string v4, "title"

    const-string v5, "TITLE"

    invoke-direct {v0, v5, v3, v4, v2}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->TITLE:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/4 v2, 0x4

    const-string v3, "container"

    const-string v4, "CONTAINER"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->CONTAINER:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/4 v2, 0x5

    const-string v3, "screen"

    const-string v4, "SCREEN"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->SCREEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/4 v2, 0x6

    const-string v3, "rank"

    const-string v4, "RANK"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->RANK:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/4 v2, 0x7

    const-string v3, "options"

    const-string v4, "OPTIONS"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->OPTIONS:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/16 v2, 0x8

    const-string v3, "color"

    const-string v4, "COLOR"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->COLOR:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/16 v2, 0x9

    const-string v3, "hidden"

    const-string v4, "HIDDEN"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->HIDDEN:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/16 v2, 0xa

    const-string v3, "restored"

    const-string v4, "RESTORED"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->RESTORED:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    new-instance v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    const/16 v2, 0xb

    const-string v3, "profileId"

    const-string v4, "PROFILE_ID"

    invoke-direct {v0, v4, v2, v3, v1}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;-><init>(Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;)V

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->PROFILE_ID:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    invoke-static {}, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->$values()[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->$VALUES:[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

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

    iput-object p3, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->key:Ljava/lang/String;

    iput-object p4, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->type:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->$VALUES:[Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;

    return-object v0
.end method


# virtual methods
.method public final getKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->key:Ljava/lang/String;

    return-object p0
.end method

.method public final getType()Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$AppsTray;->type:Lcom/honeyspace/ui/common/parser/LegacyDbMigrator$FieldType;

    return-object p0
.end method
