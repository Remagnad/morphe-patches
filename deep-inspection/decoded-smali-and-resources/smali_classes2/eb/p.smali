.class public final Leb/p;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Leb/o0;


# direct methods
.method public constructor <init>(Leb/o0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/p;->h:Leb/o0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Leb/p;

    iget-object p0, p0, Leb/p;->h:Leb/o0;

    invoke-direct {v0, p0, p2}, Leb/p;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Leb/p;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/p;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/p;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/p;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/p;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object p0, p0, Leb/p;->h:Leb/o0;

    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    move-result-object v0

    new-instance v1, Leb/h;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Leb/h;-><init>(Leb/o0;I)V

    iget-object v3, p0, Leb/o0;->n:Lbb/g;

    new-instance v4, Leb/g;

    const/4 v5, 0x3

    invoke-direct {v4, p0, v5}, Leb/g;-><init>(Leb/o0;I)V

    iget-object p0, v0, Lj8/m0;->k:Ljava/lang/Object;

    check-cast p0, Lhb/i0;

    invoke-virtual {p0}, Lhb/i0;->c0()Z

    move-result v5

    invoke-virtual {p0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "doOnLockSettingChanged: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v5, 0x0

    if-ne p1, v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v1}, Leb/h;->invoke()Ljava/lang/Object;

    goto :goto_1

    :cond_1
    iput-boolean v5, p0, Lhb/i0;->j0:Z

    iput-boolean v5, p0, Lhb/i0;->k0:Z

    :goto_1
    iget-boolean p1, p0, Lhb/i0;->j0:Z

    if-eqz p1, :cond_2

    invoke-virtual {v0}, Lj8/m0;->a()V

    :cond_2
    iget-boolean p0, p0, Lhb/i0;->j0:Z

    invoke-static {v3, p0, v4}, Lj8/m0;->h(Lbb/g;ZLum/c;)V

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
