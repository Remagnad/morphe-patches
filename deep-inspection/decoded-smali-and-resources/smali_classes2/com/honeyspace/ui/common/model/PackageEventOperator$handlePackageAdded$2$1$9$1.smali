.class final Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/model/PackageEventOperator;->handlePackageAdded(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;Lum/e;Lum/c;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/e;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.ui.common.model.PackageEventOperator$handlePackageAdded$2$1$9$1"
    f = "PackageEventOperator.kt"
    i = {}
    l = {
        0x27e,
        0x282
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $activeComponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $event:Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

.field final synthetic $existComponentList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $info:Landroid/content/pm/LauncherActivityInfo;

.field final synthetic $it:Lcom/honeyspace/sdk/source/entity/AppItem;

.field final synthetic $promisedItemOperator:Lum/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/e;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;Ljava/util/List;Lum/e;Landroid/content/pm/LauncherActivityInfo;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;",
            "Lcom/honeyspace/sdk/source/entity/AppItem;",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "TT;>;",
            "Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
            ">;",
            "Lum/e;",
            "Landroid/content/pm/LauncherActivityInfo;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$activeComponents:Ljava/util/List;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$it:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput-object p3, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iput-object p4, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$event:Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    iput-object p5, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$existComponentList:Ljava/util/List;

    iput-object p6, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$promisedItemOperator:Lum/e;

    iput-object p7, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$info:Landroid/content/pm/LauncherActivityInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$activeComponents:Ljava/util/List;

    iget-object v2, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$it:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v3, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v4, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$event:Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    iget-object v5, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$existComponentList:Ljava/util/List;

    iget-object v6, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$promisedItemOperator:Lum/e;

    iget-object v7, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$info:Landroid/content/pm/LauncherActivityInfo;

    move-object v0, p1

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;-><init>(Ljava/util/List;Lcom/honeyspace/sdk/source/entity/AppItem;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;Ljava/util/List;Lum/e;Landroid/content/pm/LauncherActivityInfo;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$activeComponents:Ljava/util/List;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$it:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$event:Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getInfoList()Ljava/util/List;

    move-result-object v1

    iget-object v5, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$existComponentList:Ljava/util/List;

    iget-object v6, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$it:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-static {p1, v1, v5, v6}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->access$replaceComponent(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/AppItem;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$it:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput v4, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->label:I

    invoke-virtual {p1, v1, p0}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->updateIconAndLabel(Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$promisedItemOperator:Lum/e;

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$it:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_4
    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$it:Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v4, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$info:Landroid/content/pm/LauncherActivityInfo;

    invoke-static {p1, v1, v4}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->access$updateComponentKeyIfNeeded(Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/content/pm/LauncherActivityInfo;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->this$0:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$it:Lcom/honeyspace/sdk/source/entity/AppItem;

    iput v3, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->label:I

    invoke-virtual {p1, v1, p0}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->updateIconAndLabel(Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$promisedItemOperator:Lum/e;

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/PackageEventOperator$handlePackageAdded$2$1$9$1;->$it:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
