.class public final Lu4/g1;
.super Lu4/p;
.source "SourceFile"


# instance fields
.field public final s:Lu4/q;

.field public final t:Landroid/os/Bundle;

.field public u:Z


# direct methods
.method public constructor <init>(Lu4/n;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "refsSupplier"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lu4/p;-><init>(Lu4/q;Landroid/os/Bundle;)V

    iput-object p1, p0, Lu4/g1;->s:Lu4/q;

    iput-object p2, p0, Lu4/g1;->t:Landroid/os/Bundle;

    const-string p1, "set_supplement_service_page_visibility"

    iput-object p1, p0, Lu4/p;->j:Ljava/lang/String;

    const/4 p1, 0x1

    iput p1, p0, Lu4/p;->n:I

    return-void
.end method


# virtual methods
.method public final b()I
    .locals 3

    iget-object v0, p0, Lu4/g1;->t:Landroid/os/Bundle;

    if-eqz v0, :cond_1

    const-string v1, "visibility"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lu4/g1;->u:Z

    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, -0x4

    return p0
.end method

.method public final l()V
    .locals 8

    iget-object v0, p0, Lu4/g1;->s:Lu4/q;

    move-object v1, v0

    check-cast v1, Lu4/n;

    iget-object v2, v1, Lu4/n;->h:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lu4/f1;

    const/4 v1, 0x0

    invoke-direct {v5, v0, p0, v1}, Lu4/f1;-><init>(Lu4/q;Lu4/g1;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
