.class public final enum Lcom/honeyspace/common/ui/window/NavigationMode;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/common/ui/window/NavigationMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/common/ui/window/NavigationMode;

.field public static final enum BOTTOM_GESTURE:Lcom/honeyspace/common/ui/window/NavigationMode;

.field public static final enum BUTTON:Lcom/honeyspace/common/ui/window/NavigationMode;

.field public static final enum HARD_KEY:Lcom/honeyspace/common/ui/window/NavigationMode;

.field public static final enum SIDE_BOTTOM_GESTURE:Lcom/honeyspace/common/ui/window/NavigationMode;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/common/ui/window/NavigationMode;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/common/ui/window/NavigationMode;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/common/ui/window/NavigationMode;->BUTTON:Lcom/honeyspace/common/ui/window/NavigationMode;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/common/ui/window/NavigationMode;->SIDE_BOTTOM_GESTURE:Lcom/honeyspace/common/ui/window/NavigationMode;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/common/ui/window/NavigationMode;->BOTTOM_GESTURE:Lcom/honeyspace/common/ui/window/NavigationMode;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/common/ui/window/NavigationMode;->HARD_KEY:Lcom/honeyspace/common/ui/window/NavigationMode;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/common/ui/window/NavigationMode;

    const-string v1, "BUTTON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/NavigationMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/NavigationMode;->BUTTON:Lcom/honeyspace/common/ui/window/NavigationMode;

    new-instance v0, Lcom/honeyspace/common/ui/window/NavigationMode;

    const-string v1, "SIDE_BOTTOM_GESTURE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/NavigationMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/NavigationMode;->SIDE_BOTTOM_GESTURE:Lcom/honeyspace/common/ui/window/NavigationMode;

    new-instance v0, Lcom/honeyspace/common/ui/window/NavigationMode;

    const-string v1, "BOTTOM_GESTURE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/NavigationMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/NavigationMode;->BOTTOM_GESTURE:Lcom/honeyspace/common/ui/window/NavigationMode;

    new-instance v0, Lcom/honeyspace/common/ui/window/NavigationMode;

    const-string v1, "HARD_KEY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/NavigationMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/NavigationMode;->HARD_KEY:Lcom/honeyspace/common/ui/window/NavigationMode;

    invoke-static {}, Lcom/honeyspace/common/ui/window/NavigationMode;->$values()[Lcom/honeyspace/common/ui/window/NavigationMode;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/ui/window/NavigationMode;->$VALUES:[Lcom/honeyspace/common/ui/window/NavigationMode;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/common/ui/window/NavigationMode;
    .locals 1

    const-class v0, Lcom/honeyspace/common/ui/window/NavigationMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/NavigationMode;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/common/ui/window/NavigationMode;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/ui/window/NavigationMode;->$VALUES:[Lcom/honeyspace/common/ui/window/NavigationMode;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/common/ui/window/NavigationMode;

    return-object v0
.end method
