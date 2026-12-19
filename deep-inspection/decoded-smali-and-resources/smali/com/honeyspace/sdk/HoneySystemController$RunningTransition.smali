.class public final enum Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HoneySystemController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RunningTransition"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

.field public static final enum APP_CLOSE_BY_GESTURE:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

.field public static final enum APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

.field public static final enum CONTENT:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

.field public static final enum GESTURE:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

.field public static final enum TASK_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->GESTURE:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->TASK_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_CLOSE_BY_GESTURE:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->CONTENT:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    const-string v1, "GESTURE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->GESTURE:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    new-instance v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    const-string v1, "APP_LAUNCH"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    new-instance v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    const-string v1, "TASK_LAUNCH"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->TASK_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    new-instance v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    const-string v1, "APP_CLOSE_BY_GESTURE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_CLOSE_BY_GESTURE:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    new-instance v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    const-string v1, "CONTENT"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->CONTENT:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-static {}, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->$values()[Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->$VALUES:[Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;
    .locals 1

    const-class v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->$VALUES:[Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    return-object v0
.end method
