.class public final Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;
.super Landroid/widget/TextView;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lkotlinx/coroutines/Job;

.field public i:Lhb/i0;

.field public j:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "OpenFolderDragOutGuide"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->e:Ljava/lang/String;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 8

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    const/4 v1, 0x1

    if-nez v0, :cond_1

    goto/16 :goto_8

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_c

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->i:Lhb/i0;

    if-nez p2, :cond_2

    goto/16 :goto_7

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.view.View"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v2

    const v3, 0x3f7d70a4    # 0.99f

    cmpg-float v2, v2, v3

    const/4 v4, 0x0

    if-ltz v2, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->getScaleY()F

    move-result v2

    cmpg-float v2, v2, v3

    if-ltz v2, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v2, v2, v3

    if-nez v2, :cond_3

    move v2, v1

    goto :goto_1

    :cond_3
    move v2, v4

    :goto_1
    if-eqz v2, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v2

    cmpg-float v2, v2, v3

    if-nez v2, :cond_4

    move v2, v1

    goto :goto_2

    :cond_4
    move v2, v4

    :goto_2
    if-eqz v2, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v2

    if-nez v0, :cond_5

    move v0, v1

    goto :goto_3

    :cond_5
    move v0, v4

    :goto_3
    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    move v0, v4

    goto :goto_5

    :cond_7
    :goto_4
    move v0, v1

    :goto_5
    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->i:Lhb/i0;

    if-eqz v0, :cond_8

    iget-boolean v0, v0, Lhb/i0;->o0:Z

    if-ne v0, v1, :cond_8

    move v0, v1

    goto :goto_6

    :cond_8
    move v0, v4

    :goto_6
    if-eqz v0, :cond_a

    :cond_9
    move v4, v1

    :cond_a
    invoke-virtual {p2, v4}, Lhb/i0;->p1(Z)V

    :goto_7
    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->i:Lhb/i0;

    if-eqz p2, :cond_b

    invoke-virtual {p2}, Lhb/i0;->Q()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    :cond_b
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "ACTION_DRAG_ENTERED "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_b

    :cond_c
    :goto_8
    if-nez v0, :cond_d

    goto :goto_9

    :cond_d
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_f

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->i:Lhb/i0;

    if-eqz p2, :cond_16

    invoke-virtual {p2}, Lhb/i0;->Q()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_b

    :cond_e
    iget-object p2, p2, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p2, :cond_16

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->h:Lkotlinx/coroutines/Job;

    if-nez v0, :cond_16

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Leb/x1;

    invoke-direct {v5, p0, p2, p1}, Leb/x1;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->h:Lkotlinx/coroutines/Job;

    goto :goto_b

    :cond_f
    :goto_9
    if-nez v0, :cond_10

    goto :goto_a

    :cond_10
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_12

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->h:Lkotlinx/coroutines/Job;

    if-eqz p2, :cond_11

    invoke-static {p2, p1, v1, p1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_11
    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->h:Lkotlinx/coroutines/Job;

    goto :goto_b

    :cond_12
    :goto_a
    if-nez v0, :cond_13

    goto :goto_b

    :cond_13
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_16

    const-string v0, "ACTION_DROP"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->h:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_14

    invoke-static {v0, p1, v1, p1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_14
    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->h:Lkotlinx/coroutines/Job;

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->i:Lhb/i0;

    if-eqz p1, :cond_16

    iget-object v0, p1, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-nez v0, :cond_15

    invoke-virtual {p1, p2}, Lhb/i0;->i(Landroid/view/DragEvent;)V

    goto :goto_b

    :cond_15
    invoke-virtual {p1, p2, p0, v1}, Lhb/i0;->W0(Landroid/view/DragEvent;Landroid/view/View;Z)V

    :cond_16
    :goto_b
    return v1
.end method

.method public final setUp(Z)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lbb/c;

    if-eqz v1, :cond_1

    iget-object v0, v1, Lbb/c;->h:Lhb/i0;

    goto :goto_0

    :cond_0
    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lbb/e;

    if-eqz v1, :cond_1

    iget-object v0, v1, Lbb/e;->h:Lhb/i0;

    :cond_1
    :goto_0
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->i:Lhb/i0;

    if-eqz p1, :cond_2

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lbb/c;

    goto :goto_1

    :cond_2
    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lbb/e;

    :goto_1
    iput-boolean p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderDragOutGuide;->j:Z

    return-void
.end method
