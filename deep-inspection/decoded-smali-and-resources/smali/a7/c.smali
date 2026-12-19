.class public final La7/c;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:La7/d;


# direct methods
.method public synthetic constructor <init>(La7/d;I)V
    .locals 0

    iput p2, p0, La7/c;->e:I

    iput-object p1, p0, La7/c;->h:La7/d;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, La7/c;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    iget-object p0, p0, La7/c;->h:La7/d;

    iget-object p0, p0, La7/m;->b:La7/l;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, La7/l;->g(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    iget v0, p0, La7/c;->e:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    return-void

    :pswitch_0
    iget-object p0, p0, La7/c;->h:La7/d;

    iget-object p0, p0, La7/m;->b:La7/l;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, La7/l;->g(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
