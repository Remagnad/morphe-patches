.class public final Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

.field public static final APPS_DRAG_JOB_DURATION_MS:J = 0x3e8L

.field public static final DRAG_JOB_DURATION_MS:J = 0x5dcL

.field public static final GO_TO_HOME_DELAY_DURATION_MS:J = 0x64L

.field public static final GO_TO_HOME_DRAG_ANIM_DURATION_MS:J = 0x96L

.field public static final HIDE_STATE:I = -0x1

.field public static final PRE_DRAG:I = 0x0

.field public static final SHOW_STATE:I = 0x1

.field private static isDragging:Z

.field private static state:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    const/4 v0, -0x1

    sput v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->state:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getState()I
    .locals 0

    sget p0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->state:I

    return p0
.end method

.method public final isDragging()Z
    .locals 0

    sget-boolean p0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging:Z

    return p0
.end method

.method public final isShowQuickOption()Z
    .locals 1

    sget p0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->state:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public final setDragging(Z)V
    .locals 0

    sput-boolean p1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isDragging:Z

    return-void
.end method

.method public final setState(I)V
    .locals 0

    sput p1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->state:I

    return-void
.end method
