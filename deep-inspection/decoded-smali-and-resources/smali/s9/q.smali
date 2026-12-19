.class public final Ls9/q;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lkotlin/jvm/internal/z;

.field public final synthetic i:Landroid/content/Intent;

.field public final synthetic j:Ls9/i0;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/z;Landroid/content/Intent;Ls9/i0;I)V
    .locals 0

    iput p4, p0, Ls9/q;->e:I

    iput-object p1, p0, Ls9/q;->h:Lkotlin/jvm/internal/z;

    iput-object p2, p0, Ls9/q;->i:Landroid/content/Intent;

    iput-object p3, p0, Ls9/q;->j:Ls9/i0;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Ls9/q;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 15
    :pswitch_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/q;->invoke(Landroid/view/View;)V

    return-object v0

    .line 16
    :goto_0
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ls9/q;->invoke(Landroid/view/View;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Landroid/view/View;)V
    .locals 7

    iget v0, p0, Ls9/q;->e:I

    const-string v1, "searchInApp Exception"

    const-string v2, "v.context"

    const/high16 v3, 0x14000000

    iget-object v4, p0, Ls9/q;->j:Ls9/i0;

    iget-object v5, p0, Ls9/q;->i:Landroid/content/Intent;

    iget-object p0, p0, Ls9/q;->h:Lkotlin/jvm/internal/z;

    const-string v6, "v"

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 1
    :pswitch_0
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p0, Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    if-eqz v5, :cond_0

    .line 3
    invoke-virtual {v5, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 4
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iget-object p1, v4, Ls9/i0;->i:Ls9/e;

    .line 6
    invoke-static {p0, v5, p1}, Luh/a;->g0(Landroid/content/Context;Landroid/content/Intent;Ls9/e;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    .line 8
    :goto_1
    invoke-static {p1, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    iget-object p0, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p0, Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    if-eqz v5, :cond_1

    .line 10
    :try_start_1
    invoke-virtual {v5, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 11
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    iget-object p1, v4, Ls9/i0;->i:Ls9/e;

    .line 13
    invoke-static {p0, v5, p1}, Luh/a;->g0(Landroid/content/Context;Landroid/content/Intent;Ls9/e;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p0

    .line 14
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
