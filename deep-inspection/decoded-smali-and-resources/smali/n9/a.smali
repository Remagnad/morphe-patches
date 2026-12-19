.class public final Ln9/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lcom/honeyspace/search/provider/ContentSearchProvider;

.field public final synthetic h:Ljava/lang/String;

.field public final synthetic i:Ljava/util/concurrent/CountDownLatch;

.field public final synthetic j:Lkotlin/jvm/internal/z;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/provider/ContentSearchProvider;Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;Lkotlin/jvm/internal/z;)V
    .locals 0

    iput-object p1, p0, Ln9/a;->e:Lcom/honeyspace/search/provider/ContentSearchProvider;

    iput-object p2, p0, Ln9/a;->h:Ljava/lang/String;

    iput-object p3, p0, Ln9/a;->i:Ljava/util/concurrent/CountDownLatch;

    iput-object p4, p0, Ln9/a;->j:Lkotlin/jvm/internal/z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    check-cast p1, Lc9/w0;

    instance-of p2, p1, Lc9/v0;

    iget-object v0, p0, Ln9/a;->e:Lcom/honeyspace/search/provider/ContentSearchProvider;

    if-nez p2, :cond_e

    iget-object p2, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {v0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object p1, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    const-string v1, "cpName"

    iget-object v2, p0, Ln9/a;->h:Ljava/lang/String;

    invoke-static {v2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "contents"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v3, -0x77221946

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v1, v3, :cond_6

    const p2, 0x62f8eb3

    if-eq v1, p2, :cond_2

    const p2, 0x6dd99392

    if-eq v1, p2, :cond_1

    goto/16 :goto_3

    :cond_1
    const-string p2, "netflix"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto/16 :goto_3

    :cond_2
    const-string p2, "melon"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    goto/16 :goto_3

    :cond_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lc9/i0;

    instance-of v1, v1, Lc9/d0;

    xor-int/2addr v1, v5

    if-eqz v1, :cond_4

    goto :goto_0

    :cond_5
    move-object p2, v4

    :goto_0
    check-cast p2, Lc9/i0;

    goto :goto_4

    :cond_6
    const-string v1, "spotify"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lc9/i0;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f130253

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "context.resources.getStr\u2026ng.search_category_songs)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v7, v3, Lc9/d0;

    if-eqz v7, :cond_9

    invoke-virtual {v3}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    move v3, v5

    goto :goto_1

    :cond_9
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_8

    goto :goto_2

    :cond_a
    move-object v2, v4

    :goto_2
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p2

    add-int/2addr p2, v5

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p2, v1, :cond_b

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object p2, p1

    check-cast p2, Lc9/i0;

    goto :goto_4

    :cond_b
    :goto_3
    move-object p2, v4

    :goto_4
    if-eqz p2, :cond_d

    iget-object p1, p2, Lc9/i0;->i:Landroid/content/Intent;

    if-eqz p1, :cond_c

    invoke-virtual {p1, v5}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v4

    :cond_c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "view intent : "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ContentSearchProvider"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Ln9/a;->j:Lkotlin/jvm/internal/z;

    iget-object v1, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v1, Landroid/os/Bundle;

    const-string v2, "title"

    invoke-virtual {p2}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, v2, p2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p1, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p1, Landroid/os/Bundle;

    const-string p2, "intent"

    invoke-virtual {p1, p2, v4}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object p1, v0, Lcom/honeyspace/search/provider/ContentSearchProvider;->e:Ljava/lang/String;

    const-string p2, "returned valid result"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    :cond_e
    :goto_5
    iget-object p1, v0, Lcom/honeyspace/search/provider/ContentSearchProvider;->e:Ljava/lang/String;

    const-string p2, "invalid result"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    iget-object p0, p0, Ln9/a;->i:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
