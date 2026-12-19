.class public final Lo9/j;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Landroid/content/ContentResolver;

.field public final synthetic h:Lo9/i;

.field public final synthetic i:Lo9/k;


# direct methods
.method public constructor <init>(Landroid/content/ContentResolver;Lo9/i;Lo9/k;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/j;->e:Landroid/content/ContentResolver;

    iput-object p2, p0, Lo9/j;->h:Lo9/i;

    iput-object p3, p0, Lo9/j;->i:Lo9/k;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lo9/j;

    iget-object v0, p0, Lo9/j;->h:Lo9/i;

    iget-object v1, p0, Lo9/j;->i:Lo9/k;

    iget-object p0, p0, Lo9/j;->e:Landroid/content/ContentResolver;

    invoke-direct {p1, p0, v0, v1, p2}, Lo9/j;-><init>(Landroid/content/ContentResolver;Lo9/i;Lo9/k;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lo9/j;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lo9/j;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lo9/j;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, Lo9/j;->i:Lo9/k;

    iget-object v1, p0, Lo9/j;->h:Lo9/i;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lo9/j;->e:Landroid/content/ContentResolver;

    invoke-static {}, Len/d;->a()J

    move-result-wide v2

    :try_start_0
    iget-object p1, v1, Lo9/i;->b:Landroid/net/Uri;

    iget-object v4, v1, Lo9/i;->c:Ljava/lang/String;

    iget-object v5, v1, Lo9/i;->d:Ljava/lang/String;

    iget-object v6, v1, Lo9/i;->e:Landroid/os/Bundle;

    invoke-virtual {p0, p1, v4, v5, v6}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    iget-object p1, v0, Lo9/k;->b:Ljava/lang/String;

    iget-object v4, v1, Lo9/i;->a:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "fail to wakeup "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    :goto_0
    invoke-static {v2, v3}, Len/e;->a(J)J

    move-result-wide p0

    iget-object v0, v0, Lo9/k;->b:Ljava/lang/String;

    iget-object v1, v1, Lo9/i;->a:Ljava/lang/String;

    invoke-static {p0, p1}, Len/a;->c(J)J

    move-result-wide p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " takes "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
