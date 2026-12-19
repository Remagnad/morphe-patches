.class public final Lc9/k0;
.super Lc9/j0;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/String;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;

.field public final m:Ljava/lang/String;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .locals 5

    iput p1, p0, Lc9/k0;->e:I

    const/4 v0, 0x1

    const-string v1, "icon"

    const-string v2, "contactName"

    const-string v3, "phoneNumber"

    const-string v4, "ObjectId"

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    invoke-direct {p0}, Lc9/j0;-><init>()V

    iput-object v4, p0, Lc9/k0;->h:Ljava/lang/String;

    iput-object v2, p0, Lc9/k0;->i:Ljava/lang/String;

    iput-object v3, p0, Lc9/k0;->j:Ljava/lang/String;

    const-string p1, "email"

    iput-object p1, p0, Lc9/k0;->k:Ljava/lang/String;

    const-string p1, "extensions"

    iput-object p1, p0, Lc9/k0;->l:Ljava/lang/String;

    const-string p1, "photoImage"

    iput-object p1, p0, Lc9/k0;->m:Ljava/lang/String;

    const-string p1, "photoIcon"

    iput-object p1, p0, Lc9/k0;->n:Ljava/lang/String;

    const-string p1, "ObjectActions"

    iput-object p1, p0, Lc9/k0;->o:Ljava/lang/String;

    return-void

    :cond_0
    invoke-direct {p0}, Lc9/j0;-><init>()V

    iput-object v4, p0, Lc9/k0;->h:Ljava/lang/String;

    iput-object v1, p0, Lc9/k0;->i:Ljava/lang/String;

    const-string p1, "iconTintColor"

    iput-object p1, p0, Lc9/k0;->j:Ljava/lang/String;

    const-string p1, "description"

    iput-object p1, p0, Lc9/k0;->k:Ljava/lang/String;

    const-string p1, "menuName"

    iput-object p1, p0, Lc9/k0;->l:Ljava/lang/String;

    const-string p1, "menuPath"

    iput-object p1, p0, Lc9/k0;->m:Ljava/lang/String;

    const-string p1, "-1"

    iput-object p1, p0, Lc9/k0;->n:Ljava/lang/String;

    const-string p1, "commandUri"

    iput-object p1, p0, Lc9/k0;->o:Ljava/lang/String;

    return-void

    :cond_1
    invoke-direct {p0}, Lc9/j0;-><init>()V

    iput-object v4, p0, Lc9/k0;->h:Ljava/lang/String;

    iput-object v3, p0, Lc9/k0;->i:Ljava/lang/String;

    const-string p1, "date"

    iput-object p1, p0, Lc9/k0;->j:Ljava/lang/String;

    const-string p1, "type"

    iput-object p1, p0, Lc9/k0;->k:Ljava/lang/String;

    const-string p1, "body"

    iput-object p1, p0, Lc9/k0;->l:Ljava/lang/String;

    iput-object v2, p0, Lc9/k0;->m:Ljava/lang/String;

    iput-object v1, p0, Lc9/k0;->n:Ljava/lang/String;

    const-string p1, "tagIcon"

    iput-object p1, p0, Lc9/k0;->o:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b(Lorg/json/JSONObject;)Lc9/d;
    .locals 13

    iget v0, p0, Lc9/k0;->e:I

    const-string v1, "jsonObject.getString(JSON_NAME_PHONE_NUMBER)"

    const-string v2, "jsonObject.getString(JSON_NAME_CONTACT_NAME)"

    iget-object v3, p0, Lc9/k0;->n:Ljava/lang/String;

    const v4, 0x10008000

    const-string v5, "Fail to parse: "

    iget-object v6, p0, Lc9/k0;->h:Ljava/lang/String;

    iget-object v7, p0, Lc9/k0;->i:Ljava/lang/String;

    iget-object v8, p0, Lc9/k0;->j:Ljava/lang/String;

    iget-object v9, p0, Lc9/k0;->k:Ljava/lang/String;

    iget-object v10, p0, Lc9/k0;->l:Ljava/lang/String;

    iget-object v11, p0, Lc9/k0;->m:Ljava/lang/String;

    iget-object v12, p0, Lc9/k0;->o:Ljava/lang/String;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    new-instance v0, Lc9/q;

    invoke-direct {v0}, Lc9/q;-><init>()V

    :try_start_0
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    invoke-virtual {p1, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {p1, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v0, Lc9/i0;->a:Ljava/lang/String;

    :cond_0
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iput-object v2, v0, Lc9/i0;->g:Landroid/net/Uri;

    :cond_1
    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Lc9/q;->n:Ljava/lang/String;

    :cond_2
    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lc9/q;->o:J

    :cond_3
    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jsonObject.getString(JSON_NAME_TYPE)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_4
    invoke-virtual {p1, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jsonObject.getString(JSON_NAME_BODY)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lc9/q;->p:Ljava/lang/String;

    :cond_5
    invoke-virtual {p1, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p1, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, v0, Lc9/q;->q:Landroid/net/Uri;

    goto :goto_0

    :cond_6
    const-string v1, ""

    iput-object v1, v0, Lc9/q;->n:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0, p1}, Lc9/j0;->a(Lorg/json/JSONObject;)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, v0, Lc9/i0;->i:Landroid/content/Intent;

    if-eqz p1, :cond_7

    invoke-virtual {p1, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-object v0

    :pswitch_1
    new-instance v0, Lc9/h;

    invoke-direct {v0}, Lc9/h;-><init>()V

    :try_start_1
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v0, Lc9/i0;->a:Ljava/lang/String;

    :cond_8
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iput-object v2, v0, Lc9/i0;->g:Landroid/net/Uri;

    :cond_9
    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v0, Lc9/h;->n:Ljava/lang/String;

    :cond_a
    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jsonObject.getString(JSON_NAME_EMAIL)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lc9/h;->o:Ljava/lang/String;

    :cond_b
    invoke-virtual {p1, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-virtual {p1, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jsonObject.getString(JSON_NAME_EXTENSIONS)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lc9/h;->p:Ljava/lang/String;

    :cond_c
    invoke-virtual {p1, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {p1, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    :cond_d
    invoke-virtual {p0, p1}, Lc9/j0;->a(Lorg/json/JSONObject;)Landroid/content/Intent;

    move-result-object v1

    iput-object v1, v0, Lc9/i0;->i:Landroid/content/Intent;

    if-eqz v1, :cond_e

    invoke-virtual {v1, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_e
    invoke-virtual {p1, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {p1, v12}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_2
    if-ge v3, v1, :cond_11

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "label"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "intent_str"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v7

    const-string v8, "decode(intentStr, 0)"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v8

    array-length v9, v7

    invoke-virtual {v8, v7, v2, v9}, Landroid/os/Parcel;->unmarshall([BII)V

    invoke-virtual {v8, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v7, v8}, Landroid/content/Intent;->readFromParcel(Landroid/os/Parcel;)V

    invoke-virtual {v8}, Landroid/os/Parcel;->recycle()V

    const-string v8, "icon_uri"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "action.getString(\"icon_uri\")"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    const-string v9, "parse(this)"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "content_description"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v9, "title"

    invoke-static {v6, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_f

    const/4 v9, 0x1

    goto :goto_3

    :cond_f
    move v9, v2

    :goto_3
    if-eqz v9, :cond_10

    iget-object v9, v0, Lc9/h;->q:Ljava/util/ArrayList;

    new-instance v10, Lc9/a;

    invoke-direct {v10}, Lc9/a;-><init>()V

    iput-object v6, v10, Lc9/a;->a:Ljava/lang/String;

    iput-object v7, v10, Lc9/a;->d:Landroid/content/Intent;

    iput-object v8, v10, Lc9/a;->b:Landroid/net/Uri;

    const-string v6, "contentDescription"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v4, v10, Lc9/a;->c:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    :cond_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :catch_1
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_11
    return-object v0

    :goto_4
    new-instance v0, Lc9/p;

    invoke-direct {v0}, Lc9/p;-><init>()V

    :try_start_2
    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_5

    :cond_12
    const/4 v1, 0x0

    :goto_5
    iput-object v1, v0, Lc9/i0;->g:Landroid/net/Uri;

    if-eqz v1, :cond_13

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    :cond_13
    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jsonObject.getString(JSON_NAME_DESCRIPTION)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lc9/i0;->b:Ljava/lang/String;

    :cond_14
    invoke-virtual {p1, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {p1, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jsonObject.getString(JSON_NAME_MENU_NAME)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lc9/i0;->a:Ljava/lang/String;

    :cond_15
    invoke-virtual {p1, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {p1, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jsonObject.getString(JSON_NAME_MENU_PATH)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lc9/i0;->f:Ljava/lang/String;

    :cond_16
    invoke-virtual {p1, v12}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {p1, v12}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jsonObject.getString(JSON_NAME_COMMAND_URI)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lc9/i0;->j:Ljava/lang/String;

    :cond_17
    invoke-virtual {p0, p1}, Lc9/j0;->a(Lorg/json/JSONObject;)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, v0, Lc9/i0;->i:Landroid/content/Intent;

    if-eqz p1, :cond_18

    invoke-virtual {p1, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_6

    :catch_2
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_18
    :goto_6
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
