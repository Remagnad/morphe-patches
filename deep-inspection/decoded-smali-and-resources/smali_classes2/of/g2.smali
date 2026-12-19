.class public final Lof/g2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Llf/i0;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Lof/n2;

.field public final synthetic j:Lcom/honeyspace/ui/common/CellLayout;


# direct methods
.method public constructor <init>(Llf/i0;Landroid/view/View;Lof/n2;Lcom/honeyspace/ui/common/CellLayout;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/g2;->e:Llf/i0;

    iput-object p2, p0, Lof/g2;->h:Landroid/view/View;

    iput-object p3, p0, Lof/g2;->i:Lof/n2;

    iput-object p4, p0, Lof/g2;->j:Lcom/honeyspace/ui/common/CellLayout;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lof/g2;

    iget-object v1, p0, Lof/g2;->e:Llf/i0;

    iget-object v2, p0, Lof/g2;->h:Landroid/view/View;

    iget-object v3, p0, Lof/g2;->i:Lof/n2;

    iget-object v4, p0, Lof/g2;->j:Lcom/honeyspace/ui/common/CellLayout;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lof/g2;-><init>(Llf/i0;Landroid/view/View;Lof/n2;Lcom/honeyspace/ui/common/CellLayout;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/g2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/g2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/g2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Lof/g2;->e:Llf/i0;

    instance-of v2, v1, Llf/b0;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    check-cast v1, Llf/b0;

    iget-object v1, v1, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v0, v0, Lof/g2;->h:Landroid/view/View;

    invoke-virtual {v2, v1, v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    goto/16 :goto_1

    :cond_0
    instance-of v2, v1, Llf/c0;

    const-string v3, "page.context"

    iget-object v4, v0, Lof/g2;->j:Lcom/honeyspace/ui/common/CellLayout;

    iget-object v5, v0, Lof/g2;->i:Lof/n2;

    if-eqz v2, :cond_3

    iget-object v2, v5, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v2, :cond_4

    iget-object v0, v0, Lof/g2;->h:Landroid/view/View;

    check-cast v1, Llf/c0;

    iget-object v6, v1, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v15

    sget-object v6, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    iget-object v7, v1, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v7

    iget-object v8, v1, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getShortcutKey(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    move-result-object v8

    const/16 v16, 0x0

    if-eqz v8, :cond_1

    new-instance v17, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v2, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v9

    iget-object v10, v5, Lof/n2;->s:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v11, v5, Lof/n2;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v12

    iget-object v2, v1, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Landroid/graphics/drawable/Drawable;

    move-object/from16 v6, v17

    move-object v14, v0

    invoke-direct/range {v6 .. v14}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutKey;ILcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Landroid/graphics/drawable/Drawable;Landroid/view/View;)V

    move-object/from16 v2, v17

    goto :goto_0

    :cond_1
    move-object/from16 v2, v16

    :goto_0
    invoke-virtual {v15, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    instance-of v2, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_4

    iget-object v2, v1, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx0/h;

    if-eqz v2, :cond_2

    invoke-interface {v2}, Lx0/h;->get()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/graphics/drawable/Drawable;

    :cond_2
    move-object/from16 v2, v16

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/iconview/IconView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v1, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    instance-of v2, v1, Llf/e0;

    if-eqz v2, :cond_4

    iget-object v2, v5, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    if-eqz v2, :cond_4

    iget-object v11, v0, Lof/g2;->h:Landroid/view/View;

    check-cast v1, Llf/e0;

    iget-object v0, v1, Llf/e0;->m:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    new-instance v12, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, v1, Llf/e0;->m:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v1, v5, Lof/n2;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v9

    iget-object v1, v2, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v10

    move-object v6, v12

    invoke-direct/range {v6 .. v11}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Lcom/honeyspace/sdk/source/IconSource;ILandroid/view/View;)V

    invoke-virtual {v0, v12}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_4
    :goto_1
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
