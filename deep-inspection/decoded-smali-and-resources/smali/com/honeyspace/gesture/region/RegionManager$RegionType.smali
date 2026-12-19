.class public final enum Lcom/honeyspace/gesture/region/RegionManager$RegionType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/gesture/region/RegionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RegionType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/gesture/region/RegionManager$RegionType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/gesture/region/RegionManager$RegionType;

.field public static final enum ASSISTANT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

.field public static final enum BACK:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

.field public static final enum GESTURE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

.field public static final enum HOME:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

.field public static final enum NONE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

.field public static final enum RECENT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

.field public static final enum SEARCLE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

.field public static final enum SPAY:Lcom/honeyspace/gesture/region/RegionManager$RegionType;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    .locals 3

    const/16 v0, 0x8

    new-array v0, v0, [Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->NONE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->GESTURE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->ASSISTANT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->RECENT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->HOME:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->BACK:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SPAY:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SEARCLE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/region/RegionManager$RegionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->NONE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    new-instance v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    const-string v1, "GESTURE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/region/RegionManager$RegionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->GESTURE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    new-instance v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    const-string v1, "ASSISTANT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/region/RegionManager$RegionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->ASSISTANT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    new-instance v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    const-string v1, "RECENT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/region/RegionManager$RegionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->RECENT:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    new-instance v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    const-string v1, "HOME"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/region/RegionManager$RegionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->HOME:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    new-instance v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    const-string v1, "BACK"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/region/RegionManager$RegionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->BACK:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    new-instance v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    const-string v1, "SPAY"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/region/RegionManager$RegionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SPAY:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    new-instance v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    const-string v1, "SEARCLE"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/gesture/region/RegionManager$RegionType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->SEARCLE:Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    invoke-static {}, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->$values()[Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->$VALUES:[Lcom/honeyspace/gesture/region/RegionManager$RegionType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    .locals 1

    const-class v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/gesture/region/RegionManager$RegionType;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/region/RegionManager$RegionType;->$VALUES:[Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/gesture/region/RegionManager$RegionType;

    return-object v0
.end method
