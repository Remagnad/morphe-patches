.class public final synthetic Lhj/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lhj/m0;

.field public final synthetic i:Lhj/j0;


# direct methods
.method public synthetic constructor <init>(Lhj/m0;Lhj/j0;I)V
    .locals 0

    iput p3, p0, Lhj/i0;->e:I

    iput-object p1, p0, Lhj/i0;->h:Lhj/m0;

    iput-object p2, p0, Lhj/i0;->i:Lhj/j0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 4

    iget p1, p0, Lhj/i0;->e:I

    const/4 v0, 0x1

    iget-object v1, p0, Lhj/i0;->i:Lhj/j0;

    const-string v2, "$holder"

    iget-object p0, p0, Lhj/i0;->h:Lhj/m0;

    const-string v3, "this$0"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhj/m0;->o:Lni/a;

    if-eqz p0, :cond_0

    check-cast p0, Lhj/h;

    iget-object p0, p0, Lhj/h;->c:Lkotlin/jvm/internal/k;

    if-eqz p0, :cond_0

    iget-object p1, v1, Lhj/j0;->i:Landroid/widget/FrameLayout;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    :cond_0
    return v0

    :goto_0
    invoke-static {p0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhj/m0;->o:Lni/a;

    if-eqz p0, :cond_1

    check-cast p0, Lhj/h;

    iget-object p0, p0, Lhj/h;->c:Lkotlin/jvm/internal/k;

    if-eqz p0, :cond_1

    iget-object p1, v1, Lhj/j0;->i:Landroid/widget/FrameLayout;

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    :cond_1
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
