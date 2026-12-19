.class public final enum Lcom/honeyspace/common/di/HoneySpaceType;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/common/di/HoneySpaceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/common/di/HoneySpaceType;

.field public static final enum DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

.field public static final enum EASY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

.field public static final enum HOME_ONLY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

.field public static final enum ONE_UI_HOME_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;


# instance fields
.field private final type:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/common/di/HoneySpaceType;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/common/di/HoneySpaceType;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->ONE_UI_HOME_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->HOME_ONLY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/common/di/HoneySpaceType;->EASY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/common/di/HoneySpaceType;

    const/4 v1, 0x0

    const-string v2, "OneUISpace"

    const-string v3, "ONE_UI_HOME_SPACE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/di/HoneySpaceType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/common/di/HoneySpaceType;->ONE_UI_HOME_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    new-instance v0, Lcom/honeyspace/common/di/HoneySpaceType;

    const/4 v1, 0x1

    const-string v2, "DexSpace"

    const-string v3, "DEX_SPACE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/di/HoneySpaceType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    new-instance v0, Lcom/honeyspace/common/di/HoneySpaceType;

    const/4 v1, 0x2

    const-string v2, "HomeOnlySpace"

    const-string v3, "HOME_ONLY_SPACE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/di/HoneySpaceType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/common/di/HoneySpaceType;->HOME_ONLY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    new-instance v0, Lcom/honeyspace/common/di/HoneySpaceType;

    const/4 v1, 0x3

    const-string v2, "EasySpace"

    const-string v3, "EASY_SPACE"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/di/HoneySpaceType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/honeyspace/common/di/HoneySpaceType;->EASY_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-static {}, Lcom/honeyspace/common/di/HoneySpaceType;->$values()[Lcom/honeyspace/common/di/HoneySpaceType;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/di/HoneySpaceType;->$VALUES:[Lcom/honeyspace/common/di/HoneySpaceType;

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

    iput-object p3, p0, Lcom/honeyspace/common/di/HoneySpaceType;->type:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/common/di/HoneySpaceType;
    .locals 1

    const-class v0, Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceType;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/common/di/HoneySpaceType;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/di/HoneySpaceType;->$VALUES:[Lcom/honeyspace/common/di/HoneySpaceType;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/common/di/HoneySpaceType;

    return-object v0
.end method


# virtual methods
.method public final getType()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/di/HoneySpaceType;->type:Ljava/lang/String;

    return-object p0
.end method
