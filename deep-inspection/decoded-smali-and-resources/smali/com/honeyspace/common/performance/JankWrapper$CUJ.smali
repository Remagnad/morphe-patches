.class public final enum Lcom/honeyspace/common/performance/JankWrapper$CUJ;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/performance/JankWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CUJ"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/honeyspace/common/performance/JankWrapper$CUJ;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum ALL_APPS_SCROLL:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum APP_CLOSE_TO_HOME:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum APP_CLOSE_TO_PIP:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum APP_LAUNCH_FROM_ICON:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum APP_LAUNCH_FROM_RECENTS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum APP_LAUNCH_FROM_WIDGET:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum APP_SWIPE_TO_RECENTS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum CLOSE_ALL_APPS_SWIPE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum CLOSE_ALL_APPS_TO_HOME:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum INVALID_ID:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum OPEN_ALL_APPS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum QUICK_SWITCH:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum RECENTS_SCROLLING:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum SPLIT_SCREEN_ENTER:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum SPLIT_SCREEN_EXIT:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum TASKBAR_COLLAPSE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum TASKBAR_EXPAND:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

.field public static final enum UNLOCK_ENTRANCE_ANIMATION:Lcom/honeyspace/common/performance/JankWrapper$CUJ;


# instance fields
.field private final type:I


# direct methods
.method private static final synthetic $values()[Lcom/honeyspace/common/performance/JankWrapper$CUJ;
    .locals 3

    const/16 v0, 0x12

    new-array v0, v0, [Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/4 v1, 0x0

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->INVALID_ID:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_ICON:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_WIDGET:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_CLOSE_TO_HOME:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_CLOSE_TO_PIP:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->OPEN_ALL_APPS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->ALL_APPS_SCROLL:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->CLOSE_ALL_APPS_SWIPE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->CLOSE_ALL_APPS_TO_HOME:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->UNLOCK_ENTRANCE_ANIMATION:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->TASKBAR_EXPAND:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->TASKBAR_COLLAPSE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_RECENTS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->RECENTS_SCROLLING:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_SWIPE_TO_RECENTS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->QUICK_SWITCH:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->SPLIT_SCREEN_ENTER:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->SPLIT_SCREEN_EXIT:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const-string v3, "INVALID_ID"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->INVALID_ID:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v1, "APP_LAUNCH_FROM_ICON"

    const/4 v2, 0x1

    const/16 v3, 0x8

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_ICON:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/4 v1, 0x2

    const/16 v2, 0x1b

    const-string v4, "APP_LAUNCH_FROM_WIDGET"

    invoke-direct {v0, v4, v1, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_WIDGET:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v1, "APP_CLOSE_TO_HOME"

    const/4 v2, 0x3

    const/16 v4, 0x9

    invoke-direct {v0, v1, v2, v4}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_CLOSE_TO_HOME:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v1, "APP_CLOSE_TO_PIP"

    const/4 v2, 0x4

    const/16 v5, 0xa

    invoke-direct {v0, v1, v2, v5}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_CLOSE_TO_PIP:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/4 v1, 0x5

    const/16 v2, 0x19

    const-string v6, "OPEN_ALL_APPS"

    invoke-direct {v0, v6, v1, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->OPEN_ALL_APPS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/4 v1, 0x6

    const/16 v2, 0x1a

    const-string v6, "ALL_APPS_SCROLL"

    invoke-direct {v0, v6, v1, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->ALL_APPS_SCROLL:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/16 v1, 0x43

    const-string v2, "CLOSE_ALL_APPS_SWIPE"

    const/4 v6, 0x7

    invoke-direct {v0, v2, v6, v1}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->CLOSE_ALL_APPS_SWIPE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v1, "CLOSE_ALL_APPS_TO_HOME"

    const/16 v2, 0x44

    invoke-direct {v0, v1, v3, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->CLOSE_ALL_APPS_TO_HOME:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v1, "UNLOCK_ENTRANCE_ANIMATION"

    const/16 v2, 0x3f

    invoke-direct {v0, v1, v4, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->UNLOCK_ENTRANCE_ANIMATION:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v1, "TASKBAR_EXPAND"

    const/16 v2, 0x3c

    invoke-direct {v0, v1, v5, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->TASKBAR_EXPAND:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/16 v1, 0x3d

    const-string v2, "TASKBAR_COLLAPSE"

    const/16 v3, 0xb

    invoke-direct {v0, v2, v3, v1}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->TASKBAR_COLLAPSE:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v1, "APP_LAUNCH_FROM_RECENTS"

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2, v6}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_LAUNCH_FROM_RECENTS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/16 v1, 0xd

    const/16 v2, 0x41

    const-string v4, "RECENTS_SCROLLING"

    invoke-direct {v0, v4, v1, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->RECENTS_SCROLLING:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/16 v1, 0xe

    const/16 v2, 0x42

    const-string v4, "APP_SWIPE_TO_RECENTS"

    invoke-direct {v0, v4, v1, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->APP_SWIPE_TO_RECENTS:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const-string v1, "QUICK_SWITCH"

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2, v3}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->QUICK_SWITCH:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/16 v1, 0x10

    const/16 v2, 0x31

    const-string v3, "SPLIT_SCREEN_ENTER"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->SPLIT_SCREEN_ENTER:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    new-instance v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    const/16 v1, 0x11

    const/16 v2, 0x32

    const-string v3, "SPLIT_SCREEN_EXIT"

    invoke-direct {v0, v3, v1, v2}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->SPLIT_SCREEN_EXIT:Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-static {}, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->$values()[Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->$VALUES:[Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->type:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/honeyspace/common/performance/JankWrapper$CUJ;
    .locals 1

    const-class v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    return-object p0
.end method

.method public static values()[Lcom/honeyspace/common/performance/JankWrapper$CUJ;
    .locals 1

    sget-object v0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->$VALUES:[Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/honeyspace/common/performance/JankWrapper$CUJ;

    return-object v0
.end method


# virtual methods
.method public final getType()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/performance/JankWrapper$CUJ;->type:I

    return p0
.end method
