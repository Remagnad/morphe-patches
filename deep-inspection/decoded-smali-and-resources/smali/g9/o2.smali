.class public final Lg9/o2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf9/g0;


# instance fields
.field public final synthetic a:Lkotlinx/coroutines/channels/ProducerScope;

.field public final synthetic b:Lg9/q2;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/channels/ProducerScope;Lg9/q2;)V
    .locals 0

    iput-object p1, p0, Lg9/o2;->a:Lkotlinx/coroutines/channels/ProducerScope;

    iput-object p2, p0, Lg9/o2;->b:Lg9/q2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onRecommendationComplete(Lcom/netflix/partner/NetflixPartnerRecoResults;)V
    .locals 0

    return-void
.end method

.method public final onSearchComplete(Lcom/netflix/partner/NetflixPartnerSearchResults;)V
    .locals 10

    const/4 v0, 0x1

    iget-object v1, p0, Lg9/o2;->a:Lkotlinx/coroutines/channels/ProducerScope;

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    iget v3, p1, Lcom/netflix/partner/NetflixPartnerSearchResults;->status:I

    if-eqz v3, :cond_0

    invoke-static {v1, v2, v0, v2}, Lkotlinx/coroutines/channels/SendChannel$DefaultImpls;->close$default(Lkotlinx/coroutines/channels/SendChannel;Ljava/lang/Throwable;ILjava/lang/Object;)Z

    return-void

    :cond_0
    new-instance v0, Lc9/w0;

    iget-object p0, p0, Lg9/o2;->b:Lg9/q2;

    iget-object v2, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string v3, "com.netflix.mediaclient"

    invoke-direct {v0, v3, v2}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lg9/q2;->m:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lc9/w0;->n(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/netflix/partner/NetflixPartnerSearchResults;->videoList:Ljava/util/ArrayList;

    const-string v3, "searchVideos.videoList"

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0x20

    const-string v6, "android.intent.action.VIEW"

    if-eqz v4, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/netflix/partner/PartnerVideoObj;

    new-instance v7, Lc9/t;

    invoke-direct {v7}, Lc9/t;-><init>()V

    iget-object v8, v4, Lcom/netflix/partner/PartnerVideoObj;->title:Ljava/lang/String;

    const-string v9, "it.title"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v8, v7, Lc9/i0;->a:Ljava/lang/String;

    iget-object v8, v4, Lcom/netflix/partner/PartnerVideoObj;->boxartImageUrl:Ljava/lang/String;

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    iput-object v8, v7, Lc9/i0;->g:Landroid/net/Uri;

    iget-object v4, v4, Lcom/netflix/partner/PartnerVideoObj;->deeplinkUrl:Ljava/lang/String;

    const-string v8, "it.deeplinkUrl"

    invoke-static {v4, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v8, Landroid/content/Intent;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v8, v6, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v8, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    iput-object v4, v7, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, v0, Lc9/w0;->d:I

    iget-object p1, v0, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://www.netflix.com/search/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p1, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const p0, 0x10008000

    invoke-virtual {p1, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iput-object v2, v0, Lc9/w0;->f:Ljava/lang/String;

    const-string p0, "source"

    const-string v2, "sFinder"

    invoke-virtual {p1, p0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iput-object p1, v0, Lc9/w0;->k:Landroid/content/Intent;

    invoke-interface {v1, v0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/channels/ChannelResult;->box-impl(Ljava/lang/Object;)Lkotlinx/coroutines/channels/ChannelResult;

    goto :goto_1

    :cond_2
    invoke-static {v1, v2, v0, v2}, Lkotlinx/coroutines/channels/SendChannel$DefaultImpls;->close$default(Lkotlinx/coroutines/channels/SendChannel;Ljava/lang/Throwable;ILjava/lang/Object;)Z

    :goto_1
    return-void
.end method
