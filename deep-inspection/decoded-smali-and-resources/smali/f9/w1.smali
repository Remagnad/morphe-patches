.class public abstract Lf9/w1;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "artists"

    iput-object v0, p0, Lf9/w1;->a:Ljava/lang/String;

    const-string v0, "playlists"

    iput-object v0, p0, Lf9/w1;->b:Ljava/lang/String;

    const-string v0, "albums"

    iput-object v0, p0, Lf9/w1;->c:Ljava/lang/String;

    const-string v0, "tracks"

    iput-object v0, p0, Lf9/w1;->d:Ljava/lang/String;

    const-string v0, "shows"

    iput-object v0, p0, Lf9/w1;->e:Ljava/lang/String;

    const-string v0, "episodes"

    iput-object v0, p0, Lf9/w1;->f:Ljava/lang/String;

    const-string v0, "items"

    iput-object v0, p0, Lf9/w1;->g:Ljava/lang/String;

    const-string v0, "com.spotify.music"

    iput-object v0, p0, Lf9/w1;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "spotify:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object p0, p0, Lf9/w1;->h:Ljava/lang/String;

    invoke-virtual {p2, p0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const-string p1, "android-app://com.samsung.android.app.galaxyfinder"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string p2, "android.intent.extra.REFERRER"

    invoke-virtual {p0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p0

    const-string p1, "Intent(Intent.ACTION_VIE\u2026erPackage\")\n            )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public abstract b(Lorg/json/JSONObject;)Ljava/lang/String;
.end method

.method public c(Lorg/json/JSONObject;)Landroid/net/Uri;
    .locals 1

    const-string p0, "images"

    :try_start_0
    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const-string p1, "{\n            jsonObject\u2026tJSONArray(key)\n        }"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "image"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "url"

    :try_start_1
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    :cond_0
    move-object p0, v0

    :goto_1
    if-eqz p0, :cond_1

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public abstract d(Landroid/content/res/Resources;)Ljava/lang/String;
.end method

.method public final e(Lorg/json/JSONObject;Landroid/content/res/Resources;)Ljava/util/ArrayList;
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v1, p0

    check-cast v1, Lf9/v1;

    iget v2, v1, Lf9/v1;->i:I

    const-string v3, "jsonObject.getJSONObject\u2026ISTS).getJSONArray(ITEMS)"

    iget-object v4, v1, Lf9/w1;->g:Ljava/lang/String;

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v1, v1, Lf9/w1;->e:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v1, "jsonObject.getJSONObject\u2026ASTS).getJSONArray(ITEMS)"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_1
    iget-object v1, v1, Lf9/w1;->b:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_2
    iget-object v1, v1, Lf9/w1;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v1, "jsonObject.getJSONObject\u2026ODES).getJSONArray(ITEMS)"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_3
    iget-object v1, v1, Lf9/w1;->a:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :pswitch_4
    iget-object v1, v1, Lf9/w1;->c:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v1, "jsonObject.getJSONObject\u2026BUMS).getJSONArray(ITEMS)"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :goto_0
    iget-object v1, v1, Lf9/w1;->d:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const-string v1, "jsonObject.getJSONObject\u2026ONGS).getJSONArray(ITEMS)"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v1, :cond_1

    new-instance v3, Lc9/b0;

    invoke-direct {v3}, Lc9/b0;-><init>()V

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "json"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "name"
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    const/4 v5, 0x0

    :goto_3
    const-string v6, ""

    if-nez v5, :cond_0

    move-object v5, v6

    :cond_0
    :try_start_2
    iput-object v5, v3, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lf9/w1;->b(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lc9/i0;->b:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lf9/w1;->c(Lorg/json/JSONObject;)Landroid/net/Uri;

    move-result-object v5

    iput-object v5, v3, Lc9/i0;->g:Landroid/net/Uri;

    invoke-virtual {p0, p2}, Lf9/w1;->d(Landroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lc9/i0;->f:Ljava/lang/String;

    move-object v5, p0

    check-cast v5, Lf9/v1;

    iget v5, v5, Lf9/v1;->i:I

    packed-switch v5, :pswitch_data_1

    const-string v5, "track"

    goto :goto_4

    :pswitch_5
    const-string v5, "show"

    goto :goto_4

    :pswitch_6
    const-string v5, "playlist"

    goto :goto_4

    :pswitch_7
    const-string v5, "episode"

    goto :goto_4

    :pswitch_8
    const-string v5, "artist"

    goto :goto_4

    :pswitch_9
    const-string v5, "album"
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    :goto_4
    :try_start_3
    const-string v7, "id"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "{\n            jsonObject.getString(\"id\")\n        }"

    invoke-static {v4, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1

    move-object v6, v4

    :catch_1
    :try_start_4
    invoke-virtual {p0, v5, v6}, Lf9/w1;->a(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    iput-object v4, v3, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :catch_2
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    const-string p1, "parseSubCategory: json error "

    const-string p2, "SongCategory"

    invoke-static {p1, p0, p2}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method
