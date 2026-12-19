.class public final Laa/f;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Laa/g;

.field public final synthetic i:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Laa/g;Landroid/content/Context;I)V
    .locals 0

    iput p3, p0, Laa/f;->e:I

    iput-object p1, p0, Laa/f;->h:Laa/g;

    iput-object p2, p0, Laa/f;->i:Landroid/content/Context;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/activity/result/a;)V
    .locals 8

    iget v0, p0, Laa/f;->e:I

    const-string v1, "102"

    const-string v2, "SUCCESS"

    const-string v3, "FAIL"

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, -0x1

    iget-object v7, p0, Laa/f;->h:Laa/g;

    iget-object p0, p0, Laa/f;->i:Landroid/content/Context;

    packed-switch v0, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    invoke-static {v7, p0}, Laa/g;->a(Laa/g;Landroid/content/Context;)V

    if-eqz p1, :cond_0

    iget p0, p1, Landroidx/activity/result/a;->e:I

    if-ne p0, v6, :cond_0

    move p0, v5

    goto :goto_0

    :cond_0
    move p0, v4

    :goto_0
    if-eqz p0, :cond_2

    iget-object p0, p1, Landroidx/activity/result/a;->h:Landroid/content/Intent;

    if-eqz p0, :cond_2

    const-string v0, "android.speech.extra.RESULTS"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    const-string v0, "invoke$lambda$1$lambda$0"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    move v0, v5

    goto :goto_1

    :cond_1
    move v0, v4

    :goto_1
    if-eqz v0, :cond_2

    iget-object v0, v7, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->i:Lo9/m;

    invoke-virtual {v0, p0}, Lo9/m;->a(Ljava/lang/String;)V

    :cond_2
    sget-object p0, Li9/c;->e:Li9/c;

    if-eqz p1, :cond_3

    iget p1, p1, Landroidx/activity/result/a;->e:I

    if-ne p1, v6, :cond_3

    move v4, v5

    :cond_3
    if-eqz v4, :cond_4

    goto :goto_2

    :cond_4
    move-object v2, v3

    :goto_2
    invoke-virtual {p0, v1, v2}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :goto_3
    invoke-static {v7, p0}, Laa/g;->a(Laa/g;Landroid/content/Context;)V

    if-eqz p1, :cond_5

    iget p0, p1, Landroidx/activity/result/a;->e:I

    if-ne p0, v6, :cond_5

    move p0, v5

    goto :goto_4

    :cond_5
    move p0, v4

    :goto_4
    if-eqz p0, :cond_7

    iget-object p0, p1, Landroidx/activity/result/a;->h:Landroid/content/Intent;

    if-eqz p0, :cond_7

    const-string v0, "samsung.honeyboard.extra.RESULTS"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6

    move v0, v5

    goto :goto_5

    :cond_6
    move v0, v4

    :goto_5
    if-eqz v0, :cond_7

    iget-object v0, v7, Laa/g;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->i:Lo9/m;

    invoke-virtual {v0, p0}, Lo9/m;->a(Ljava/lang/String;)V

    :cond_7
    sget-object p0, Li9/c;->e:Li9/c;

    if-eqz p1, :cond_8

    iget p1, p1, Landroidx/activity/result/a;->e:I

    if-ne p1, v6, :cond_8

    move v4, v5

    :cond_8
    if-eqz v4, :cond_9

    goto :goto_6

    :cond_9
    move-object v2, v3

    :goto_6
    invoke-virtual {p0, v1, v2}, Li9/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Laa/f;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroidx/activity/result/a;

    invoke-virtual {p0, p1}, Laa/f;->a(Landroidx/activity/result/a;)V

    return-object v0

    :goto_0
    check-cast p1, Landroidx/activity/result/a;

    invoke-virtual {p0, p1}, Laa/f;->a(Landroidx/activity/result/a;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
