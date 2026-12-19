.class public final enum Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "TaskbarStyle"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

.field public static final enum DEFAULT_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

.field public static final enum DOCKED_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

.field public static final enum FLOATING_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

.field public static final enum NONE:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->DEFAULT_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->FLOATING_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->DOCKED_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->NONE:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    const-string v1, "DEFAULT_TASKBAR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->DEFAULT_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    const-string v1, "FLOATING_TASKBAR"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->FLOATING_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    const-string v1, "DOCKED_TASKBAR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->DOCKED_TASKBAR:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    const-string v1, "NONE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->NONE:Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    invoke-static {}, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->$values()[Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->$VALUES:[Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;
    .locals 1

    const-class v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;->$VALUES:[Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/ui/common/taskbar/TaskbarControllerImpl$TaskbarStyle;

    return-object v0
.end method
