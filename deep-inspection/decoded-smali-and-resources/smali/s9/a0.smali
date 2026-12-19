.class public final Ls9/a0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Ls9/i0;

.field public final synthetic j:Lc9/i0;


# direct methods
.method public synthetic constructor <init>(ILs9/i0;Lc9/i0;I)V
    .locals 0

    iput p4, p0, Ls9/a0;->e:I

    iput p1, p0, Ls9/a0;->h:I

    iput-object p2, p0, Ls9/a0;->i:Ls9/i0;

    iput-object p3, p0, Ls9/a0;->j:Lc9/i0;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lu9/c;)V
    .locals 6

    iget v0, p0, Ls9/a0;->e:I

    iget-object v1, p0, Ls9/a0;->j:Lc9/i0;

    iget-object v2, p0, Ls9/a0;->i:Ls9/i0;

    const-string v3, "301"

    iget p0, p0, Ls9/a0;->h:I

    const-string v4, "<anonymous parameter 1>"

    const-string v5, "<anonymous parameter 0>"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Li9/c;->e:Li9/c;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string p2, "201"

    invoke-virtual {p1, p2, p0}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "HISTORY"

    invoke-virtual {p1, v3, p0}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, v2, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v1}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ls9/e;->g(Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Li9/c;->e:Li9/c;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string p2, "206"

    invoke-virtual {p1, p2, p0}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "INDEXD_KEYWORD"

    invoke-virtual {p1, v3, p0}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, v2, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v1}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ls9/e;->g(Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ls9/a0;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/a0;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :goto_0
    check-cast p1, Landroid/view/View;

    check-cast p2, Lu9/c;

    invoke-virtual {p0, p1, p2}, Ls9/a0;->a(Landroid/view/View;Lu9/c;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
