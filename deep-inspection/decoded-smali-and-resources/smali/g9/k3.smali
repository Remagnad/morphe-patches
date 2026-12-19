.class public final Lg9/k3;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Ljava/lang/String;

.field public final l:I

.field public final m:J

.field public final n:Ljava/lang/String;

.field public final o:Ljava/lang/String;

.field public final p:Ljava/lang/String;

.field public final q:Ljava/lang/String;

.field public final r:Ljava/lang/String;

.field public final s:Ljava/lang/String;

.field public final t:Ljava/lang/String;

.field public final u:Ljava/lang/String;

.field public final v:Ljava/lang/String;

.field public final w:Ljava/lang/String;

.field public final x:Ljava/lang/String;

.field public final y:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    const-string v0, "com.google.android.youtube/"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "SearchEngineYoutube"

    iput-object p1, p0, Lg9/k3;->k:Ljava/lang/String;

    const/16 p1, 0x2328

    iput p1, p0, Lg9/k3;->l:I

    const-wide/16 v0, 0x14

    iput-wide v0, p0, Lg9/k3;->m:J

    const-string p1, "com.google.android.youtube"

    iput-object p1, p0, Lg9/k3;->n:Ljava/lang/String;

    const-string p1, "id,snippet"

    iput-object p1, p0, Lg9/k3;->o:Ljava/lang/String;

    const-string p1, "video"

    iput-object p1, p0, Lg9/k3;->p:Ljava/lang/String;

    const-string p1, "snippet,id,statistics,contentDetails"

    iput-object p1, p0, Lg9/k3;->q:Ljava/lang/String;

    :try_start_0
    const-string p1, "QUl6YVN5Q3YxX29kTlhPUzFLVkt3WDlTQ0tZeUxDM3R2MV8xa3JR"

    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    const-string v0, "decode(\n                \u2026NO_WRAP\n                )"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ldn/a;->a:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, Lg9/k3;->r:Ljava/lang/String;

    const-string p1, "utm_medium"

    iput-object p1, p0, Lg9/k3;->s:Ljava/lang/String;

    const-string p1, "utm_source"

    iput-object p1, p0, Lg9/k3;->t:Ljava/lang/String;

    const-string p1, "thumbnail"

    iput-object p1, p0, Lg9/k3;->u:Ljava/lang/String;

    const-string p1, "link_search_in_app"

    iput-object p1, p0, Lg9/k3;->v:Ljava/lang/String;

    const-string p1, "com.samsung.android.app.galaxyfinder"

    iput-object p1, p0, Lg9/k3;->w:Ljava/lang/String;

    const-string p1, "utm_campaign"

    iput-object p1, p0, Lg9/k3;->x:Ljava/lang/String;

    const-string p1, "sfinder"

    iput-object p1, p0, Lg9/k3;->y:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lg9/v;->d()Z

    move-result v1

    const-string v2, "com.google.android.youtube/"

    if-nez v1, :cond_0

    new-instance v1, Lc9/v0;

    iget-object v0, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    new-instance v1, Lc9/w0;

    iget-object v3, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v0, Lg9/k3;->n:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lc9/w0;->n(Ljava/lang/String;)V

    iget-object v3, v0, Lg9/f0;->h:Ljava/lang/String;

    iget-object v4, v0, Lg9/k3;->r:Ljava/lang/String;

    sget-object v5, Lnm/o;->e:Lnm/o;

    :try_start_0
    new-instance v9, Lcom/google/api/services/youtube/YouTube$Builder;

    new-instance v10, Lcom/google/api/client/http/javanet/NetHttpTransport;

    invoke-direct {v10}, Lcom/google/api/client/http/javanet/NetHttpTransport;-><init>()V

    invoke-static {}, Lcom/google/api/client/json/jackson2/JacksonFactory;->getDefaultInstance()Lcom/google/api/client/json/jackson2/JacksonFactory;

    move-result-object v11

    new-instance v12, Ln0/f;

    const/4 v13, 0x3

    invoke-direct {v12, v13, v0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    invoke-direct {v9, v10, v11, v12}, Lcom/google/api/services/youtube/YouTube$Builder;-><init>(Lcom/google/api/client/http/HttpTransport;Lcom/google/api/client/json/JsonFactory;Lcom/google/api/client/http/HttpRequestInitializer;)V

    invoke-virtual {v9}, Lcom/google/api/services/youtube/YouTube$Builder;->build()Lcom/google/api/services/youtube/YouTube;

    move-result-object v9

    invoke-virtual {v9}, Lcom/google/api/services/youtube/YouTube;->search()Lcom/google/api/services/youtube/YouTube$Search;

    move-result-object v10

    iget-object v11, v0, Lg9/k3;->o:Ljava/lang/String;

    invoke-virtual {v10, v11}, Lcom/google/api/services/youtube/YouTube$Search;->list(Ljava/lang/String;)Lcom/google/api/services/youtube/YouTube$Search$List;

    move-result-object v10

    invoke-virtual {v10, v4}, Lcom/google/api/services/youtube/YouTube$Search$List;->setKey(Ljava/lang/String;)Lcom/google/api/services/youtube/YouTube$Search$List;

    move-result-object v10

    iget-wide v11, v0, Lg9/k3;->m:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/google/api/services/youtube/YouTube$Search$List;->setMaxResults(Ljava/lang/Long;)Lcom/google/api/services/youtube/YouTube$Search$List;

    move-result-object v10

    invoke-virtual {v10, v3}, Lcom/google/api/services/youtube/YouTube$Search$List;->setQ(Ljava/lang/String;)Lcom/google/api/services/youtube/YouTube$Search$List;

    move-result-object v3

    iget-object v10, v0, Lg9/k3;->p:Ljava/lang/String;

    invoke-virtual {v3, v10}, Lcom/google/api/services/youtube/YouTube$Search$List;->setType(Ljava/lang/String;)Lcom/google/api/services/youtube/YouTube$Search$List;

    move-result-object v3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v10

    const-string v11, "getDefault().country"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "this as java.lang.String).toUpperCase(Locale.ROOT)"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v10}, Lcom/google/api/services/youtube/YouTube$Search$List;->setRegionCode(Ljava/lang/String;)Lcom/google/api/services/youtube/YouTube$Search$List;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/api/client/googleapis/services/AbstractGoogleClientRequest;->execute()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/api/services/youtube/model/SearchListResponse;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/google/api/services/youtube/model/SearchListResponse;->getItems()Ljava/util/List;

    move-result-object v10

    if-eqz v10, :cond_1

    const-string v11, ","

    const/4 v12, 0x0

    const/4 v13, 0x0

    sget-object v14, Lj8/j0;->y:Lj8/j0;

    const/16 v15, 0x1e

    invoke-static/range {v10 .. v15}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_2

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v10, 0x1

    :goto_2
    if-eqz v10, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v9}, Lcom/google/api/services/youtube/YouTube;->videos()Lcom/google/api/services/youtube/YouTube$Videos;

    move-result-object v9

    iget-object v10, v0, Lg9/k3;->q:Ljava/lang/String;

    invoke-virtual {v9, v10}, Lcom/google/api/services/youtube/YouTube$Videos;->list(Ljava/lang/String;)Lcom/google/api/services/youtube/YouTube$Videos$List;

    move-result-object v9

    invoke-virtual {v9, v4}, Lcom/google/api/services/youtube/YouTube$Videos$List;->setKey(Ljava/lang/String;)Lcom/google/api/services/youtube/YouTube$Videos$List;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/google/api/services/youtube/YouTube$Videos$List;->setId(Ljava/lang/String;)Lcom/google/api/services/youtube/YouTube$Videos$List;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/api/client/googleapis/services/AbstractGoogleClientRequest;->execute()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/api/services/youtube/model/VideoListResponse;

    invoke-virtual {v3}, Lcom/google/api/services/youtube/model/VideoListResponse;->getItems()Ljava/util/List;

    move-result-object v3

    const-string v4, "{\n                youtub\u2026ute().items\n            }"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v5, v3

    :catch_0
    :goto_3
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v5, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v3, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/google/api/services/youtube/model/Video;

    new-instance v10, Lg9/j3;

    invoke-direct {v10, v9}, Lg9/j3;-><init>(Lcom/google/api/services/youtube/model/Video;)V

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_5
    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v3, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    iget-object v9, v0, Lg9/k3;->y:Ljava/lang/String;

    iget-object v10, v0, Lg9/k3;->x:Ljava/lang/String;

    iget-object v11, v0, Lg9/k3;->s:Ljava/lang/String;

    iget-object v12, v0, Lg9/k3;->w:Ljava/lang/String;

    iget-object v13, v0, Lg9/k3;->t:Ljava/lang/String;

    const-string v14, "www.youtube.com"

    const-string v15, "https"

    const-string v8, "android.intent.action.VIEW"

    if-eqz v4, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg9/j3;

    new-instance v6, Lc9/h0;

    invoke-direct {v6}, Lc9/h0;-><init>()V

    iget-object v7, v4, Lg9/j3;->a:Lcom/google/api/services/youtube/model/Video;

    invoke-virtual {v7}, Lcom/google/api/services/youtube/model/Video;->getSnippet()Lcom/google/api/services/youtube/model/VideoSnippet;

    move-result-object v7

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Lcom/google/api/services/youtube/model/VideoSnippet;->getThumbnails()Lcom/google/api/services/youtube/model/ThumbnailDetails;

    move-result-object v7

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Lcom/google/api/services/youtube/model/ThumbnailDetails;->getMedium()Lcom/google/api/services/youtube/model/Thumbnail;

    move-result-object v7

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Lcom/google/api/services/youtube/model/Thumbnail;->getUrl()Ljava/lang/String;

    move-result-object v7

    goto :goto_6

    :cond_6
    const/4 v7, 0x0

    :goto_6
    const-string v16, ""

    if-nez v7, :cond_7

    move-object/from16 v7, v16

    :cond_7
    iput-object v7, v6, Lc9/h0;->m:Ljava/lang/String;

    iget-object v4, v4, Lg9/j3;->a:Lcom/google/api/services/youtube/model/Video;

    invoke-virtual {v4}, Lcom/google/api/services/youtube/model/Video;->getSnippet()Lcom/google/api/services/youtube/model/VideoSnippet;

    move-result-object v7

    if-eqz v7, :cond_8

    invoke-virtual {v7}, Lcom/google/api/services/youtube/model/VideoSnippet;->getTitle()Ljava/lang/String;

    move-result-object v7

    goto :goto_7

    :cond_8
    const/4 v7, 0x0

    :goto_7
    if-nez v7, :cond_9

    move-object/from16 v7, v16

    :cond_9
    iput-object v7, v6, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/google/api/services/youtube/model/Video;->getSnippet()Lcom/google/api/services/youtube/model/VideoSnippet;

    move-result-object v7

    if-eqz v7, :cond_a

    invoke-virtual {v7}, Lcom/google/api/services/youtube/model/VideoSnippet;->getChannelTitle()Ljava/lang/String;

    move-result-object v7

    goto :goto_8

    :cond_a
    const/4 v7, 0x0

    :goto_8
    if-nez v7, :cond_b

    move-object/from16 v7, v16

    :cond_b
    iput-object v7, v6, Lc9/h0;->n:Ljava/lang/String;

    const-wide/16 v17, 0x0

    :try_start_1
    invoke-virtual {v4}, Lcom/google/api/services/youtube/model/Video;->getContentDetails()Lcom/google/api/services/youtube/model/VideoContentDetails;

    move-result-object v7

    if-eqz v7, :cond_c

    invoke-virtual {v7}, Lcom/google/api/services/youtube/model/VideoContentDetails;->getDuration()Ljava/lang/String;

    move-result-object v7

    goto :goto_9

    :cond_c
    const/4 v7, 0x0

    :goto_9
    if-nez v7, :cond_d

    const-string v7, "0"

    :cond_d
    invoke-static {v7}, Ljava/time/Duration;->parse(Ljava/lang/CharSequence;)Ljava/time/Duration;

    move-result-object v7

    invoke-virtual {v7}, Ljava/time/Duration;->getSeconds()J

    move-result-wide v19
    :try_end_1
    .catch Ljava/time/DateTimeException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v7, v10

    move-wide/from16 v21, v19

    move-object/from16 v19, v3

    move-object v3, v9

    move-wide/from16 v9, v21

    goto :goto_a

    :catch_1
    iget-object v7, v0, Lg9/k3;->k:Ljava/lang/String;

    move-object/from16 v19, v3

    const-string v3, "duration convert fail"

    invoke-static {v7, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v3, v9

    move-object v7, v10

    move-wide/from16 v9, v17

    :goto_a
    iput-wide v9, v6, Lc9/h0;->o:J

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    move-object/from16 v20, v1

    const/4 v10, 0x1

    new-array v1, v10, [Ljava/lang/Object;

    invoke-virtual {v4}, Lcom/google/api/services/youtube/model/Video;->getStatistics()Lcom/google/api/services/youtube/model/VideoStatistics;

    move-result-object v10

    if-eqz v10, :cond_e

    invoke-virtual {v10}, Lcom/google/api/services/youtube/model/VideoStatistics;->getViewCount()Ljava/math/BigInteger;

    move-result-object v10

    if-eqz v10, :cond_e

    invoke-virtual {v10}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v17

    :cond_e
    invoke-static/range {v17 .. v18}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v10

    const/16 v17, 0x0

    aput-object v10, v1, v17

    const/4 v10, 0x1

    invoke-static {v1, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v10, "%,d"

    invoke-static {v9, v10, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v9, "format(locale, format, *args)"

    invoke-static {v1, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v6, Lc9/h0;->p:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/google/api/services/youtube/model/Video;->getId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_f

    move-object/from16 v1, v16

    :cond_f
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v8, 0x20

    invoke-virtual {v4, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const v8, 0x10008000

    invoke-virtual {v4, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v4, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v8, Landroid/net/Uri$Builder;

    invoke-direct {v8}, Landroid/net/Uri$Builder;-><init>()V

    invoke-virtual {v8, v15}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v8, v14}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-string v9, "watch"

    invoke-virtual {v8, v9}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-string v9, "v"

    invoke-virtual {v8, v9, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v8, v13, v12}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    iget-object v1, v0, Lg9/k3;->u:Ljava/lang/String;

    invoke-virtual {v8, v11, v1}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v8, v7, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v8}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    const-string v3, "Builder().apply {\n      \u2026MPAIGN)\n        }.build()"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iput-object v4, v6, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, v19

    move-object/from16 v1, v20

    goto/16 :goto_5

    :cond_10
    move-object/from16 v20, v1

    move-object v3, v9

    move-object v7, v10

    invoke-static {v5}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v4, v20

    iget-object v5, v4, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iput v1, v4, Lc9/w0;->d:I

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v2, v4, Lc9/w0;->f:Ljava/lang/String;

    iget-object v2, v0, Lg9/f0;->h:Ljava/lang/String;

    new-instance v5, Landroid/net/Uri$Builder;

    invoke-direct {v5}, Landroid/net/Uri$Builder;-><init>()V

    invoke-virtual {v5, v15}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v5, v14}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-string v6, "results"

    invoke-virtual {v5, v6}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-string v6, "search_query"

    invoke-virtual {v5, v6, v2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v5, v13, v12}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    iget-object v0, v0, Lg9/k3;->v:Ljava/lang/String;

    invoke-virtual {v5, v11, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v5, v7, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 v0, 0x4000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iput-object v1, v4, Lc9/w0;->k:Landroid/content/Intent;

    invoke-static {v4}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
