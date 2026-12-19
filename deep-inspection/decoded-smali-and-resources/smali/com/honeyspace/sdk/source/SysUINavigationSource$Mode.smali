.class public final enum Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/SysUINavigationSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

.field public static final enum NO_BUTTON:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

.field public static final enum S_GESTURE:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

.field public static final enum THREE_BUTTON:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

.field public static final enum TWO_BUTTONS:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->THREE_BUTTON:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->TWO_BUTTONS:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->NO_BUTTON:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->S_GESTURE:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    const-string v1, "THREE_BUTTON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->THREE_BUTTON:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    new-instance v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    const-string v1, "TWO_BUTTONS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->TWO_BUTTONS:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    new-instance v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    const-string v1, "NO_BUTTON"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->NO_BUTTON:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    new-instance v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    const-string v1, "S_GESTURE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->S_GESTURE:Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    invoke-static {}, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->$values()[Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->$VALUES:[Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;->$VALUES:[Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/source/SysUINavigationSource$Mode;

    return-object v0
.end method
