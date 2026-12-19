.class public final Lg9/p;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;

.field public final m:Lf9/t0;

.field public final n:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final o:Ljava/lang/String;

.field public final p:Ljava/lang/String;

.field public final q:J

.field public final r:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lf9/t0;Lcom/honeyspace/sdk/source/ShortcutDataSource;Ljava/lang/String;)V
    .locals 1

    const-string v0, "shortcutDataSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "PREDICT_CONTENTS"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lg9/p;->k:Ljava/lang/String;

    iput-object p3, p0, Lg9/p;->l:Ljava/lang/String;

    iput-object p4, p0, Lg9/p;->m:Lf9/t0;

    iput-object p5, p0, Lg9/p;->n:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object p6, p0, Lg9/p;->o:Ljava/lang/String;

    const-string p1, "PredictEngineShortCut"

    iput-object p1, p0, Lg9/p;->p:Ljava/lang/String;

    const-wide/16 p1, 0x1388

    iput-wide p1, p0, Lg9/p;->q:J

    const/4 p1, 0x5

    iput p1, p0, Lg9/p;->r:I

    return-void
.end method

.method public static final j(Lg9/p;)Ljava/util/ArrayList;
    .locals 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lg9/p;->n:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iget-object v2, p0, Lg9/p;->k:Ljava/lang/String;

    sget-object v3, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v3

    iget-object v4, p0, Lg9/p;->o:Ljava/lang/String;

    const/16 v5, 0x9

    invoke-interface {v1, v2, v3, v5, v4}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getShortcutList(Ljava/lang/String;Landroid/os/UserHandle;ILjava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ShortcutInfo;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    iget v4, p0, Lg9/p;->r:I

    if-ge v3, v4, :cond_1

    invoke-virtual {v2}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Landroid/content/pm/ShortcutInfo;->getShortLabel()Ljava/lang/CharSequence;

    move-result-object v3

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Landroid/content/pm/ShortcutInfo;->getLongLabel()Ljava/lang/CharSequence;

    move-result-object v3

    :goto_1
    new-instance v4, Lc9/c;

    invoke-direct {v4}, Lc9/c;-><init>()V

    const-string v5, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v3, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v4, v3}, Lc9/i0;->i(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Lc9/c;->l(Landroid/content/pm/ShortcutInfo;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "error : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lg9/p;->p:Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of p1, p2, Lg9/n;

    if-eqz p1, :cond_0

    move-object p1, p2

    check-cast p1, Lg9/n;

    iget v0, p1, Lg9/n;->j:I

    const/high16 v1, -0x80000000

    and-int v2, v0, v1

    if-eqz v2, :cond_0

    sub-int/2addr v0, v1

    iput v0, p1, Lg9/n;->j:I

    goto :goto_0

    :cond_0
    new-instance p1, Lg9/n;

    invoke-direct {p1, p0, p2}, Lg9/n;-><init>(Lg9/p;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, p1, Lg9/n;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p1, Lg9/n;->j:I

    const-string v2, "PREDICT_CONTENTS"

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v3, :cond_1

    iget-object p0, p1, Lg9/n;->e:Lg9/p;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lg9/p;->m:Lf9/t0;

    invoke-virtual {p2}, Lf9/t0;->d()Z

    move-result p2

    if-nez p2, :cond_3

    new-instance p1, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, v2, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_3
    new-instance p2, Lg9/o;

    const/4 v1, 0x0

    invoke-direct {p2, p0, v1}, Lg9/o;-><init>(Lg9/p;Lkotlin/coroutines/Continuation;)V

    iput-object p0, p1, Lg9/n;->e:Lg9/p;

    iput v3, p1, Lg9/n;->j:I

    iget-wide v3, p0, Lg9/p;->q:J

    invoke-static {v3, v4, p2, p1}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull(JLum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    check-cast p2, Lc9/w0;

    if-nez p2, :cond_5

    new-instance p2, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p2, v2, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    invoke-static {p2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
