.class public final Lz6/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz6/e;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lz6/j;->a:I

    iput-object p2, p0, Lz6/j;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    return-void
.end method

.method public final b(Lz6/g;)V
    .locals 12

    iget v0, p0, Lz6/j;->a:I

    iget-object p0, p0, Lz6/j;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/viewpager/widget/ViewPager;

    iget p1, p1, Lz6/g;->e:I

    invoke-virtual {p0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void

    :goto_0
    new-instance v0, Lkotlin/jvm/internal/v;

    invoke-direct {v0}, Lkotlin/jvm/internal/v;-><init>()V

    new-instance v1, Lkotlin/jvm/internal/v;

    invoke-direct {v1}, Lkotlin/jvm/internal/v;-><init>()V

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    iget-object v3, p1, Lz6/g;->a:Ljava/lang/Object;

    goto :goto_1

    :cond_0
    move-object v3, v2

    :goto_1
    const-string v4, "Personal"

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "Monetize"

    const/4 v6, 0x1

    if-nez v4, :cond_2

    const-string v4, "Work"

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iput-boolean v6, v0, Lkotlin/jvm/internal/v;->e:Z

    goto :goto_2

    :cond_1
    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iput-boolean v6, v1, Lkotlin/jvm/internal/v;->e:Z

    move-object v3, p0

    check-cast v3, Lka/y1;

    invoke-virtual {v3}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v3

    iput-boolean v6, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U0:Z

    :cond_2
    :goto_2
    check-cast p0, Lka/y1;

    if-eqz p1, :cond_3

    iget-object v3, p1, Lz6/g;->a:Ljava/lang/Object;

    goto :goto_3

    :cond_3
    move-object v3, v2

    :goto_3
    iget-boolean v4, v0, Lkotlin/jvm/internal/v;->e:Z

    iget-boolean v7, v1, Lkotlin/jvm/internal/v;->e:Z

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "onTabSelected() tag: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", workTabMode: "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", monetizeTabMode: "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v3, Lp8/t;

    const/4 v4, 0x5

    invoke-direct {v3, p0, v0, v4, v1}, Lp8/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    const-wide/16 v7, 0x96

    invoke-virtual {p0, v7, v8, v3}, Lka/y1;->p(JLum/a;)V

    invoke-virtual {p0}, Lka/y1;->k()Z

    move-result v3

    const/4 v9, 0x0

    if-eqz v3, :cond_6

    iget-object v3, p0, Lka/y1;->p:Lja/d;

    invoke-virtual {v3}, Lja/d;->a()Z

    move-result v10

    if-eqz v10, :cond_6

    iget-boolean v10, v1, Lkotlin/jvm/internal/v;->e:Z

    invoke-static {p0, v10}, Lka/y1;->b(Lka/y1;Z)V

    iget-boolean v10, v1, Lkotlin/jvm/internal/v;->e:Z

    iget-object v11, p0, Lka/y1;->w:Lga/g;

    if-eqz v11, :cond_4

    iget-object v11, v11, Lga/g;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/AppsMonetizeContainer;

    invoke-virtual {v11, v10}, Lcom/honeyspace/ui/honeypots/applist/presentation/AppsMonetizeContainer;->setMonetizeSelected(Z)V

    :cond_4
    iget-boolean v10, v1, Lkotlin/jvm/internal/v;->e:Z

    if-eqz v10, :cond_5

    iget-object v3, v3, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz v3, :cond_6

    invoke-interface {v3}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->startMonetize()V

    goto :goto_4

    :cond_5
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v10

    iget-object v10, v10, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->V0:Ljava/lang/String;

    invoke-static {v10, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v5

    iput-boolean v9, v5, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U0:Z

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v5, v10}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->H0(Landroid/content/Context;)V

    iget-object v3, v3, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz v3, :cond_6

    invoke-interface {v3}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->stopMonetize()V

    :cond_6
    :goto_4
    iget-boolean v1, v1, Lkotlin/jvm/internal/v;->e:Z

    if-nez v1, :cond_b

    iget-boolean v1, v0, Lkotlin/jvm/internal/v;->e:Z

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v3

    iget-boolean v3, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T0:Z

    if-eq v1, v3, :cond_b

    new-instance v1, Lka/d1;

    invoke-direct {v1, p0, v4}, Lka/d1;-><init>(Lka/y1;I)V

    invoke-virtual {p0, v7, v8, v1}, Lka/y1;->p(JLum/a;)V

    iget-boolean v1, v0, Lkotlin/jvm/internal/v;->e:Z

    if-eqz v1, :cond_7

    invoke-virtual {p0}, Lka/y1;->o()V

    :cond_7
    iget-object v1, p0, Lka/y1;->v:Lga/c;

    if-eqz v1, :cond_a

    iget-boolean v0, v0, Lkotlin/jvm/internal/v;->e:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lka/y1;->l:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getSupportKnox()Z

    move-result v0

    if-eqz v0, :cond_8

    move v0, v6

    goto :goto_5

    :cond_8
    move v0, v9

    :goto_5
    if-ne v0, v6, :cond_9

    goto :goto_6

    :cond_9
    const/16 v9, 0x8

    :goto_6
    iget-object v0, v1, Lga/c;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v9}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7

    :cond_a
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_b
    :goto_7
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    if-eqz p1, :cond_c

    iget-object p1, p1, Lz6/g;->a:Ljava/lang/Object;

    goto :goto_8

    :cond_c
    move-object p1, v2

    :goto_8
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_d

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    :cond_d
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->V0:Ljava/lang/String;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c()V
    .locals 0

    return-void
.end method
