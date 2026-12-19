.class public final synthetic La7/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, La7/b;->e:I

    iput-object p2, p0, La7/b;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 0

    iget p1, p0, La7/b;->e:I

    iget-object p0, p0, La7/b;->h:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, La7/i;

    iput-boolean p2, p0, La7/i;->i:Z

    invoke-virtual {p0}, La7/m;->q()V

    if-nez p2, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, La7/i;->t(Z)V

    iput-boolean p1, p0, La7/i;->j:Z

    :cond_0
    return-void

    :pswitch_1
    check-cast p0, La7/d;

    invoke-virtual {p0}, La7/d;->u()Z

    move-result p1

    invoke-virtual {p0, p1}, La7/d;->t(Z)V

    return-void

    :goto_0
    check-cast p0, Lxa/l;

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lxa/l;->t:Z

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
