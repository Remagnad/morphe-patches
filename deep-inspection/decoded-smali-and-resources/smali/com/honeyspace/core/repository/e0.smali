.class public final Lcom/honeyspace/core/repository/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p3, p0, Lcom/honeyspace/core/repository/e0;->e:I

    iput-object p1, p0, Lcom/honeyspace/core/repository/e0;->h:Ljava/lang/Object;

    iput-object p2, p0, Lcom/honeyspace/core/repository/e0;->i:Ljava/lang/Object;

    iput-object p4, p0, Lcom/honeyspace/core/repository/e0;->j:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lcom/honeyspace/core/repository/e0;->e:I

    iget-object v2, p0, Lcom/honeyspace/core/repository/e0;->i:Ljava/lang/Object;

    iget-object v3, p0, Lcom/honeyspace/core/repository/e0;->j:Ljava/lang/Object;

    iget-object v4, p0, Lcom/honeyspace/core/repository/e0;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    instance-of v1, p2, Lcom/honeyspace/core/repository/d0;

    if-eqz v1, :cond_0

    move-object v1, p2

    check-cast v1, Lcom/honeyspace/core/repository/d0;

    iget v5, v1, Lcom/honeyspace/core/repository/d0;->h:I

    const/high16 v6, -0x80000000

    and-int v7, v5, v6

    if-eqz v7, :cond_0

    sub-int/2addr v5, v6

    iput v5, v1, Lcom/honeyspace/core/repository/d0;->h:I

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/honeyspace/core/repository/d0;

    invoke-direct {v1, p0, p2}, Lcom/honeyspace/core/repository/d0;-><init>(Lcom/honeyspace/core/repository/e0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p0, v1, Lcom/honeyspace/core/repository/d0;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v5, v1, Lcom/honeyspace/core/repository/d0;->h:I

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast v4, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_3

    check-cast v2, Lcom/honeyspace/core/repository/g0;

    move-object p0, v3

    check-cast p0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDataType()Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    move-result-object p0

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p0}, Lcom/honeyspace/core/repository/g0;->b(Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_4

    :cond_3
    check-cast v3, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/SettingsKey;->getDef()Ljava/lang/Object;

    move-result-object p0

    :cond_4
    iput v6, v1, Lcom/honeyspace/core/repository/d0;->h:I

    invoke-interface {v4, p0, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_5

    move-object v0, p2

    :cond_5
    :goto_1
    return-object v0

    :goto_2
    check-cast p1, Ljava/util/List;

    check-cast v4, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    check-cast v2, Lkotlin/jvm/internal/z;

    check-cast v3, Ljava/util/List;

    invoke-static {}, Len/d;->a()J

    move-result-wide v5

    iget-object p0, v4, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->F:Lv0/a;

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lf9/c1;

    iget-object v1, p2, Lf9/c1;->a:Ljava/lang/String;

    const-string v7, "BRANCH"

    invoke-static {v1, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iput-object p2, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    goto :goto_3

    :cond_6
    invoke-interface {v3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    invoke-static {v5, v6}, Len/e;->a(J)J

    move-result-wide v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {v1, v2}, Len/a;->f(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "onCreatePreferences: getActiveSearchableList size="

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " takes "

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iget-object p1, v4, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->C:Ljava/lang/String;

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
