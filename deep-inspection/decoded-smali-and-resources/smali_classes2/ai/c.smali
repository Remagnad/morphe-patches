.class public final Lai/c;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/samsung/app/honeyspace/edge/CocktailBarService;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/CocktailBarService;Landroid/os/Handler;I)V
    .locals 0

    iput p3, p0, Lai/c;->a:I

    iput-object p1, p0, Lai/c;->b:Lcom/samsung/app/honeyspace/edge/CocktailBarService;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .locals 4

    iget v0, p0, Lai/c;->a:I

    iget-object v1, p0, Lai/c;->b:Lcom/samsung/app/honeyspace/edge/CocktailBarService;

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    invoke-virtual {v1}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lzn/a;->L(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {v1}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p0}, Lhk/j;->s(Landroid/content/Context;Z)V

    return-void

    :pswitch_1
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    invoke-virtual {v1}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lzn/a;->H(Landroid/content/Context;)Z

    move-result p0

    sput-boolean p0, Lhk/j;->f:Z

    return-void

    :pswitch_2
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    invoke-virtual {v1}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lzn/a;->u(Landroid/content/Context;)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    sput-boolean p0, Lhk/j;->g:Z

    iget-object p0, v1, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->m:Lf/l;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    if-eqz p0, :cond_2

    iget-object p0, v1, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->m:Lf/l;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_2
    iget-object p0, v1, Lcom/samsung/app/honeyspace/edge/CocktailBarService;->m:Lf/l;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v2, 0xc8

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    invoke-virtual {v1}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Luh/a;->W(Landroid/content/Context;)V

    :goto_1
    return-void

    :goto_2
    invoke-super {p0, p1}, Landroid/database/ContentObserver;->onChange(Z)V

    invoke-virtual {v1}, Lcom/samsung/android/app/SemUiSupportService;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lzn/a;->M(Landroid/content/Context;)Z

    move-result p0

    sput-boolean p0, Lhk/j;->j:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
