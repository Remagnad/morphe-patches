.class public final synthetic Lra/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lra/g0;


# direct methods
.method public synthetic constructor <init>(Lra/g0;I)V
    .locals 0

    iput p2, p0, Lra/e;->e:I

    iput-object p1, p0, Lra/e;->h:Lra/g0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 4

    iget p1, p0, Lra/e;->e:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    const-string v2, "event"

    iget-object p0, p0, Lra/e;->h:Lra/g0;

    const-string v3, "this$0"

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    if-eq p2, p1, :cond_1

    const/16 p1, 0x3d

    if-eq p2, p1, :cond_1

    const/16 p1, 0x52

    if-eq p2, p1, :cond_1

    const/16 p1, 0x6f

    if-eq p2, p1, :cond_1

    const/16 p1, 0x18

    if-eq p2, p1, :cond_1

    const/16 p1, 0x19

    if-eq p2, p1, :cond_1

    packed-switch p2, :pswitch_data_1

    packed-switch p2, :pswitch_data_2

    invoke-virtual {p0}, Lra/g0;->q()V

    :pswitch_1
    move v0, v1

    :cond_1
    :goto_0
    :pswitch_2
    return v0

    :goto_1
    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v1, :cond_2

    goto :goto_3

    :cond_2
    const/16 p1, 0x16

    if-ne p2, p1, :cond_4

    iget-object p0, p0, Lra/g0;->G:Loa/a;

    if-eqz p0, :cond_3

    iget-object p0, p0, Loa/a;->j:Loa/q;

    if-eqz p0, :cond_3

    iget-object p0, p0, Loa/q;->h:Landroid/widget/ImageButton;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->hasFocus()Z

    move-result p0

    if-ne p0, v1, :cond_3

    move p0, v1

    goto :goto_2

    :cond_3
    move p0, v0

    :goto_2
    if-eqz p0, :cond_4

    move v0, v1

    :cond_4
    :goto_3
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x10c
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method
