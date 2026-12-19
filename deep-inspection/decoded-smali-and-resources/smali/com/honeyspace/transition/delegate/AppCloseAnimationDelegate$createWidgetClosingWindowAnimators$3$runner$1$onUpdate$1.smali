.class final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;->onUpdate(Landroid/graphics/RectF;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic $fallbackBackgroundAlpha:F

.field final synthetic $floatingWidgetAlpha:F

.field final synthetic $foregroundAlpha:F

.field final synthetic $fwv:Lcom/honeyspace/transition/floating/FloatingWidgetView;

.field final synthetic $progress:F

.field final synthetic $windowToHomeMatrix:Landroid/graphics/Matrix;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;


# direct methods
.method public constructor <init>(Landroid/graphics/Matrix;Lcom/honeyspace/transition/floating/FloatingWidgetView;FFFFLcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$windowToHomeMatrix:Landroid/graphics/Matrix;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$fwv:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    iput p3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$floatingWidgetAlpha:F

    iput p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$foregroundAlpha:F

    iput p5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$fallbackBackgroundAlpha:F

    iput p6, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$progress:F

    iput-object p7, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->invoke(Landroid/graphics/RectF;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/graphics/RectF;)V
    .locals 7

    const-string v0, "animatedRect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$windowToHomeMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v2, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 4
    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$fwv:Lcom/honeyspace/transition/floating/FloatingWidgetView;

    .line 5
    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$floatingWidgetAlpha:F

    .line 6
    iget v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$foregroundAlpha:F

    .line 7
    iget v5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$fallbackBackgroundAlpha:F

    const/4 v0, 0x1

    int-to-float v0, v0

    .line 8
    iget v6, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$progress:F

    sub-float v6, v0, v6

    .line 9
    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/transition/floating/FloatingWidgetView;->update(Landroid/graphics/RectF;FFFF)V

    .line 10
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1$onUpdate$1;->$progress:F

    invoke-static {v0, p1, p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;->access$onUpdate$s-2128235858(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createWidgetClosingWindowAnimators$3$runner$1;Landroid/graphics/RectF;F)V

    return-void
.end method
