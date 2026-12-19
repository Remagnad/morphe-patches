.class public final Loc/j;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Loc/s;


# direct methods
.method public synthetic constructor <init>(Loc/s;I)V
    .locals 0

    iput p2, p0, Loc/j;->e:I

    iput-object p1, p0, Loc/j;->h:Loc/s;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Loc/j;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Loc/j;->invoke(Z)V

    return-object v0

    .line 2
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Loc/j;->invoke(Z)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Z)V
    .locals 8

    iget v0, p0, Loc/j;->e:I

    iget-object p0, p0, Loc/j;->h:Loc/s;

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    if-nez p1, :cond_0

    .line 3
    invoke-static {p0}, Loc/s;->a(Loc/s;)V

    goto :goto_0

    .line 4
    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Loc/i;

    invoke-direct {v5, p0, v1}, Loc/i;-><init>(Loc/s;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_0
    return-void

    :goto_1
    const-string v0, "overlayAppsBlur"

    if-nez p1, :cond_2

    .line 5
    iget-object p0, p0, Loc/s;->w:Loc/f;

    if-eqz p0, :cond_1

    .line 6
    invoke-interface {p0}, Loc/f;->b()V

    goto :goto_3

    :cond_1
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    .line 7
    :cond_2
    iget-object p1, p0, Loc/s;->w:Loc/f;

    if-eqz p1, :cond_5

    .line 8
    invoke-interface {p1}, Loc/f;->c()V

    .line 9
    iget-object p1, p0, Loc/s;->u:Llc/a;

    if-eqz p1, :cond_4

    .line 10
    iget-boolean p0, p0, Loc/s;->v:Z

    const/4 v0, 0x0

    iget-object v1, p1, Llc/a;->e:Landroid/view/View;

    if-eqz p0, :cond_3

    const/4 p0, 0x4

    invoke-virtual {v1, p0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 11
    :cond_3
    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 12
    :goto_2
    iget-object p0, p1, Llc/a;->i:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/View;->setAlpha(F)V

    :goto_3
    return-void

    :cond_4
    const-string p0, "overlayAppsBinding"

    .line 13
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    .line 14
    :cond_5
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
