.class public final enum Lcom/honeyspace/sdk/database/field/ItemType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/database/field/ItemType$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/database/field/ItemType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/database/field/ItemType;

.field public static final enum APP:Lcom/honeyspace/sdk/database/field/ItemType;

.field public static final Companion:Lcom/honeyspace/sdk/database/field/ItemType$Companion;

.field public static final enum DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

.field public static final enum FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

.field public static final enum PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

.field public static final enum SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

.field public static final enum STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

.field public static final enum UNDEFINED:Lcom/honeyspace/sdk/database/field/ItemType;

.field public static final enum WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/database/field/ItemType;
    .locals 3

    const/16 v0, 0x8

    new-array v0, v0, [Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->UNDEFINED:Lcom/honeyspace/sdk/database/field/ItemType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v1, 0x0

    const-string v2, ""

    const-string v3, "UNDEFINED"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/database/field/ItemType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->UNDEFINED:Lcom/honeyspace/sdk/database/field/ItemType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v1, 0x1

    const-string v2, "app"

    const-string v3, "APP"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/database/field/ItemType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v1, 0x2

    const-string v2, "shortcut"

    const-string v3, "SHORTCUT"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/database/field/ItemType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v1, 0x3

    const-string v2, "folder"

    const-string v3, "FOLDER"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/database/field/ItemType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v1, 0x4

    const-string v2, "widget"

    const-string v3, "WIDGET"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/database/field/ItemType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v1, 0x5

    const-string v2, "deepshortcut"

    const-string v3, "DEEP_SHORTCUT"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/database/field/ItemType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v1, 0x6

    const-string v2, "pairappsshortcut"

    const-string v3, "PAIR_APPS"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/database/field/ItemType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ItemType;

    const/4 v1, 0x7

    const-string v2, "stackedwidget"

    const-string v3, "STACKED_WIDGET"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/database/field/ItemType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->STACKED_WIDGET:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-static {}, Lcom/honeyspace/sdk/database/field/ItemType;->$values()[Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->$VALUES:[Lcom/honeyspace/sdk/database/field/ItemType;

    new-instance v0, Lcom/honeyspace/sdk/database/field/ItemType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/database/field/ItemType$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->Companion:Lcom/honeyspace/sdk/database/field/ItemType$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/honeyspace/sdk/database/field/ItemType;->value:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/field/ItemType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/database/field/ItemType;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/database/field/ItemType;->$VALUES:[Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/database/field/ItemType;

    return-object v0
.end method


# virtual methods
.method public final getValue()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/field/ItemType;->value:Ljava/lang/String;

    return-object p0
.end method
