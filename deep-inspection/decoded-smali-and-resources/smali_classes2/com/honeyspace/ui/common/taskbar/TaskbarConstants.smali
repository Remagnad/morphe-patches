.class public final Lcom/honeyspace/ui/common/taskbar/TaskbarConstants;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final BUTTON_ORDER_DEFAULT:I = 0x0

.field public static final CLOSE_EDGE_PANEL:Ljava/lang/String; = "closeCocktailPanel"

.field public static final DEFAULT_NAVI:I = 0x0

.field public static final EDGE_PROVIDER_URI:Ljava/lang/String; = "content://com.samsung.app.honeyspace.edge.settings.cocktailbaruicontrollerprovider"

.field public static final FLOATING_TASKBAR_ANIMATION_SCALE_RATIO:F = 1.3f

.field public static final GESTURE_ENABLE:I = 0x1

.field public static final HIDE_HISTORY:I = 0x0

.field public static final HIDE_KEYBOARD_BUTTON_ON:I = 0x1

.field public static final HIDE_ON_HOLD_DISABLED:I = 0x0

.field public static final INSTANCE:Lcom/honeyspace/ui/common/taskbar/TaskbarConstants;

.field public static final NAVIGATION_LOCATION_LEFT:I = 0x0

.field public static final PLAYER_IS_LOCKED:Ljava/lang/String; = "isLocked"

.field public static final PLAYER_LOCK_ENABLE_CHANGED:Ljava/lang/String; = "com.samsung.android.video.PLAYER_LOCK"

.field public static final SEARCLE_DISABLED:I = 0x0

.field public static final SHOW_HISTORY:I = 0x1

.field public static final STASH_ENABLE:I = 0x1

.field public static final TASK_BAR_AVAILABLE:I = 0x1

.field public static final TASK_BAR_DISABLED:I = 0x0

.field public static final TASK_BAR_ENABLED:I = 0x1

.field public static final TYPE_FIXED:I = 0x1

.field public static final TYPE_FLOATING:I = 0x0

.field public static final TYPE_HINT:I = 0x1

.field public static final TYPE_S_GESTURE:I = 0x0

.field public static final VOICE_BUTTON_ON:I = 0x1

.field public static final WIDE_NAVI:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarConstants;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarConstants;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarConstants;->INSTANCE:Lcom/honeyspace/ui/common/taskbar/TaskbarConstants;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
