.class public final enum Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/ui/window/AlignedPanelWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Align"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

.field public static final enum ABOVE_TASKBAR:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

.field public static final enum CENTER_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

.field public static final enum DEFAULT_ON_POSITION:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

.field public static final enum POINTER:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

.field public static final enum POINTER_APP_ICON:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

.field public static final enum USER_DEFINE:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

.field public static final enum USER_DEFINE_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;
    .locals 3

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->POINTER:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->POINTER_APP_ICON:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->CENTER_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->ABOVE_TASKBAR:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->DEFAULT_ON_POSITION:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->USER_DEFINE:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->USER_DEFINE_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    const-string v1, "POINTER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->POINTER:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    const-string v1, "POINTER_APP_ICON"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->POINTER_APP_ICON:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    const-string v1, "CENTER_TOP"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->CENTER_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    const-string v1, "ABOVE_TASKBAR"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->ABOVE_TASKBAR:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    const-string v1, "DEFAULT_ON_POSITION"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->DEFAULT_ON_POSITION:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    const-string v1, "USER_DEFINE"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->USER_DEFINE:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    new-instance v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    const-string v1, "USER_DEFINE_BOTTOM"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->USER_DEFINE_BOTTOM:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    invoke-static {}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->$values()[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->$VALUES:[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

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

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;
    .locals 1

    const-class v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->$VALUES:[Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    return-object v0
.end method
