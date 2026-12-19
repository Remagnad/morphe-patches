.class public final Lq4/t0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/android/homescreen/settings/SettingsFragment;

.field public final synthetic i:Ljava/lang/String;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lq4/t0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    iput-object p2, p0, Lq4/t0;->i:Ljava/lang/String;

    iput-object p3, p0, Lq4/t0;->j:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lq4/t0;

    iget-object v0, p0, Lq4/t0;->i:Ljava/lang/String;

    iget-object v1, p0, Lq4/t0;->j:Ljava/lang/Object;

    iget-object p0, p0, Lq4/t0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    invoke-direct {p1, p0, v0, v1, p2}, Lq4/t0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lq4/t0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lq4/t0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lq4/t0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lq4/t0;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lq4/t0;->h:Lcom/android/homescreen/settings/SettingsFragment;

    iget-object v1, p1, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    iget-object v4, p0, Lq4/t0;->i:Ljava/lang/String;

    const-string v5, "key"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/homescreen/settings/SettingsFragment;->v()Z

    move-result v5

    const/4 v6, 0x0

    const-string v7, "null cannot be cast to non-null type kotlin.String"

    iget-object v8, p0, Lq4/t0;->j:Ljava/lang/Object;

    if-eqz v5, :cond_2

    invoke-static {v8, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/lang/String;

    const-string v5, "X"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_2
    invoke-static {v8, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v8

    check-cast v5, Ljava/lang/String;

    :goto_0
    iget-object p1, p1, Lcom/android/homescreen/settings/SettingsFragment;->J:Lcom/honeyspace/common/utils/CoverSyncHelper;

    if-eqz p1, :cond_4

    invoke-static {p1, v6, v2, v3}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p1

    iput v2, p0, Lq4/t0;->e:I

    invoke-interface {v1, v4, v5, p1, p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->save(Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_4
    const-string p0, "coverSyncHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_5
    const-string p0, "dataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method
