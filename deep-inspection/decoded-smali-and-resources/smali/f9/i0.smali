.class public final Lf9/i0;
.super Lcom/netflix/partner/INetflixPartnerCallback$Stub;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lf9/l0;


# direct methods
.method public constructor <init>(Lf9/l0;)V
    .locals 0

    iput-object p1, p0, Lf9/i0;->e:Lf9/l0;

    invoke-direct {p0}, Lcom/netflix/partner/INetflixPartnerCallback$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public final onRecommendationComplete(Lcom/netflix/partner/NetflixPartnerRecoResults;)V
    .locals 5

    iget-object p0, p0, Lf9/i0;->e:Lf9/l0;

    if-eqz p1, :cond_0

    iget-object v0, p1, Lcom/netflix/partner/NetflixPartnerRecoResults;->videoList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    iput-object p1, p0, Lf9/l0;->i:Lcom/netflix/partner/NetflixPartnerRecoResults;

    :cond_0
    iget-object v0, p0, Lf9/l0;->b:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    iget v2, p1, Lcom/netflix/partner/NetflixPartnerRecoResults;->status:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    :cond_1
    move-object v2, v1

    :goto_0
    if-eqz p1, :cond_2

    iget-object v3, p1, Lcom/netflix/partner/NetflixPartnerRecoResults;->videoList:Ljava/util/ArrayList;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onRecommendationComplete status: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lf9/l0;->f:Lf9/g0;

    if-eqz p0, :cond_3

    invoke-interface {p0, p1}, Lf9/g0;->onRecommendationComplete(Lcom/netflix/partner/NetflixPartnerRecoResults;)V

    :cond_3
    return-void
.end method

.method public final onSearchComplete(Lcom/netflix/partner/NetflixPartnerSearchResults;)V
    .locals 5

    iget-object p0, p0, Lf9/i0;->e:Lf9/l0;

    iget-object v0, p0, Lf9/l0;->b:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    iget v2, p1, Lcom/netflix/partner/NetflixPartnerSearchResults;->status:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz p1, :cond_1

    iget-object v3, p1, Lcom/netflix/partner/NetflixPartnerSearchResults;->videoList:Ljava/util/ArrayList;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onSearchComplete status: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lf9/l0;->f:Lf9/g0;

    if-eqz p0, :cond_2

    invoke-interface {p0, p1}, Lf9/g0;->onSearchComplete(Lcom/netflix/partner/NetflixPartnerSearchResults;)V

    :cond_2
    return-void
.end method
