.class public final Lbh/d;
.super Lf/i0;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/os/ParcelFileDescriptor;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lf/i0;-><init>(Landroid/os/ParcelFileDescriptor;I)V

    return-void
.end method


# virtual methods
.method public final l()Ljava/util/ArrayList;
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    iget-object v1, p0, Lf/i0;->b:Ljava/lang/Object;

    check-cast v1, Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lf/i0;->b:Ljava/lang/Object;

    check-cast v1, Landroid/util/JsonReader;

    invoke-static {v1}, Lk9/c;->W0(Landroid/util/JsonReader;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "timestamp"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    const-string v5, "record"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_0

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    :goto_1
    new-instance v5, Lqh/a;

    new-instance v7, Lqh/a;

    invoke-direct {v7, v2, v3, v4}, Lqh/a;-><init>(Ljava/lang/String;J)V

    new-instance v2, Landroid/support/v4/media/n;

    invoke-static {v1}, Lf/i0;->h(Lorg/json/JSONObject;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v2, v1, v6}, Landroid/support/v4/media/n;-><init>(Ljava/util/ArrayList;Lorg/json/JSONObject;)V

    invoke-direct {v5, v7, v2}, Lqh/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getRecordDataSetList "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "d"

    invoke-static {v2, v1}, Lch/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method
