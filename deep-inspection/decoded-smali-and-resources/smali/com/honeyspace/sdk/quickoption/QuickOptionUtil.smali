.class public interface abstract Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;,
        Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;
    }
.end annotation


# static fields
.field public static final APPS_DRAG_JOB_DURATION_MS:J = 0x3e8L

.field public static final Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

.field public static final DRAG_JOB_DURATION_MS:J = 0x5dcL

.field public static final GO_TO_HOME_DELAY_DURATION_MS:J = 0x64L

.field public static final GO_TO_HOME_DRAG_ANIM_DURATION_MS:J = 0x96L

.field public static final HIDE_STATE:I = -0x1

.field public static final PRE_DRAG:I = 0x0

.field public static final SHOW_STATE:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    sput-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    return-void
.end method


# virtual methods
.method public abstract close()V
.end method

.method public abstract closeDockedTaskBarQuickOption()V
.end method

.method public abstract getTouchPoint()Landroid/graphics/PointF;
.end method

.method public abstract handleKeyEvent(Landroid/view/KeyEvent;)Z
.end method

.method public abstract handleTouchEvent(Landroid/view/MotionEvent;Z)Z
.end method

.method public abstract isQuickOptionWindowOpen()Z
.end method

.method public abstract resetDrag()V
.end method

.method public abstract setDragListener(Lcom/honeyspace/sdk/quickoption/DragListener;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;I)V
.end method

.method public abstract showForIcon(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZ)V
.end method
