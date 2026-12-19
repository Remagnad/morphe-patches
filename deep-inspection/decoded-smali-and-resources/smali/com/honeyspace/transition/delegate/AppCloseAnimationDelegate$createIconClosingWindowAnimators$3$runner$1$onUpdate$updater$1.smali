.class final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->onUpdate(Landroid/graphics/RectF;F)V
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
.field final synthetic $fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

.field final synthetic $fivAlpha:F

.field final synthetic $progress:F

.field final synthetic $windowToHomeMatrix:Landroid/graphics/Matrix;

.field final synthetic this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;


# direct methods
.method public constructor <init>(Landroid/graphics/Matrix;Lcom/honeyspace/transition/floating/FloatingIconView;FFLcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->$windowToHomeMatrix:Landroid/graphics/Matrix;

    iput-object p2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->$fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

    iput p3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->$fivAlpha:F

    iput p4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->$progress:F

    iput-object p5, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->invoke(Landroid/graphics/RectF;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/graphics/RectF;)V
    .locals 8

    const-string v0, "animatedRect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->$windowToHomeMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v3, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 4
    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->$fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

    .line 5
    iget v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->$fivAlpha:F

    .line 6
    iget v4, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->$progress:F

    const v5, 0x3f666666    # 0.9f

    .line 7
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;

    invoke-virtual {v0, v4}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->getCornerRadius(F)F

    move-result v6

    const/4 v7, 0x0

    .line 8
    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/transition/floating/FloatingIconView;->update(FLandroid/graphics/RectF;FFFZ)V

    .line 9
    iget-object v0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->this$0:Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;

    iget p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;->$progress:F

    invoke-static {v0, p1, p0}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->access$onUpdate$s-2128235858(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;Landroid/graphics/RectF;F)V

    return-void
.end method
