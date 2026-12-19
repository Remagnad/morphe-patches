.class public final Lxb/x;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lxb/m0;


# direct methods
.method public constructor <init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxb/x;->h:Lxb/m0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lxb/x;

    iget-object p0, p0, Lxb/x;->h:Lxb/m0;

    invoke-direct {v0, p0, p2}, Lxb/x;-><init>(Lxb/m0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lxb/x;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/LocateWidgetData;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxb/x;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxb/x;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxb/x;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lxb/x;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/LocateWidgetData;

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$WidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$WidgetList;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LocateWidgetData;->getText()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/LocateWidgetData;->getExpandComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v9

    new-instance p1, Lcom/honeyspace/ui/common/data/WidgetListOption;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v10, 0x73

    const/4 v11, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v11}, Lcom/honeyspace/ui/common/data/WidgetListOption;-><init>(Ljava/lang/String;[ILcom/honeyspace/sdk/HoneyState;ZLandroid/os/UserHandle;Lkotlinx/coroutines/flow/MutableSharedFlow;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILkotlin/jvm/internal/f;)V

    iget-object p0, p0, Lxb/x;->h:Lxb/m0;

    invoke-virtual {p0, p1}, Lxb/m0;->l(Lcom/honeyspace/ui/common/data/WidgetListOption;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
