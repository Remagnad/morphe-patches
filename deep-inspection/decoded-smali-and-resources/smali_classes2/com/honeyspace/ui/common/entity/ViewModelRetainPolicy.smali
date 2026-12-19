.class public final enum Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

.field public static final enum HONEY_POT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

.field public static final enum HONEY_POT_PARENT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

.field public static final enum HONEY_SCREEN:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

.field public static final enum HONEY_SPACE:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_POT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_POT_PARENT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_SCREEN:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_SPACE:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    const-string v1, "HONEY_POT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_POT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    new-instance v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    const-string v1, "HONEY_POT_PARENT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_POT_PARENT:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    new-instance v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    const-string v1, "HONEY_SCREEN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_SCREEN:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    new-instance v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    const-string v1, "HONEY_SPACE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_SPACE:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    invoke-static {}, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->$values()[Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->$VALUES:[Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->$VALUES:[Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    return-object v0
.end method
