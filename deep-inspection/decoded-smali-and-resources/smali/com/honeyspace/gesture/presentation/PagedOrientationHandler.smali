.class public interface abstract Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;,
        Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction;,
        Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$ChildBounds;
    }
.end annotation


# static fields
.field public static final CANVAS_TRANSLATE:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction<",
            "Landroid/graphics/Canvas;",
            ">;"
        }
    .end annotation
.end field

.field public static final MATRIX_POST_TRANSLATE:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction<",
            "Landroid/graphics/Matrix;",
            ">;"
        }
    .end annotation
.end field

.field public static final PORTRAIT:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;

.field public static final VIEW_SCROLL_BY:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public static final VIEW_SCROLL_TO:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/presentation/PortraitPagedViewHandler;

    invoke-direct {v0}, Lcom/honeyspace/gesture/presentation/PortraitPagedViewHandler;-><init>()V

    sput-object v0, Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;->PORTRAIT:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;

    new-instance v0, Lcom/android/systemui/plugins/omni/b;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/android/systemui/plugins/omni/b;-><init>(I)V

    sput-object v0, Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;->VIEW_SCROLL_BY:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;

    new-instance v0, Lcom/android/systemui/plugins/omni/b;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lcom/android/systemui/plugins/omni/b;-><init>(I)V

    sput-object v0, Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;->VIEW_SCROLL_TO:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;

    new-instance v0, Lcom/android/systemui/plugins/omni/b;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/android/systemui/plugins/omni/b;-><init>(I)V

    sput-object v0, Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;->CANVAS_TRANSLATE:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction;

    new-instance v0, Lcom/android/systemui/plugins/omni/b;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lcom/android/systemui/plugins/omni/b;-><init>(I)V

    sput-object v0, Lcom/honeyspace/gesture/presentation/PagedOrientationHandler;->MATRIX_POST_TRANSLATE:Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction;

    return-void
.end method


# virtual methods
.method public abstract getCenterForPage(Landroid/view/View;Landroid/graphics/Rect;)I
.end method

.method public abstract getChildBounds(Landroid/view/View;IIZ)Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$ChildBounds;
.end method

.method public abstract getChildStart(Landroid/view/View;)I
.end method

.method public abstract getClearAllSidePadding(Landroid/view/View;Z)I
.end method

.method public abstract getDegreesRotated()F
.end method

.method public abstract getEnd(Landroid/graphics/RectF;)F
.end method

.method public abstract getMeasuredSize(Landroid/view/View;)I
.end method

.method public abstract getPrimaryDirection(Landroid/view/MotionEvent;I)F
.end method

.method public abstract getPrimaryScale(Landroid/view/View;)F
.end method

.method public abstract getPrimaryScroll(Landroid/view/View;)I
.end method

.method public abstract getPrimarySize(Landroid/graphics/RectF;)F
.end method

.method public abstract getPrimarySize(Landroid/view/View;)I
.end method

.method public abstract getPrimaryValue(FF)F
.end method

.method public abstract getPrimaryValue(II)I
.end method

.method public abstract getPrimaryValue(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;)TT;"
        }
    .end annotation
.end method

.method public abstract getPrimaryVelocity(Landroid/view/VelocityTracker;I)F
.end method

.method public abstract getPrimaryViewTranslate()Landroid/util/FloatProperty;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/FloatProperty<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getRecentsRtlSetting(Landroid/content/res/Resources;)Z
.end method

.method public abstract getRotation()I
.end method

.method public abstract getScrollOffsetEnd(Landroid/view/View;Landroid/graphics/Rect;)I
.end method

.method public abstract getScrollOffsetStart(Landroid/view/View;Landroid/graphics/Rect;)I
.end method

.method public abstract getSecondaryDimension(Landroid/view/View;)I
.end method

.method public abstract getSecondaryTranslationDirectionFactor()I
.end method

.method public abstract getSecondaryValue(FF)F
.end method

.method public abstract getSecondaryValue(II)I
.end method

.method public abstract getSecondaryValue(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;)TT;"
        }
    .end annotation
.end method

.method public abstract getSecondaryViewTranslate()Landroid/util/FloatProperty;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/FloatProperty<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getStart(Landroid/graphics/RectF;)F
.end method

.method public abstract isLayoutNaturalToLauncher()Z
.end method

.method public abstract set(Ljava/lang/Object;Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;II)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction<",
            "TT;>;II)V"
        }
    .end annotation
.end method

.method public abstract setMaxScroll(Landroid/view/accessibility/AccessibilityEvent;I)V
.end method

.method public abstract setPrimary(Ljava/lang/Object;Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction;F)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction<",
            "TT;>;F)V"
        }
    .end annotation
.end method

.method public abstract setPrimary(Ljava/lang/Object;Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Int2DAction<",
            "TT;>;I)V"
        }
    .end annotation
.end method

.method public abstract setPrimaryScale(Landroid/view/View;F)V
.end method

.method public abstract setSecondary(Ljava/lang/Object;Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction;F)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Lcom/honeyspace/gesture/presentation/PagedOrientationHandler$Float2DAction<",
            "TT;>;F)V"
        }
    .end annotation
.end method

.method public abstract setSecondaryScale(Landroid/view/View;F)V
.end method
