.class public final Leb/m;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Leb/o0;

.field public final synthetic i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;


# direct methods
.method public constructor <init>(Leb/o0;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/m;->h:Leb/o0;

    iput-object p2, p0, Leb/m;->i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Leb/m;

    iget-object v1, p0, Leb/m;->h:Leb/o0;

    iget-object p0, p0, Leb/m;->i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-direct {v0, v1, p0, p2}, Leb/m;-><init>(Leb/o0;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Leb/m;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/m;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/m;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/m;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/m;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBADGE_ENABLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    iget-object v1, p0, Leb/m;->i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object p0, p0, Leb/m;->h:Leb/o0;

    invoke-static {p0, v0, p1}, Leb/o0;->d(Leb/o0;Ljava/lang/Integer;Ljava/lang/Integer;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
