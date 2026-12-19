.class public final synthetic Lcom/honeyspace/transition/anim/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/h;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/transition/anim/RectFSpringAnim;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/anim/RectFSpringAnim;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/transition/anim/c;->e:I

    iput-object p1, p0, Lcom/honeyspace/transition/anim/c;->h:Lcom/honeyspace/transition/anim/RectFSpringAnim;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 1

    iget v0, p0, Lcom/honeyspace/transition/anim/c;->e:I

    iget-object p0, p0, Lcom/honeyspace/transition/anim/c;->h:Lcom/honeyspace/transition/anim/RectFSpringAnim;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->b(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void

    :pswitch_1
    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->c(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void

    :goto_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/anim/RectFSpringAnim;->d(Lcom/honeyspace/transition/anim/RectFSpringAnim;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
