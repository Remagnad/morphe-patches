.class public final Llk/s;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public final synthetic h:Llk/t;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/ComponentKey;Llk/t;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Llk/s;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object p2, p0, Llk/s;->h:Llk/t;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Llk/s;

    iget-object v0, p0, Llk/s;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object p0, p0, Llk/s;->h:Llk/t;

    invoke-direct {p1, v0, p0, p2}, Llk/s;-><init>(Lcom/honeyspace/sdk/source/entity/ComponentKey;Llk/t;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llk/s;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llk/s;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llk/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Llk/s;->e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "component.componentName.packageName"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "com.samsung.knox.securefolder"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p1

    :goto_0
    iget-object p0, p0, Llk/s;->h:Llk/t;

    invoke-static {p0}, Llk/t;->b(Llk/t;)Lmk/a;

    move-result-object p0

    check-cast p0, Lmk/b;

    invoke-virtual {p0, p1, v0}, Lmk/b;->b(ILjava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
