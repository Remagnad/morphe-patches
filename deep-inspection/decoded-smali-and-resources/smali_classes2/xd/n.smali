.class public final synthetic Lxd/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lxd/r0;


# direct methods
.method public synthetic constructor <init>(Lxd/r0;I)V
    .locals 0

    iput p2, p0, Lxd/n;->e:I

    iput-object p1, p0, Lxd/n;->h:Lxd/r0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    const/4 p1, 0x1

    iget p3, p0, Lxd/n;->e:I

    iget-object p0, p0, Lxd/n;->h:Lxd/r0;

    const-string p5, "this$0"

    packed-switch p3, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-ne p2, p6, :cond_0

    if-eq p4, p8, :cond_1

    :cond_0
    invoke-virtual {p0, p1}, Lxd/r0;->i(Z)V

    :cond_1
    return-void

    :goto_0
    invoke-static {p0, p5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eq p2, p6, :cond_2

    if-ne p4, p8, :cond_3

    :cond_2
    iget-boolean p2, p0, Lxd/r0;->R:Z

    if-eqz p2, :cond_4

    :cond_3
    invoke-virtual {p0, p1}, Lxd/r0;->i(Z)V

    :cond_4
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
