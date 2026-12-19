.class public final Ls9/r;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ls9/i0;

.field public final synthetic i:Lc9/w0;


# direct methods
.method public synthetic constructor <init>(Ls9/i0;Lc9/w0;I)V
    .locals 0

    iput p3, p0, Ls9/r;->e:I

    iput-object p1, p0, Ls9/r;->h:Ls9/i0;

    iput-object p2, p0, Ls9/r;->i:Lc9/w0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Landroid/view/View;)Ljava/lang/Boolean;
    .locals 3

    iget v0, p0, Ls9/r;->e:I

    iget-object v1, p0, Ls9/r;->h:Ls9/i0;

    iget-object p0, p0, Ls9/r;->i:Lc9/w0;

    const-string v2, "v"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lc9/w0;->a:Ljava/lang/String;

    .line 3
    invoke-static {v1, p1, p0}, Ls9/i0;->c(Ls9/i0;Landroid/view/View;Ljava/lang/String;)V

    .line 4
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 5
    :pswitch_1
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    iget-object p0, p0, Lc9/w0;->a:Ljava/lang/String;

    .line 7
    invoke-static {v1, p1, p0}, Ls9/i0;->c(Ls9/i0;Landroid/view/View;Ljava/lang/String;)V

    .line 8
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 9
    :pswitch_2
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    iget-object p0, p0, Lc9/w0;->a:Ljava/lang/String;

    .line 11
    invoke-static {v1, p1, p0}, Ls9/i0;->c(Ls9/i0;Landroid/view/View;Ljava/lang/String;)V

    .line 12
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 13
    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    iget-object p0, p0, Lc9/w0;->a:Ljava/lang/String;

    .line 15
    invoke-static {v1, p1, p0}, Ls9/i0;->c(Ls9/i0;Landroid/view/View;Ljava/lang/String;)V

    .line 16
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Ls9/r;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 17
    :pswitch_0
    check-cast p1, Landroid/view/View;

    const-string v0, "it"

    .line 18
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    sget-object p1, Li9/c;->e:Li9/c;

    const-string v0, "301"

    const-string v1, "SEE_MORE_RESULTS"

    invoke-virtual {p1, v0, v1}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    iget-object p1, p0, Ls9/r;->h:Ls9/i0;

    iget-object p1, p1, Ls9/i0;->i:Ls9/e;

    .line 21
    iget-object p0, p0, Ls9/r;->i:Lc9/w0;

    iget-object p0, p0, Lc9/w0;->e:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 22
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lc9/i0;

    .line 23
    iget-object p0, p0, Lc9/i0;->b:Ljava/lang/String;

    .line 24
    invoke-virtual {p1, p0}, Ls9/e;->g(Ljava/lang/String;)V

    .line 25
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    .line 26
    :pswitch_1
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/r;->invoke(Landroid/view/View;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 27
    :pswitch_2
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/r;->invoke(Landroid/view/View;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 28
    :pswitch_3
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/r;->invoke(Landroid/view/View;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 29
    :goto_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/r;->invoke(Landroid/view/View;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
