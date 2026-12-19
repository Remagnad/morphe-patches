.class public final Lhb/y;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Z

.field public final synthetic i:Lhb/i0;

.field public final synthetic j:Z


# direct methods
.method public constructor <init>(Lhb/i0;Lkotlin/coroutines/Continuation;ZZ)V
    .locals 0

    iput-boolean p3, p0, Lhb/y;->h:Z

    iput-object p1, p0, Lhb/y;->i:Lhb/i0;

    iput-boolean p4, p0, Lhb/y;->j:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lhb/y;

    iget-object v0, p0, Lhb/y;->i:Lhb/i0;

    iget-boolean v1, p0, Lhb/y;->j:Z

    iget-boolean p0, p0, Lhb/y;->h:Z

    invoke-direct {p1, v0, p2, p0, v1}, Lhb/y;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;ZZ)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhb/y;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhb/y;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhb/y;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lhb/y;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iput v2, p0, Lhb/y;->e:I

    const-wide/16 v3, 0x64

    invoke-static {v3, v4, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, Lhb/y;->i:Lhb/i0;

    iget-object v0, p1, Lhb/i0;->s0:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sget-object v1, Lmm/n;->a:Lmm/n;

    iget-boolean v3, p0, Lhb/y;->h:Z

    if-eq v3, v0, :cond_3

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "nightMode is changed while refresh "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v1

    :cond_3
    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "refresh icon and label launched "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v0, p1, Lhb/i0;->P:I

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/16 v5, 0x8

    const v6, 0x1ffffff

    if-ne v0, v3, :cond_6

    iget v0, p1, Lhb/i0;->r:I

    and-int/2addr v0, v5

    if-nez v0, :cond_6

    iget-object v0, p1, Lhb/i0;->t:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p1}, Lhb/i0;->S()Lcom/honeyspace/ui/common/model/FolderStyle;

    move-result-object v0

    iget-object v3, p1, Lhb/i0;->t:Lum/a;

    invoke-interface {v3}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lez v3, :cond_5

    goto :goto_1

    :cond_5
    move v3, v4

    :goto_1
    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/model/FolderStyle;->getColor(I)I

    move-result v0

    iget v3, p1, Lhb/i0;->q:I

    if-eq v3, v0, :cond_6

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "refreshOnColorChanged "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p1, v0, v4, v5}, Lhb/i0;->t1(Lhb/i0;IZI)Z

    move v0, v2

    goto :goto_3

    :cond_6
    :goto_2
    move v0, v4

    :goto_3
    if-nez v0, :cond_8

    iget v0, p1, Lhb/i0;->r:I

    and-int/2addr v0, v5

    if-nez v0, :cond_8

    iget-object v0, p1, Lhb/i0;->t:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, v6, :cond_7

    goto :goto_4

    :cond_7
    iget-object v0, p1, Lhb/i0;->s0:Lum/a;

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-boolean p0, p0, Lhb/y;->j:Z

    if-eq p0, v0, :cond_8

    iget-object v3, p1, Lhb/i0;->t:Lum/a;

    invoke-interface {v3}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {p1, v3, v4, v5}, Lhb/i0;->t1(Lhb/i0;IZI)Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "checkNightModeChanged "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_8
    :goto_4
    const-wide/16 v3, 0x0

    invoke-static {p1, v3, v4, v2, v2}, Lhb/i0;->v1(Lhb/i0;JZI)V

    return-object v1
.end method
