.class public final Landroidx/compose/ui/platform/e;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/compose/ui/platform/e;->e:I

    iput-object p2, p0, Landroidx/compose/ui/platform/e;->h:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, Landroidx/compose/ui/platform/e;->e:I

    const-string v1, "it"

    iget-object v2, p0, Landroidx/compose/ui/platform/e;->h:Ljava/lang/Object;

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_9

    .line 22
    :pswitch_0
    check-cast p1, Ljava/lang/Integer;

    .line 23
    check-cast v2, Lhc/k3;

    .line 24
    iget-object p0, v2, Lhc/k3;->y:Landroid/widget/ImageView;

    const-string v0, "moreTaskButtonView"

    if-eqz p0, :cond_1

    .line 25
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string v1, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/LinearLayout$LayoutParams;

    const-string v1, "gravity"

    .line 26
    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 27
    iget-object p1, v2, Lhc/k3;->y:Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    .line 28
    invoke-virtual {p1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3

    :cond_0
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    .line 29
    :cond_1
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    .line 30
    :pswitch_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 31
    :pswitch_2
    check-cast p1, Ljava/lang/Boolean;

    .line 32
    check-cast v2, Lka/y1;

    const-string p0, "observer called"

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 33
    iget-object p0, v2, Lka/y1;->p:Lja/d;

    .line 34
    iget-object p0, p0, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz p0, :cond_5

    const-string p0, "value"

    .line 35
    invoke-static {p1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_5

    .line 36
    invoke-static {v2}, Lka/y1;->a(Lka/y1;)V

    .line 37
    iget-object p0, v2, Lka/y1;->w:Lga/g;

    iget-object p1, v2, Lka/y1;->p:Lja/d;

    if-eqz p0, :cond_2

    .line 38
    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    const-string v0, "view.root"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iget-object v0, p1, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz v0, :cond_2

    .line 40
    invoke-interface {v0, p0}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->onInitialize(Landroid/view/View;)V

    .line 41
    :cond_2
    invoke-virtual {v2}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    .line 42
    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U0:Z

    if-eqz p0, :cond_5

    .line 43
    iget-object p0, v2, Lka/y1;->w:Lga/g;

    if-eqz p0, :cond_3

    .line 44
    iget-object v4, p0, Lga/g;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/AppsMonetizeContainer;

    :cond_3
    if-nez v4, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    .line 45
    :goto_0
    invoke-virtual {v2}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    .line 46
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->H0(Landroid/content/Context;)V

    .line 47
    iget-object p0, p1, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz p0, :cond_5

    .line 48
    invoke-interface {p0}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->startMonetize()V

    :cond_5
    return-object v3

    .line 49
    :pswitch_3
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 50
    :pswitch_4
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 51
    :pswitch_5
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 52
    :pswitch_6
    check-cast p1, Lmm/f;

    .line 53
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    check-cast v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object p0, p1, Lmm/f;->e:Ljava/lang/Object;

    invoke-static {v2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 55
    :pswitch_7
    check-cast p1, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    .line 56
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result p0

    check-cast v2, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getId()I

    move-result p1

    if-ne p0, p1, :cond_6

    goto :goto_1

    :cond_6
    move v5, v6

    :goto_1
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 57
    :pswitch_8
    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    .line 58
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p0

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p1

    if-ne p0, p1, :cond_7

    goto :goto_2

    :cond_7
    move v5, v6

    :goto_2
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 59
    :pswitch_9
    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemData;

    .line 60
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result p0

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemData;->getId()I

    move-result p1

    if-ne p0, p1, :cond_8

    goto :goto_3

    :cond_8
    move v5, v6

    :goto_3
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_a
    check-cast p1, Landroid/appwidget/AppWidgetProviderInfo;

    .line 63
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    iget-object p0, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    check-cast v2, Landroid/appwidget/AppWidgetProviderInfo;

    iget-object v0, v2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p0, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {v2}, Landroid/appwidget/AppWidgetProviderInfo;->getProfile()Landroid/os/UserHandle;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_4

    :cond_9
    move v5, v6

    :goto_4
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 65
    :pswitch_b
    check-cast p1, Landroid/content/pm/LauncherActivityInfo;

    .line 66
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p1}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    check-cast v2, Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v2}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 68
    invoke-virtual {p1}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {v2}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    goto :goto_5

    :cond_a
    move v5, v6

    :goto_5
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 69
    :pswitch_c
    check-cast p1, Ljava/io/File;

    .line 70
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    check-cast v2, Lu4/q0;

    .line 71
    iget-object p1, v2, Lu4/q0;->u:Ljava/lang/String;

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".vcf"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 73
    :pswitch_d
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/Throwable;)V

    return-object v3

    .line 74
    :pswitch_e
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/Throwable;)V

    return-object v3

    .line 75
    :pswitch_f
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 76
    :pswitch_10
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 77
    :pswitch_11
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 78
    :pswitch_12
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/String;)V

    return-object v3

    .line 79
    :pswitch_13
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 80
    :pswitch_14
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 81
    :pswitch_15
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-nez p0, :cond_b

    goto :goto_6

    .line 82
    :cond_b
    check-cast v2, Landroid/content/res/Resources;

    invoke-virtual {v2, p0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v6

    :goto_6
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 83
    :pswitch_16
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_e

    .line 84
    check-cast v2, Lb2/d;

    .line 85
    iget-object p0, v2, Lb2/d;->b:Ljava/util/HashSet;

    if-eqz p0, :cond_d

    .line 86
    invoke-virtual {p0}, Ljava/util/HashSet;->size()I

    move-result p0

    iget p1, v2, Lb2/d;->a:I

    if-lt p0, p1, :cond_c

    goto :goto_7

    :cond_c
    move v5, v6

    :goto_7
    if-eqz v5, :cond_e

    .line 87
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_8

    :cond_d
    const-string p0, "selectedSet"

    .line 88
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    .line 89
    :cond_e
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :goto_8
    return-object p0

    .line 90
    :pswitch_17
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 91
    :pswitch_18
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/String;)V

    return-object v3

    .line 92
    :pswitch_19
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Z)V

    return-object v3

    .line 93
    :pswitch_1a
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/Throwable;)V

    return-object v3

    .line 94
    :goto_9
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Landroidx/compose/ui/platform/e;->invoke(Ljava/lang/Throwable;)V

    return-object v3

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 2

    iget v0, p0, Landroidx/compose/ui/platform/e;->e:I

    iget-object p0, p0, Landroidx/compose/ui/platform/e;->h:Ljava/lang/Object;

    const-string v1, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    check-cast p0, Lv1/j;

    .line 3
    iget-object v0, p0, Lv1/j;->l:Landroid/widget/TextView;

    .line 4
    iget-object p0, p0, Lv1/j;->m:Lmm/j;

    .line 5
    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 6
    invoke-static {v0, p1, p0}, Lk9/c;->N0(Landroid/widget/TextView;Ljava/lang/String;I)V

    return-void

    .line 7
    :goto_0
    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    check-cast p0, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;

    invoke-static {p0}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->access$getTitleView$p(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {p0}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->access$getHighlightColor(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;)I

    move-result p0

    invoke-static {v0, p1, p0}, Lk9/c;->N0(Landroid/widget/TextView;Ljava/lang/String;I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Throwable;)V
    .locals 3

    iget v0, p0, Landroidx/compose/ui/platform/e;->e:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_0

    goto :goto_1

    .line 9
    :sswitch_0
    iget-object p0, p0, Landroidx/compose/ui/platform/e;->h:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/CompletableJob;

    invoke-static {p0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-void

    .line 10
    :sswitch_1
    iget-object p0, p0, Landroidx/compose/ui/platform/e;->h:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/Job;

    invoke-static {p0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-void

    :sswitch_2
    if-nez p1, :cond_0

    goto :goto_0

    .line 11
    :cond_0
    iget-object v0, p0, Landroidx/compose/ui/platform/e;->h:Ljava/lang/Object;

    check-cast v0, Lg1/k0;

    .line 12
    iget-object v0, v0, Lg1/k0;->h:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 13
    new-instance v1, Lg1/i;

    invoke-direct {v1, p1}, Lg1/i;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 14
    :goto_0
    sget-object p1, Lg1/k0;->l:Ljava/lang/Object;

    .line 15
    iget-object p0, p0, Landroidx/compose/ui/platform/e;->h:Ljava/lang/Object;

    check-cast p0, Lg1/k0;

    monitor-enter p1

    .line 16
    :try_start_0
    sget-object v0, Lg1/k0;->k:Ljava/util/LinkedHashSet;

    .line 17
    invoke-virtual {p0}, Lg1/k0;->c()Ljava/io/File;

    move-result-object p0

    .line 18
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p1

    throw p0

    .line 20
    :goto_1
    iget-object p0, p0, Landroidx/compose/ui/platform/e;->h:Ljava/lang/Object;

    check-cast p0, Lic/q;

    .line 21
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_2
        0xe -> :sswitch_1
        0xf -> :sswitch_0
    .end sparse-switch
.end method

.method public final invoke(Z)V
    .locals 6

    iget v0, p0, Landroidx/compose/ui/platform/e;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object p0, p0, Landroidx/compose/ui/platform/e;->h:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 95
    :sswitch_0
    check-cast p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->v()Lf9/k2;

    move-result-object v0

    invoke-virtual {v0, p1}, Lf9/k2;->b(Z)V

    .line 96
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/preference/TwoStatePreference;->X(Z)V

    .line 97
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->u()Lf9/p1;

    move-result-object p0

    const-string v0, "BRANCH"

    invoke-virtual {p0, v0, p1}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    return-void

    .line 98
    :sswitch_1
    check-cast p0, Lr9/n;

    .line 99
    iget-object v0, p0, Lr9/n;->m:Lf9/p1;

    const-string v1, "WEB_SEARCH"

    .line 100
    invoke-virtual {v0, v1, p1}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    const-wide/16 v0, 0x96

    .line 101
    iget-object p0, p0, Lr9/n;->i:Ly9/b;

    invoke-virtual {p0, v0, v1}, Ly9/b;->c(J)V

    return-void

    .line 102
    :sswitch_2
    check-cast p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;

    .line 103
    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/DexSearchTipCardDialogLaunchActivity;->tipCardDataManager:Lf9/k2;

    if-eqz p0, :cond_0

    .line 104
    invoke-virtual {p0, p1}, Lf9/k2;->b(Z)V

    return-void

    :cond_0
    const-string p0, "tipCardDataManager"

    .line 105
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 106
    :sswitch_3
    check-cast p0, Lm2/e;

    .line 107
    iget-object p0, p0, Lm2/e;->a:Landroidx/picker/widget/f0;

    if-eqz p0, :cond_1

    .line 108
    iget-object p0, p0, Landroidx/picker/widget/f0;->e:Landroid/view/ViewGroup;

    check-cast p0, Landroidx/picker/widget/u;

    iget-object p0, p0, Landroidx/picker/widget/u;->n:Landroidx/picker/widget/b;

    if-eqz p0, :cond_1

    .line 109
    invoke-interface {p0, p1}, Landroidx/picker/widget/b;->b(Z)V

    :cond_1
    return-void

    .line 110
    :sswitch_4
    check-cast p0, Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;

    invoke-static {p0}, Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;->access$getSwitch$p(Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;)Landroidx/appcompat/widget/SwitchCompat;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    return-void

    .line 111
    :sswitch_5
    check-cast p0, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;

    invoke-static {p0, v1}, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;->access$setFromUser$p(Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;Z)V

    .line 112
    invoke-static {p0}, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;->access$getSwitch$p(Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;)Landroidx/appcompat/widget/SwitchCompat;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    return-void

    .line 113
    :sswitch_6
    check-cast p0, Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;

    invoke-static {p0}, Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;->access$getRadioButton$p(Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;)Landroid/widget/RadioButton;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void

    .line 114
    :sswitch_7
    check-cast p0, Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;

    invoke-static {p0}, Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;->access$getCheckBox$p(Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;)Landroid/widget/CheckBox;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void

    .line 115
    :sswitch_8
    check-cast p0, Lv1/m;

    xor-int/2addr p1, v2

    invoke-virtual {p0, p1}, Lv1/m;->t(Z)V

    return-void

    .line 116
    :sswitch_9
    check-cast p0, Lv1/e;

    .line 117
    iget-object p0, p0, Lv1/e;->o:Landroid/widget/CheckBox;

    .line 118
    invoke-virtual {p0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    return-void

    .line 119
    :goto_0
    check-cast p0, Lla/h;

    .line 120
    iget-object p0, p0, Lla/h;->e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    .line 121
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "cancelDrag "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_3

    .line 123
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l0:Ljava/util/ArrayList;

    .line 124
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/BaseItem;

    .line 125
    new-instance v4, Lma/k;

    invoke-direct {v4, v3, v1}, Lma/k;-><init>(Lcom/honeyspace/sdk/source/entity/BaseItem;I)V

    new-instance v3, Lcom/honeyspace/ui/common/widget/d;

    const/4 v5, 0x4

    invoke-direct {v3, v5, v4}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v4, v3}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_1

    .line 126
    :cond_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 127
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->q0:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p1}, Landroidx/databinding/ObservableArrayList;->clear()V

    .line 128
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->t0:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 129
    invoke-virtual {p0, v1, v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l0(ZZ)V

    .line 130
    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0()V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_9
        0x5 -> :sswitch_8
        0x8 -> :sswitch_7
        0x9 -> :sswitch_6
        0xb -> :sswitch_5
        0xc -> :sswitch_4
        0xd -> :sswitch_3
        0x17 -> :sswitch_2
        0x18 -> :sswitch_1
        0x19 -> :sswitch_0
    .end sparse-switch
.end method
