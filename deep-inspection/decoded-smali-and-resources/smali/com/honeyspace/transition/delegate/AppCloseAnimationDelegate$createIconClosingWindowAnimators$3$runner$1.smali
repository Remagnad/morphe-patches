.class public final Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;
.super Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;->createIconClosingWindowAnimators(Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZ)Lcom/honeyspace/transition/anim/RectFSpringAnim;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

.field final synthetic $fivAlpha:F

.field final synthetic $isCancelAnim:Z

.field final synthetic $windowToHomeMatrix:Landroid/graphics/Matrix;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FZLandroid/graphics/Matrix;Lcom/honeyspace/transition/floating/FloatingIconView;F)V
    .locals 13

    move-object v0, p0

    move/from16 v1, p8

    iput-boolean v1, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->$isCancelAnim:Z

    move-object/from16 v1, p9

    iput-object v1, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->$windowToHomeMatrix:Landroid/graphics/Matrix;

    move-object/from16 v1, p10

    iput-object v1, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->$fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

    move/from16 v1, p11

    iput v1, v0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->$fivAlpha:F

    const/4 v8, 0x0

    const/4 v9, 0x0

    const v10, 0x3f666666    # 0.9f

    const/16 v11, 0xc0

    const/4 v12, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v12}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;-><init>(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate;Landroid/view/View;[Landroid/view/RemoteAnimationTarget;[Landroid/view/RemoteAnimationTarget;Landroid/graphics/RectF;Landroid/graphics/RectF;FFZFILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public static final synthetic access$onUpdate$s-2128235858(Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;Landroid/graphics/RectF;F)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$SpringAnimRunner;->onUpdate(Landroid/graphics/RectF;F)V

    return-void
.end method


# virtual methods
.method public onUpdate(Landroid/graphics/RectF;F)V
    .locals 7

    new-instance v6, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;

    iget-object v1, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->$windowToHomeMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->$fiv:Lcom/honeyspace/transition/floating/FloatingIconView;

    iget v3, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->$fivAlpha:F

    move-object v0, v6

    move v4, p2

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1$onUpdate$updater$1;-><init>(Landroid/graphics/Matrix;Lcom/honeyspace/transition/floating/FloatingIconView;FFLcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;)V

    iget-boolean p0, p0, Lcom/honeyspace/transition/delegate/AppCloseAnimationDelegate$createIconClosingWindowAnimators$3$runner$1;->$isCancelAnim:Z

    if-eqz p0, :cond_0

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v6, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/transition/delegate/TopTasksDrawManager;->Companion:Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;

    const/4 p2, 0x2

    const/4 v0, 0x0

    invoke-static {p0, v6, v0, p2, v0}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->repeatOnUpdate$default(Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;Lum/c;Lum/c;ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/transition/delegate/TopTasksDrawManager$Companion;->animateToFinalPosition(Landroid/graphics/RectF;)V

    :goto_0
    return-void
.end method
