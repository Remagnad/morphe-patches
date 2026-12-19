.class public final synthetic Lcom/honeyspace/ui/common/drag/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:F

.field public final synthetic i:F

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;FFI)V
    .locals 0

    iput p4, p0, Lcom/honeyspace/ui/common/drag/a;->e:I

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/a;->j:Ljava/lang/Object;

    iput p2, p0, Lcom/honeyspace/ui/common/drag/a;->h:F

    iput p3, p0, Lcom/honeyspace/ui/common/drag/a;->i:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    iget v0, p0, Lcom/honeyspace/ui/common/drag/a;->e:I

    iget v1, p0, Lcom/honeyspace/ui/common/drag/a;->i:F

    iget v2, p0, Lcom/honeyspace/ui/common/drag/a;->h:F

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/a;->j:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    invoke-static {p0, v2, v1, p1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->a(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;FFLandroid/animation/ValueAnimator;)V

    return-void

    :goto_0
    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-static {p0, v2, v1, p1}, Lcom/honeyspace/ui/common/iconview/IconView;->g(Lcom/honeyspace/ui/common/iconview/IconView;FFLandroid/animation/ValueAnimator;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
