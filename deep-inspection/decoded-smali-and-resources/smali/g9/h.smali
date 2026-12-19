.class public final Lg9/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf9/g0;


# instance fields
.field public final synthetic a:Lkotlinx/coroutines/channels/ProducerScope;

.field public final synthetic b:Lg9/l;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/channels/ProducerScope;Lg9/l;)V
    .locals 0

    iput-object p1, p0, Lg9/h;->a:Lkotlinx/coroutines/channels/ProducerScope;

    iput-object p2, p0, Lg9/h;->b:Lg9/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onRecommendationComplete(Lcom/netflix/partner/NetflixPartnerRecoResults;)V
    .locals 9

    const/4 v0, 0x1

    iget-object v1, p0, Lg9/h;->a:Lkotlinx/coroutines/channels/ProducerScope;

    if-eqz p1, :cond_2

    new-instance v2, Lc9/w0;

    iget-object p0, p0, Lg9/h;->b:Lg9/l;

    iget-object v3, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string v4, "PREDICT_CONTENTS"

    invoke-direct {v2, v4, v3}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lc9/w0;->o(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/netflix/partner/NetflixPartnerRecoResults;->videoList:Ljava/util/ArrayList;

    const-string v3, "recommendVideos.videoList"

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

    iget-object v5, p0, Lg9/l;->m:Ljava/lang/String;

    if-eqz v4, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/netflix/partner/PartnerRecoObj;

    new-instance v6, Lc9/t;

    invoke-direct {v6}, Lc9/t;-><init>()V

    iget-object v7, v4, Lcom/netflix/partner/PartnerRecoObj;->title:Ljava/lang/String;

    const-string v8, "it.title"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v7, v6, Lc9/i0;->a:Ljava/lang/String;

    iget-object v7, v4, Lcom/netflix/partner/PartnerRecoObj;->boxartImageUrl:Ljava/lang/String;

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    iput-object v7, v6, Lc9/i0;->g:Landroid/net/Uri;

    iget-object v4, v4, Lcom/netflix/partner/PartnerRecoObj;->deeplinkUrl:Ljava/lang/String;

    const-string v7, "it.deeplinkUrl"

    invoke-static {v4, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Landroid/content/Intent;

    const-string v8, "android.intent.action.VIEW"

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v7, v8, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/16 v4, 0x20

    invoke-virtual {v7, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v4

    const v7, 0x10008000

    invoke-virtual {v4, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    iput-object v4, v6, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p0

    iput p0, v2, Lc9/w0;->d:I

    iget-object p0, v2, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v0

    if-eqz p1, :cond_1

    sget-object p1, Li9/c;->e:Li9/c;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "210"

    const-string v3, "count"

    invoke-virtual {p1, v0, v5, v3, p0}, Li9/c;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    invoke-interface {v1, v2}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/channels/ChannelResult;->box-impl(Ljava/lang/Object;)Lkotlinx/coroutines/channels/ChannelResult;

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    invoke-static {v1, p0, v0, p0}, Lkotlinx/coroutines/channels/SendChannel$DefaultImpls;->close$default(Lkotlinx/coroutines/channels/SendChannel;Ljava/lang/Throwable;ILjava/lang/Object;)Z

    :goto_1
    return-void
.end method

.method public final onSearchComplete(Lcom/netflix/partner/NetflixPartnerSearchResults;)V
    .locals 0

    return-void
.end method
