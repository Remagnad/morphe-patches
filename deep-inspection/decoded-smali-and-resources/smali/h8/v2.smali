.class public final Lh8/v2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Landroid/content/Context;

.field public j:Ljava/lang/Integer;

.field public k:Ljava/util/HashMap;

.field public l:I

.field public m:I

.field public final synthetic n:Lh8/y2;

.field public final synthetic o:I


# direct methods
.method public constructor <init>(Lh8/y2;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lh8/v2;->n:Lh8/y2;

    iput p2, p0, Lh8/v2;->o:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lh8/v2;

    iget-object v0, p0, Lh8/v2;->n:Lh8/y2;

    iget p0, p0, Lh8/v2;->o:I

    invoke-direct {p1, v0, p0, p2}, Lh8/v2;-><init>(Lh8/y2;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lh8/v2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lh8/v2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lh8/v2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lh8/v2;->m:I

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    iget v5, p0, Lh8/v2;->o:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    iget-object v8, p0, Lh8/v2;->n:Lh8/y2;

    if-eqz v1, :cond_4

    if-eq v1, v6, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget v0, p0, Lh8/v2;->l:I

    iget-object v1, p0, Lh8/v2;->h:Ljava/lang/Object;

    check-cast v1, Landroid/content/Context;

    iget-object p0, p0, Lh8/v2;->e:Ljava/lang/Object;

    check-cast p0, Lh8/y2;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget v5, p0, Lh8/v2;->l:I

    iget-object v1, p0, Lh8/v2;->k:Ljava/util/HashMap;

    iget-object v3, p0, Lh8/v2;->j:Ljava/lang/Integer;

    iget-object v4, p0, Lh8/v2;->i:Landroid/content/Context;

    iget-object v6, p0, Lh8/v2;->h:Ljava/lang/Object;

    move-object v8, v6

    check-cast v8, Lh8/y2;

    iget-object v6, p0, Lh8/v2;->e:Ljava/lang/Object;

    check-cast v6, [B

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v8, Lh8/y2;->A:Ljava/util/HashMap;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "rebuildSpace compose job is active"

    invoke-static {v8, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput v6, p0, Lh8/v2;->m:I

    const-wide/16 v9, 0xbb8

    invoke-static {v9, v10, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_0
    iget-object p1, v8, Lh8/y2;->m:Lo8/b;

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/folder/FolderFlexibleGrid;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/folder/FolderLayoutInfo;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/folder/FolderSettingPlugin;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/apptray/AppsPageLoopingPlugin;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/apptray/AppsListPlugin;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/apptray/BackgroundDimControlPlugin;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/home/BlurSettingPlugin;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/icon/IconSettingProviderPlugin;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/home/ExpandableHotseat;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/apptray/ExpandableAppsGrid;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/home/ExpandableHomeGrid;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->b()Lo8/d;

    move-result-object v1

    const-class v9, Lcom/sec/android/app/launcher/plugins/finderaccess/FinderAccessPlugin;

    invoke-virtual {v1, v9}, Lo8/d;->removePluginListener(Ljava/lang/Class;)V

    invoke-virtual {p1}, Lo8/b;->a()V

    iput v4, p0, Lh8/v2;->m:I

    invoke-static {v8, v5, p0}, Lh8/y2;->a(Lh8/y2;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_1
    check-cast p1, [B

    const/4 v1, 0x0

    invoke-static {v8, v1, v6, v7}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getHoneySpaceManager$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object v1

    iget-object v4, v8, Lh8/y2;->s:Ljava/util/HashMap;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    if-eqz v4, :cond_a

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/Context;

    if-eqz v4, :cond_a

    invoke-interface {v1, v4}, Lcom/honeyspace/sdk/HoneySpaceManager;->setHomeContext(Landroid/content/Context;)V

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v9, v8, Lh8/y2;->z:Ljava/util/HashMap;

    iput-object p1, p0, Lh8/v2;->e:Ljava/lang/Object;

    iput-object v8, p0, Lh8/v2;->h:Ljava/lang/Object;

    iput-object v4, p0, Lh8/v2;->i:Landroid/content/Context;

    iput-object v6, p0, Lh8/v2;->j:Ljava/lang/Integer;

    iput-object v9, p0, Lh8/v2;->k:Ljava/util/HashMap;

    iput v5, p0, Lh8/v2;->l:I

    iput v3, p0, Lh8/v2;->m:I

    invoke-interface {v1, p0}, Lcom/honeyspace/sdk/HoneySpaceManager;->createSpace(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_7

    return-object v0

    :cond_7
    move-object v3, v6

    move-object v6, p1

    move-object p1, v1

    move-object v1, v9

    :goto_2
    invoke-interface {v1, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, v8, Lh8/y2;->r:Ljava/util/HashMap;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/Window;

    if-eqz p1, :cond_a

    iget-object v1, v8, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz v1, :cond_9

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const-string v3, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {p1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/view/ViewGroup;

    iput-object v8, p0, Lh8/v2;->e:Ljava/lang/Object;

    iput-object v4, p0, Lh8/v2;->h:Ljava/lang/Object;

    iput-object v7, p0, Lh8/v2;->i:Landroid/content/Context;

    iput-object v7, p0, Lh8/v2;->j:Ljava/lang/Integer;

    iput-object v7, p0, Lh8/v2;->k:Ljava/util/HashMap;

    iput v5, p0, Lh8/v2;->l:I

    iput v2, p0, Lh8/v2;->m:I

    invoke-interface {v1, p1, v6, v7, p0}, Lcom/honeyspace/sdk/HoneySpace;->compose(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_8

    return-object v0

    :cond_8
    move-object v1, v4

    move v0, v5

    move-object p0, v8

    :goto_3
    move-object v8, p0

    move v5, v0

    move-object v4, v1

    :cond_9
    iget-object p0, v8, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "rebuildSpace honeyspace="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " uiContext="

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_a
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
