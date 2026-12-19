.class public final Leb/p2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcb/k;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Leb/r2;


# direct methods
.method public constructor <init>(Lcb/k;Landroid/view/View;Leb/r2;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/p2;->e:Lcb/k;

    iput-object p2, p0, Leb/p2;->h:Landroid/view/View;

    iput-object p3, p0, Leb/p2;->i:Leb/r2;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Leb/p2;

    iget-object v0, p0, Leb/p2;->h:Landroid/view/View;

    iget-object v1, p0, Leb/p2;->i:Leb/r2;

    iget-object p0, p0, Leb/p2;->e:Lcb/k;

    invoke-direct {p1, p0, v0, v1, p2}, Leb/p2;-><init>(Lcb/k;Landroid/view/View;Leb/r2;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/p2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/p2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/p2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object p1, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    iget-object v0, p0, Leb/p2;->e:Lcb/k;

    iget-object v1, v0, Lcb/k;->e:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v1

    iget-object v2, v0, Lcb/k;->e:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getShortcutKey(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    move-result-object v5

    if-eqz v5, :cond_2

    iget-object p1, v0, Lcb/k;->e:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    new-instance v1, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    iget-object v2, p0, Leb/p2;->h:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v3, "context"

    invoke-static {v4, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/p2;->i:Leb/r2;

    iget-object v3, p0, Leb/r2;->e:Lhb/i0;

    iget-object v3, v3, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    move v6, v3

    iget-object v7, p0, Leb/r2;->i:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v8, p0, Leb/r2;->j:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    iget-object p0, v0, Lcb/k;->e:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/graphics/drawable/Drawable;

    const/4 v11, 0x0

    const/16 v12, 0x80

    const/4 v13, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutKey;ILcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Landroid/graphics/drawable/Drawable;Landroid/view/View;ILkotlin/jvm/internal/f;)V

    invoke-virtual {p1, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx0/h;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lx0/h;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2, p1}, Lcom/honeyspace/ui/common/iconview/IconView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
