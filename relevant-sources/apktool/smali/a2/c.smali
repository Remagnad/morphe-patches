.class public final La2/c;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, La2/c;->e:I

    iput-object p2, p0, La2/c;->i:Ljava/lang/Object;

    iput-object p3, p0, La2/c;->h:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Lha/e;)V
    .locals 8

    iget v0, p0, La2/c;->e:I

    iget-object v1, p0, La2/c;->h:Ljava/lang/Object;

    iget-object p0, p0, La2/c;->i:Ljava/lang/Object;

    const-string v2, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    move-object v4, v1

    check-cast v4, Lcom/honeyspace/sdk/database/field/HiddenType;

    check-cast p0, Lfa/q;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "type"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lfa/q;->o:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    invoke-virtual {p1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;->handleHidden$default(Lcom/honeyspace/ui/common/model/HiddenEventOperator;ILcom/honeyspace/sdk/database/field/HiddenType;ZILjava/lang/Object;)V

    return-void

    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    const-string v2, "removed from quick option"

    check-cast v0, Lfa/q;

    invoke-virtual {v0, p1, v2}, Lfa/q;->e(Lha/e;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->o:Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0, v1}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->writeRemoveFolderIdToPostPositionPref(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Ljava/lang/Boolean;)V
    .locals 12

    iget v0, p0, La2/c;->e:I

    iget-object v1, p0, La2/c;->h:Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object p0, p0, La2/c;->i:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    check-cast p0, Lsc/j;

    iget-object v0, p0, Lsc/j;->h:Lsc/c;

    iget-object v0, v0, Lsc/c;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "context"

    if-eqz v0, :cond_1

    move-object v0, v1

    check-cast v0, Lvc/i;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    aput-object v0, v6, v2

    invoke-static {v5, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ltf/d;

    invoke-direct {v0, v5}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v5, Ltf/a;

    invoke-direct {v5}, Ltf/a;-><init>()V

    const-string v7, "Show handoff app"

    iput-object v7, v5, Ltf/a;->a:Ljava/lang/String;

    iput-object v6, v5, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v0, v5}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    :cond_1
    check-cast v1, Lvc/i;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v5, "show"

    invoke-static {p1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget v5, v1, Lvc/i;->r:I

    iget-object p0, p0, Lsc/j;->h:Lsc/c;

    iget-object p0, p0, Lsc/c;->i:Landroid/widget/LinearLayout;

    const-string v6, "handOffContainer.container"

    invoke-static {p0, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Landroid/animation/AnimatorSet;

    invoke-direct {v4}, Landroid/animation/AnimatorSet;-><init>()V

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    if-eqz p1, :cond_2

    move v8, v7

    goto :goto_1

    :cond_2
    move v8, v6

    :goto_1
    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move v6, v7

    :goto_2
    sget-object v9, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v10, 0x2

    new-array v11, v10, [F

    aput v8, v11, v2

    aput v6, v11, v3

    invoke-static {p0, v9, v11}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const-string v6, "TRANSLATION_Y"

    if-eqz p1, :cond_4

    sget-object v8, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    invoke-static {v8, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    if-eq v5, v3, :cond_5

    if-eq v5, v10, :cond_5

    sget-object v8, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    invoke-static {v8, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    sget-object v8, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    const-string v6, "TRANSLATION_X"

    invoke-static {v8, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_3
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v6, 0x7f07022c

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    if-eqz p1, :cond_6

    new-instance v5, Lmm/f;

    neg-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {v5, v0, v6}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    :cond_6
    if-ne v5, v10, :cond_7

    new-instance v5, Lmm/f;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {v5, v6, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    :cond_7
    new-instance v5, Lmm/f;

    neg-float v0, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-direct {v5, v6, v0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_4
    new-array v0, v10, [F

    iget-object v6, v5, Lmm/f;->e:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    aput v6, v0, v2

    iget-object v5, v5, Lmm/f;->h:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    aput v5, v0, v3

    invoke-static {p0, v8, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    new-instance v0, Lr3/h;

    invoke-direct {v0, p0, p1}, Lr3/h;-><init>(Landroid/widget/LinearLayout;Z)V

    invoke-virtual {v4, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const-wide/16 p0, 0xfa

    invoke-virtual {v4, p0, p1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->start()V

    iput v2, v1, Lvc/i;->r:I

    :cond_8
    return-void

    :goto_5
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    check-cast p0, Lfd/v0;

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x()V

    check-cast v1, Lfd/b;

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    invoke-virtual {v1, p1, v0}, Lfd/b;->f(Ljava/util/ArrayList;Lcd/g;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p1

    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    if-eqz p1, :cond_9

    iget p1, p1, Lcd/g;->f:I

    goto :goto_6

    :cond_9
    move p1, v2

    :goto_6
    invoke-virtual {p0, p1, v2}, Lfd/v0;->h(II)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p1

    iget p1, p1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    if-eqz v0, :cond_a

    iget v2, v0, Lcd/g;->f:I

    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "update done. Id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " currentPage is "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lfd/v0;->d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    move-result-object p1

    iget p1, p1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;->h:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    if-ne p1, v0, :cond_b

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p1

    iget p1, p1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " reopenStackedWidgetEdit"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Lfd/v0;->f(Z)V

    :cond_b
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x17
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, La2/c;->e:I

    const-string v2, "it"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget-object v6, p0, La2/c;->h:Ljava/lang/Object;

    iget-object v7, p0, La2/c;->i:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_8

    .line 71
    :pswitch_1
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, La2/c;->invoke(Landroid/view/View;)V

    return-object v0

    .line 72
    :pswitch_2
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, La2/c;->invoke(Landroid/view/View;)V

    return-object v0

    .line 73
    :pswitch_3
    check-cast p1, Landroid/app/usage/UsageStats;

    const-string p0, "stat"

    .line 74
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    check-cast v7, Ljava/util/function/ToIntFunction;

    invoke-interface {v7, p1}, Ljava/util/function/ToIntFunction;->applyAsInt(Ljava/lang/Object;)I

    move-result p0

    if-lt p0, v5, :cond_0

    .line 76
    check-cast v6, Lmd/c0;

    .line 77
    iget-object p0, v6, Lmd/c0;->j:Ljava/util/HashSet;

    .line 78
    invoke-virtual {p1}, Landroid/app/usage/UsageStats;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    move v3, v5

    :cond_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 79
    :pswitch_4
    check-cast p1, Lod/a;

    if-nez p1, :cond_1

    .line 80
    check-cast v7, Lkd/d;

    const-string p0, "item removed due to item null"

    invoke-static {v7, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 81
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto/16 :goto_0

    .line 82
    :cond_1
    iget-object p0, p1, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    .line 83
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 84
    check-cast v7, Lkd/d;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "item removed by filter - "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 85
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    .line 86
    :cond_2
    check-cast v7, Lkd/d;

    .line 87
    iget-object p1, v7, Lkd/d;->k:Lld/b;

    .line 88
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    new-instance v0, Ljava/util/HashSet;

    .line 90
    iget-object p1, p1, Lld/b;->n:Ll9/d;

    iget-object p1, p1, Ll9/d;->i:Ljava/lang/Object;

    .line 91
    check-cast p1, Ljava/util/HashSet;

    .line 92
    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Lnm/m;->Z0(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object p1

    .line 93
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 94
    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "item removed by SSecure MaskedApp - "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 95
    invoke-static {v7, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 96
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    .line 97
    :cond_3
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    return-object p0

    .line 98
    :pswitch_5
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, La2/c;->b(Ljava/lang/Boolean;)V

    return-object v0

    .line 99
    :pswitch_6
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, La2/c;->b(Ljava/lang/Boolean;)V

    return-object v0

    .line 100
    :pswitch_7
    check-cast p1, Lpb/g;

    .line 101
    check-cast v7, Lnb/l;

    .line 102
    invoke-virtual {v7}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object p0

    .line 103
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    .line 104
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "history item update "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 105
    invoke-virtual {v7}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object p0

    .line 106
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->G:Lkotlinx/coroutines/flow/StateFlow;

    .line 107
    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_4

    goto/16 :goto_2

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, v5, :cond_5

    goto/16 :goto_2

    .line 108
    :cond_5
    check-cast v6, Lkb/a;

    iget-object p0, v6, Lkb/a;->e:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getItemAnimator()Landroidx/recyclerview/widget/t1;

    move-result-object p0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Landroidx/recyclerview/widget/t1;->j()Z

    move-result p0

    if-ne p0, v5, :cond_6

    move v3, v5

    :cond_6
    iget-object p0, v6, Lkb/a;->e:Lcom/honeyspace/ui/honeypots/history/presentation/HistoryRecyclerView;

    if-eqz v3, :cond_7

    const-string v1, "Cancel item animation."

    .line 109
    invoke-static {v7, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 110
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getItemAnimator()Landroidx/recyclerview/widget/t1;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Landroidx/recyclerview/widget/t1;->g()V

    .line 111
    :cond_7
    new-instance v1, Ljava/util/ArrayList;

    .line 112
    invoke-virtual {v7}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v2

    .line 113
    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    .line 114
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Lnm/m;->G0(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v1

    .line 115
    invoke-virtual {v7}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object v2

    .line 116
    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->b()I

    move-result v2

    .line 117
    iget-object p1, p1, Lpb/g;->a:Ljava/lang/Object;

    const-string v3, "RecentCountDecreased"

    .line 118
    invoke-static {p1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "Max count is decreased. set ItemAnimator to Null"

    .line 119
    invoke-static {v7, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 120
    invoke-virtual {p0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/t1;)V

    .line 121
    :cond_8
    iget-object p0, v7, Lnb/l;->k:Lnb/f;

    if-eqz p0, :cond_a

    .line 122
    iput v2, p0, Lnb/f;->p:I

    .line 123
    invoke-virtual {v7}, Lnb/l;->a()Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;

    move-result-object p1

    .line 124
    iget-object p1, p1, Lcom/honeyspace/ui/honeypots/history/viewmodel/HistoryViewModel;->v:Ljava/util/ArrayList;

    .line 125
    invoke-static {p1}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/w0;->b(Ljava/util/List;)V

    .line 126
    iget-object p0, v7, Lnb/l;->e:Lcom/honeyspace/sdk/HoneySharedData;

    const-string p1, "HistoryCount"

    .line 127
    invoke-static {p0, p1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-nez p0, :cond_9

    goto :goto_1

    :cond_9
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 128
    :goto_1
    invoke-virtual {v7}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    new-instance v11, Lnb/i;

    invoke-direct {v11, v6, v7, v4}, Lnb/i;-><init>(Lkb/a;Lnb/l;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_2
    return-object v0

    :cond_a
    const-string p0, "historyAdapter"

    .line 129
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    .line 130
    :pswitch_8
    check-cast p1, Lcb/n;

    const-string p0, "item"

    .line 131
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    check-cast v7, Lhb/i0;

    invoke-virtual {v7}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Package shortcut updated: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v7, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 133
    invoke-virtual {v7}, Lhb/i0;->R()Ldb/a;

    move-result-object p0

    .line 134
    iget v1, v7, Lhb/i0;->i:I

    .line 135
    invoke-interface {p0, p1, v1}, Ldb/a;->b(Lcb/n;I)V

    .line 136
    check-cast v6, Lkotlin/jvm/internal/v;

    iput-boolean v5, v6, Lkotlin/jvm/internal/v;->e:Z

    return-object v0

    .line 137
    :pswitch_9
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, La2/c;->invoke(Z)V

    return-object v0

    .line 138
    :pswitch_a
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, La2/c;->invoke(Z)V

    return-object v0

    .line 139
    :pswitch_b
    check-cast p1, Ljava/lang/String;

    .line 140
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    check-cast v7, Lab/i;

    .line 142
    iget-object p0, v7, Lab/i;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    .line 143
    check-cast v6, Lcom/honeyspace/sdk/database/entity/ItemData;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalid deep shortcut in folder("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v6, p1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->deleteItem(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/lang/String;)V

    return-object v0

    .line 144
    :pswitch_c
    check-cast p1, Lha/e;

    invoke-virtual {p0, p1}, La2/c;->a(Lha/e;)V

    return-object v0

    .line 145
    :pswitch_d
    check-cast p1, Lha/e;

    invoke-virtual {p0, p1}, La2/c;->a(Lha/e;)V

    return-object v0

    .line 146
    :pswitch_e
    check-cast p1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    .line 147
    check-cast v7, Lga/c;

    iget-object p0, v7, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->setMultiSelectMode(Z)V

    .line 148
    check-cast v6, Lka/y1;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setMultiSelectMode() visibility: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 149
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result p0

    iget-object p1, v7, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    if-eqz p0, :cond_b

    .line 150
    invoke-virtual {p1, v3}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->updateCellLayoutAlphaInSelectMode(Z)V

    goto :goto_3

    .line 151
    :cond_b
    invoke-virtual {p1, v5}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->updateCellLayoutAlphaInSelectMode(Z)V

    :goto_3
    return-object v0

    .line 152
    :pswitch_f
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, La2/c;->invoke(Z)V

    return-object v0

    .line 153
    :pswitch_10
    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemData;

    .line 154
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemDataWithMultiDisplayPosition;->getMultiDisplayPosition()Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-result-object p0

    if-eqz p0, :cond_c

    check-cast v7, Ljava/util/List;

    check-cast v6, Ljava/util/List;

    .line 156
    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;->getContainerId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v7, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getContainerId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v6, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_d

    :cond_c
    move v3, v5

    .line 157
    :cond_d
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 158
    :pswitch_11
    check-cast p1, Ljava/io/File;

    .line 159
    check-cast v7, Landroid/os/Bundle;

    check-cast v6, Lu4/q0;

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Lu4/x;->n(Ljava/io/File;)[B

    move-result-object p0

    const-string p1, "vcf_byte_array"

    invoke-virtual {v7, p1, p0}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    return-object v0

    .line 160
    :pswitch_12
    check-cast p1, Ljava/lang/Throwable;

    .line 161
    check-cast v7, Landroid/os/CancellationSignal;

    const-string p0, "cancellationSignal"

    .line 162
    invoke-static {v7, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    invoke-virtual {v7}, Landroid/os/CancellationSignal;->cancel()V

    .line 164
    check-cast v6, Lkotlinx/coroutines/Job;

    invoke-static {v6, v4, v5, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-object v0

    .line 165
    :pswitch_13
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, La2/c;->invoke(Z)V

    return-object v0

    .line 166
    :pswitch_14
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, La2/c;->invoke(Z)V

    return-object v0

    .line 167
    :pswitch_15
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, La2/c;->invoke(Z)V

    return-object v0

    .line 168
    :pswitch_16
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 169
    check-cast v7, Landroidx/picker/loader/select/SelectableItem;

    check-cast v6, Lkotlin/jvm/internal/z;

    iget-object p0, v6, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static {v7, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    .line 170
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_4

    .line 171
    :cond_e
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :goto_4
    return-object p0

    .line 172
    :pswitch_17
    check-cast p1, Lum/c;

    const-string p0, "createAppInfoViewDatas"

    .line 173
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 174
    new-instance p0, Lb2/e;

    .line 175
    check-cast v7, Lum/c;

    .line 176
    check-cast v6, Lum/e;

    .line 177
    invoke-direct {p0, p1, v7, v6}, Lb2/e;-><init>(Lum/c;Lum/c;Lum/e;)V

    return-object p0

    .line 178
    :pswitch_18
    check-cast p1, Ln2/d;

    const-string p0, "appInfoData"

    .line 179
    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 180
    check-cast v7, Lb2/b;

    .line 181
    iget-object p0, v7, Lb2/b;->a:Ljava/util/LinkedHashMap;

    .line 182
    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lp2/c;

    if-eqz p0, :cond_15

    .line 183
    iget-object v0, p0, Lp2/c;->a:Ln2/d;

    if-ne v0, p1, :cond_f

    :goto_5
    move-object v4, p0

    goto :goto_6

    .line 184
    :cond_f
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_6

    .line 185
    :cond_10
    invoke-interface {p1}, Ln2/d;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lp2/c;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_11
    invoke-interface {p1, v0}, Ln2/d;->setIcon(Landroid/graphics/drawable/Drawable;)V

    .line 186
    invoke-interface {p1}, Ln2/d;->getLabel()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_12

    invoke-virtual {p0}, Lp2/c;->getLabel()Ljava/lang/String;

    move-result-object v0

    :cond_12
    invoke-interface {p1, v0}, Ln2/d;->setLabel(Ljava/lang/String;)V

    .line 187
    iget-object v0, p0, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    instance-of v1, v0, Landroidx/picker/loader/select/AppDataSelectableItem;

    if-eqz v1, :cond_13

    move-object v4, v0

    check-cast v4, Landroidx/picker/loader/select/AppDataSelectableItem;

    :cond_13
    if-eqz v4, :cond_14

    invoke-virtual {v4, p1}, Landroidx/picker/loader/select/AppDataSelectableItem;->updateBase(Ln2/d;)V

    .line 188
    :cond_14
    iget-object v0, p0, Lp2/c;->f:Landroidx/picker/features/observable/UpdateObservableProperty;

    invoke-virtual {v0, p1}, Landroidx/picker/features/observable/UpdateObservableProperty;->update(Ljava/lang/Object;)V

    .line 189
    iget-object v2, p0, Lp2/c;->b:Ll2/b;

    iget-object v0, v2, Ll2/b;->e:Landroidx/picker/features/observable/e;

    .line 190
    iput-object p1, v0, Landroidx/picker/features/observable/e;->a:Ljava/lang/Object;

    .line 191
    iget-object v3, p0, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    .line 192
    iget v4, p0, Lp2/c;->d:I

    .line 193
    iget-object v5, p0, Lp2/c;->e:Lum/c;

    .line 194
    new-instance p0, Lp2/c;

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lp2/c;-><init>(Ln2/d;Ll2/b;Landroidx/picker/loader/select/SelectableItem;ILum/c;)V

    goto :goto_5

    :goto_6
    if-eqz v4, :cond_15

    goto :goto_7

    .line 195
    :cond_15
    check-cast v6, Lum/c;

    invoke-interface {v6, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v4, p0

    check-cast v4, Lp2/c;

    .line 196
    :goto_7
    iget-object p0, v7, Lb2/b;->a:Ljava/util/LinkedHashMap;

    .line 197
    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object p1

    invoke-interface {p0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v4

    .line 198
    :pswitch_19
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, La2/c;->invoke(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 199
    :pswitch_1a
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, La2/c;->invoke(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 200
    :pswitch_1b
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, La2/c;->invoke(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 201
    :pswitch_1c
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, La2/c;->invoke(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 202
    :goto_8
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, La2/c;->invoke(Landroid/view/View;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_0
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
    .end packed-switch
.end method

.method public final invoke(Ljava/util/List;)Ljava/util/List;
    .locals 3

    iget v0, p0, La2/c;->e:I

    iget-object v1, p0, La2/c;->h:Ljava/lang/Object;

    iget-object p0, p0, La2/c;->i:Ljava/lang/Object;

    const-string v2, "input"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    check-cast p0, Landroidx/picker/controller/strategy/LimitedSelectStrategy;

    invoke-static {p0}, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->access$getConvertAppInfoDataTask$p(Landroidx/picker/controller/strategy/LimitedSelectStrategy;)Lb2/b;

    move-result-object p0

    invoke-virtual {p0, p1}, Lb2/b;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    .line 3
    check-cast v1, Ljava/util/Comparator;

    .line 4
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 5
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    if-eqz v1, :cond_0

    .line 6
    invoke-static {p1, v1}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_0
    return-object p1

    .line 7
    :pswitch_1
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    check-cast p0, Landroidx/picker/controller/strategy/AppItemStrategy;

    invoke-static {p0}, Landroidx/picker/controller/strategy/AppItemStrategy;->access$getConvertAppInfoDataTask$p(Landroidx/picker/controller/strategy/AppItemStrategy;)Lb2/b;

    move-result-object p0

    invoke-virtual {p0, p1}, Lb2/b;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    .line 9
    check-cast v1, Ljava/util/Comparator;

    .line 10
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 11
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    if-eqz v1, :cond_1

    .line 12
    invoke-static {p1, v1}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_1
    return-object p1

    .line 13
    :pswitch_2
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    check-cast p0, Landroidx/picker/controller/strategy/AllSelectStrategy;

    invoke-static {p0}, Landroidx/picker/controller/strategy/AllSelectStrategy;->access$getConvertAppInfoDataTask$p(Landroidx/picker/controller/strategy/AllSelectStrategy;)Lb2/b;

    move-result-object p0

    invoke-virtual {p0, p1}, Lb2/b;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    .line 15
    check-cast v1, Ljava/util/Comparator;

    .line 16
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 17
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    if-eqz v1, :cond_2

    .line 18
    invoke-static {p1, v1}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_2
    return-object p1

    .line 19
    :goto_0
    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    check-cast p0, Landroidx/picker/controller/strategy/SingleSelectStrategy;

    invoke-static {p0}, Landroidx/picker/controller/strategy/SingleSelectStrategy;->access$getConvertAppInfoDataTask$p(Landroidx/picker/controller/strategy/SingleSelectStrategy;)Lb2/b;

    move-result-object p0

    invoke-virtual {p0, p1}, Lb2/b;->a(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    .line 21
    check-cast v1, Ljava/util/Comparator;

    .line 22
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 23
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    if-eqz v1, :cond_3

    .line 24
    invoke-static {p1, v1}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_3
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Landroid/view/View;)V
    .locals 10

    iget v0, p0, La2/c;->e:I

    iget-object v1, p0, La2/c;->h:Ljava/lang/Object;

    const/4 v2, 0x1

    iget-object p0, p0, La2/c;->i:Ljava/lang/Object;

    const-string v3, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    .line 25
    :pswitch_0
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    move-object v5, p0

    check-cast v5, Lee/b;

    .line 27
    iget-object p0, v5, Lee/b;->a:Ljava/util/List;

    .line 28
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ne p0, v2, :cond_0

    .line 29
    check-cast v1, Lse/n;

    .line 30
    iget-object v4, v1, Lse/n;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    .line 31
    iget-object v6, v1, Lse/n;->o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    .line 32
    iget-object p0, v5, Lee/b;->a:Ljava/util/List;

    .line 33
    invoke-static {p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 34
    iget-boolean p1, v5, Lee/b;->d:Z

    .line 35
    invoke-virtual {v1}, Lse/r;->v()Z

    move-result v0

    invoke-static {p0, p1, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isFreeFormStyle(Ljava/util/List;ZZ)Z

    move-result v7

    .line 36
    new-instance v8, Lse/f;

    .line 37
    iget-object p0, v1, Lse/n;->v:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/4 p1, 0x2

    .line 38
    invoke-direct {v8, p1, p0}, Lse/f;-><init>(ILcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    const/4 v9, 0x0

    .line 39
    invoke-virtual/range {v4 .. v9}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->b(Lee/b;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ZLse/f;Z)V

    goto :goto_0

    .line 40
    :cond_0
    check-cast v1, Lse/n;

    .line 41
    iget-object p0, v1, Lse/n;->v:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 42
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :goto_0
    return-void

    .line 43
    :pswitch_1
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    check-cast p0, Lee/b;

    .line 45
    iget-object p1, p0, Lee/b;->a:Ljava/util/List;

    .line 46
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ne p1, v2, :cond_1

    .line 47
    check-cast v1, Lse/j;

    .line 48
    iget-object p1, v1, Lse/j;->q:Lum/e;

    .line 49
    invoke-virtual {v1}, Landroidx/recyclerview/widget/t2;->getBindingAdapterPosition()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lse/g;

    const/4 v3, 0x0

    invoke-direct {v2, v1, p0, v3}, Lse/g;-><init>(Lse/j;Lee/b;I)V

    invoke-interface {p1, v0, v2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 50
    :cond_1
    check-cast v1, Lse/j;

    .line 51
    iget-object p0, v1, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 52
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :goto_1
    return-void

    .line 53
    :goto_2
    invoke-static {p1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 54
    check-cast p0, Lee/b;

    .line 55
    iget-object p1, p0, Lee/b;->a:Ljava/util/List;

    .line 56
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ne p1, v2, :cond_2

    .line 57
    check-cast v1, Lse/w;

    .line 58
    iget-object v0, v1, Lse/w;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;

    .line 59
    iget-object v2, v1, Lse/w;->o:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    .line 60
    iget-object p1, p0, Lee/b;->a:Ljava/util/List;

    .line 61
    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getWindowingMode(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 62
    iget-boolean v3, p0, Lee/b;->d:Z

    .line 63
    invoke-virtual {v1}, Lse/r;->v()Z

    move-result v4

    invoke-static {p1, v3, v4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isFreeFormStyle(Ljava/util/List;ZZ)Z

    move-result v3

    .line 64
    new-instance v4, Lse/f;

    .line 65
    iget-object p1, v1, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    const/4 v1, 0x3

    .line 66
    invoke-direct {v4, v1, p1}, Lse/f;-><init>(ILcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;)V

    const/4 v5, 0x0

    move-object v1, p0

    .line 67
    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskIconView;->b(Lee/b;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ZLse/f;Z)V

    goto :goto_3

    .line 68
    :cond_2
    check-cast v1, Lse/w;

    .line 69
    iget-object p0, v1, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 70
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x1b
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Z)V
    .locals 5

    iget v0, p0, La2/c;->e:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object v3, p0, La2/c;->h:Ljava/lang/Object;

    iget-object p0, p0, La2/c;->i:Ljava/lang/Object;

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 203
    :sswitch_0
    check-cast p0, Leb/o0;

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "onDataChanged loaded:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 204
    invoke-virtual {p0, v1}, Leb/o0;->v(Z)V

    .line 205
    :cond_0
    check-cast v3, Lum/a;

    if-eqz v3, :cond_1

    invoke-interface {v3}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_1
    return-void

    :sswitch_1
    if-eqz p1, :cond_2

    .line 206
    check-cast p0, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {p0, v2}, Landroidx/preference/TwoStatePreference;->X(Z)V

    .line 207
    check-cast v3, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    sget p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->G:I

    .line 208
    invoke-virtual {v3}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object p0

    const-string p1, "all_apps"

    .line 209
    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceGroup;->Y(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p0

    check-cast p0, Landroidx/preference/SwitchPreferenceCompat;

    .line 210
    invoke-virtual {v3, p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->x(Landroidx/preference/SwitchPreferenceCompat;)V

    .line 211
    invoke-virtual {v3}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->u()Lf9/p1;

    move-result-object p0

    const-string p1, "WEB_SEARCH"

    invoke-virtual {p0, p1, v2}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    :cond_2
    return-void

    .line 212
    :sswitch_2
    check-cast p0, Lm2/e;

    .line 213
    iget-object p0, p0, Lm2/e;->a:Landroidx/picker/widget/f0;

    if-eqz p0, :cond_3

    .line 214
    check-cast v3, Ln2/c;

    .line 215
    iget-object p0, p0, Landroidx/picker/widget/f0;->e:Landroid/view/ViewGroup;

    check-cast p0, Landroidx/picker/widget/u;

    iget-object p0, p0, Landroidx/picker/widget/u;->n:Landroidx/picker/widget/b;

    if-eqz p0, :cond_3

    .line 216
    invoke-interface {p0, v3, p1}, Landroidx/picker/widget/b;->a(Ln2/c;Z)V

    :cond_3
    return-void

    .line 217
    :sswitch_3
    check-cast p0, Lm2/e;

    .line 218
    iget-object p0, p0, Lm2/e;->a:Landroidx/picker/widget/f0;

    if-eqz p0, :cond_4

    .line 219
    check-cast v3, Lo2/a;

    .line 220
    iget-object v0, v3, Lo2/a;->a:Ln2/c;

    .line 221
    iget-object p0, p0, Landroidx/picker/widget/f0;->e:Landroid/view/ViewGroup;

    check-cast p0, Landroidx/picker/widget/u;

    iget-object p0, p0, Landroidx/picker/widget/u;->n:Landroidx/picker/widget/b;

    if-eqz p0, :cond_4

    .line 222
    invoke-interface {p0, v0, p1}, Landroidx/picker/widget/b;->a(Ln2/c;Z)V

    :cond_4
    return-void

    .line 223
    :sswitch_4
    check-cast p0, Lp2/h;

    move-object p1, p0

    check-cast p1, Lp2/c;

    invoke-virtual {p1}, Lp2/c;->m()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 224
    move-object p1, v3

    check-cast p1, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;

    invoke-static {p1, p0}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->access$getSubLabelShowState(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;Lp2/h;)Z

    move-result p0

    if-eqz p0, :cond_5

    move v1, v2

    .line 225
    :cond_5
    check-cast v3, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;

    invoke-static {v3, v1}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->access$getLayoutId(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;Z)I

    move-result p0

    .line 226
    invoke-static {v3}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->access$getCurrentLayoutId$p(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;)I

    move-result p1

    if-eq p1, p0, :cond_6

    .line 227
    invoke-static {v3, p0}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->access$setCurrentLayoutId$p(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;I)V

    .line 228
    invoke-static {v3, v1}, Landroidx/picker/features/composable/title/ComposableTitleViewHolder;->access$adjustLayout(Landroidx/picker/features/composable/title/ComposableTitleViewHolder;Z)V

    :cond_6
    return-void

    :goto_0
    if-eqz p1, :cond_7

    .line 229
    check-cast p0, Lj8/m0;

    .line 230
    iget-object p0, p0, Lj8/m0;->j:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/folderlock/LockOperator;

    .line 231
    check-cast v3, Ljava/util/List;

    invoke-virtual {p0, v3}, Lcom/honeyspace/ui/common/folderlock/LockOperator;->unLockFolderChildren(Ljava/util/List;)V

    :cond_7
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7 -> :sswitch_4
        0x8 -> :sswitch_3
        0x9 -> :sswitch_2
        0xe -> :sswitch_1
        0x13 -> :sswitch_0
    .end sparse-switch
.end method
