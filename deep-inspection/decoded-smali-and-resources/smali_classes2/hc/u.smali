.class public final Lhc/u;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lhc/h0;

.field public final synthetic h:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Lfc/i;


# direct methods
.method public constructor <init>(Lhc/h0;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Landroid/view/View;Lfc/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/u;->e:Lhc/h0;

    iput-object p2, p0, Lhc/u;->h:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    iput-object p3, p0, Lhc/u;->i:Landroid/view/View;

    iput-object p4, p0, Lhc/u;->j:Lfc/i;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lhc/u;

    iget-object v1, p0, Lhc/u;->e:Lhc/h0;

    iget-object v2, p0, Lhc/u;->h:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    iget-object v3, p0, Lhc/u;->i:Landroid/view/View;

    iget-object v4, p0, Lhc/u;->j:Lfc/i;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lhc/u;-><init>(Lhc/h0;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Landroid/view/View;Lfc/i;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/u;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/u;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/u;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhc/u;->e:Lhc/h0;

    iget-object v0, p1, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfc/m;

    if-eqz v0, :cond_0

    iget-object v9, p0, Lhc/u;->i:Landroid/view/View;

    sget-object v1, Lcom/honeyspace/sdk/source/entity/ShortcutKey;->Companion:Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;

    iget-object v2, p0, Lhc/u;->h:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lcom/honeyspace/sdk/source/entity/ShortcutKey$Companion;->getShortcutKey(Landroid/content/Intent;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ShortcutKey;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    new-instance v11, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;

    iget-object v1, p1, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v0, v0, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v4

    iget-object v5, p1, Lhc/h0;->l:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v6, p1, Lhc/h0;->k:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-static {v9}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    iget-object p0, p0, Lhc/u;->j:Lfc/i;

    invoke-virtual {p0}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object v8, p0

    check-cast v8, Landroid/graphics/drawable/Drawable;

    move-object v1, v11

    invoke-direct/range {v1 .. v9}, Lcom/honeyspace/ui/common/iconview/DeepShortcutIconSupplier;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ShortcutKey;ILcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineScope;Landroid/graphics/drawable/Drawable;Landroid/view/View;)V

    invoke-virtual {v10, v11}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
