.class public final enum Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

.field public static final enum BUTTON:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

.field public static final enum SWIPE_DOWN:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

.field public static final enum SWIPE_UP:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;


# instance fields
.field private final method:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->SWIPE_UP:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->SWIPE_DOWN:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->BUTTON:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    const/4 v1, 0x0

    const-string v2, ""

    const-string v3, "SWIPE_UP"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->SWIPE_UP:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    const/4 v1, 0x1

    const-string v2, "1"

    const-string v3, "SWIPE_DOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->SWIPE_DOWN:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    const/4 v1, 0x2

    const-string v2, "2"

    const-string v3, "BUTTON"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->BUTTON:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    invoke-static {}, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->$values()[Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->$VALUES:[Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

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

    iput-object p3, p0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->method:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->$VALUES:[Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    return-object v0
.end method


# virtual methods
.method public final getMethod()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;->method:Ljava/lang/String;

    return-object p0
.end method
