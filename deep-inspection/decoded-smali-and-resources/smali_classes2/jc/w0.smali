.class public final Ljc/w0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public final synthetic h:I

.field public final synthetic i:Lcom/honeyspace/sdk/source/entity/IconItem;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljc/w0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput p2, p0, Ljc/w0;->h:I

    iput-object p3, p0, Ljc/w0;->i:Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Ljc/w0;

    iget v0, p0, Ljc/w0;->h:I

    iget-object v1, p0, Ljc/w0;->i:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object p0, p0, Ljc/w0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-direct {p1, p0, v0, v1, p2}, Ljc/w0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/source/entity/IconItem;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljc/w0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljc/w0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljc/w0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Ljc/w0;->h:I

    iget-object v8, p0, Ljc/w0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {v8, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->G(I)Lfc/i;

    move-result-object p1

    if-eqz p1, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeFolder folderItem="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const-string v0, "removeFolder from hotseat"

    iget-object v1, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->k:Lgc/a;

    move-object v2, v1

    check-cast v2, Ldc/m;

    invoke-virtual {v2, p1, v0}, Ldc/m;->a(Lfc/i;Ljava/lang/String;)V

    iget-object p0, p0, Ljc/w0;->i:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz p0, :cond_6

    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Lfc/c;

    move-object v3, p0

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lfc/i;->c()I

    move-result v4

    invoke-direct {v0, v3, v4}, Lfc/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    goto :goto_0

    :cond_0
    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isDeepShortcut()Z

    move-result v3

    if-eqz v3, :cond_1

    new-instance v3, Lfc/e;

    invoke-virtual {p1}, Lfc/i;->c()I

    move-result v4

    invoke-direct {v3, v0, v4}, Lfc/e;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    goto :goto_1

    :cond_1
    new-instance v3, Lfc/h;

    invoke-virtual {p1}, Lfc/i;->c()I

    move-result v4

    invoke-direct {v3, v0, v4}, Lfc/h;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V

    goto :goto_1

    :cond_2
    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz v0, :cond_3

    new-instance v0, Lfc/g;

    move-object v3, p0

    check-cast v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {p1}, Lfc/i;->c()I

    move-result v4

    invoke-direct {v0, v3, v4}, Lfc/g;-><init>(Lcom/honeyspace/sdk/source/entity/PairAppsItem;I)V

    :goto_0
    move-object v3, v0

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "removeFolder why this is not app? "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v3, v2

    :goto_1
    instance-of v0, v3, Lfc/c;

    if-eqz v0, :cond_4

    iget-object v0, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->H:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems()Ljava/util/List;

    move-result-object v0

    move-object v4, v3

    check-cast v4, Lfc/c;

    iget-object v4, v4, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/Drawable;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :cond_5
    invoke-virtual {v0, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lfc/i;->c()I

    move-result p1

    invoke-virtual {v8, p1, v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    iget p1, v8, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L:I

    const/16 v0, 0xc

    invoke-static {v1, v3, p1, v2, v0}, Luh/a;->o0(Lgc/a;Lfc/i;III)V

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "removeFolder updated into hotseat - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_6
    :goto_2
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x36

    move-object v0, v8

    invoke-static/range {v0 .. v7}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    if-eqz p0, :cond_7

    invoke-virtual {v8}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->V()Lkotlinx/coroutines/Job;

    :cond_7
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
