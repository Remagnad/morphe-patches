.class public final Lg9/x2;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final synthetic k:I

.field public final l:Ljava/lang/Object;

.field public final m:Ljava/lang/Object;

.field public final n:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lf9/c1;Ljava/lang/String;Landroid/content/ContentResolver;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lg9/x2;->k:I

    const-string v0, "keyword"

    .line 1
    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object v0, p1, Lf9/c1;->a:Ljava/lang/String;

    invoke-direct {p0, v0, p2}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iput-object p1, p0, Lg9/x2;->m:Ljava/lang/Object;

    .line 4
    iput-object p3, p0, Lg9/x2;->l:Ljava/lang/Object;

    const-string p1, "SearchEngineSearchableV1"

    .line 5
    iput-object p1, p0, Lg9/x2;->n:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/ContentResolver;Lf9/y;Lf9/t0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lg9/x2;->k:I

    const-string v0, "historyDataManager"

    .line 6
    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "PREDICT_KEYWORD"

    .line 7
    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    iput-object p2, p0, Lg9/x2;->l:Ljava/lang/Object;

    .line 9
    iput-object p3, p0, Lg9/x2;->m:Ljava/lang/Object;

    .line 10
    iput-object p4, p0, Lg9/x2;->n:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lf9/c2;)V
    .locals 2

    const/4 v0, 0x2

    iput v0, p0, Lg9/x2;->k:I

    const-string v1, "spotifySearchManager"

    .line 11
    invoke-static {p2, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "com.spotify.music/"

    .line 12
    invoke-direct {p0, v1, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    iput-object p2, p0, Lg9/x2;->l:Ljava/lang/Object;

    :try_start_0
    const-string p1, "NTY1MzBmZjU2N2ExNDg2NWEyNmUwNGU3MGUyM2M0OGU="

    .line 14
    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    const-string p2, "decode(\n                \u2026NO_WRAP\n                )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    new-instance p2, Ljava/lang/String;

    sget-object v0, Ldn/a;->a:Ljava/nio/charset/Charset;

    invoke-direct {p2, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p2, 0x0

    .line 16
    :goto_0
    iput-object p2, p0, Lg9/x2;->m:Ljava/lang/Object;

    const-string p1, "SearchEngineSpotify"

    .line 17
    iput-object p1, p0, Lg9/x2;->n:Ljava/lang/Object;

    return-void
.end method

.method public static k(Lc9/w0;Lorg/json/JSONObject;)V
    .locals 22

    const-string v1, "{\n            jsonObject.getString(key)\n        }"

    const-string v2, ""

    move-object/from16 v0, p0

    iget-object v3, v0, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const-string v0, "categories"

    move-object/from16 v5, p1

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v6, :cond_20

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v9, "category"

    invoke-static {v0, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "label"

    :try_start_0
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-object v9, v2

    :goto_1
    const-string v10, "totalCount"

    :try_start_1
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-object v10, v2

    :goto_2
    new-instance v11, Lc9/d0;

    invoke-direct {v11}, Lc9/d0;-><init>()V

    iput-object v9, v11, Lc9/i0;->a:Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    iput v9, v11, Lc9/i0;->e:I

    invoke-virtual {v11}, Lc9/i0;->f()Z

    move-result v9

    if-nez v9, :cond_0

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const-string v10, "items"

    :try_start_2
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v10, "{\n            jsonObject\u2026tJSONArray(key)\n        }"

    invoke-static {v0, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :goto_3
    move-object v10, v0

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v11

    const/4 v12, 0x0

    :goto_4
    if-ge v12, v11, :cond_1f

    invoke-virtual {v10, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v13, "ObjectType"

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_1

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_5

    :cond_1
    move-object v13, v2

    :goto_5
    const-string v14, "jsonObject.toString()"

    const-string v15, "jsonObject.getString(JSON_NAME_TITLE)"

    const-string v7, "title"

    move-object/from16 v16, v1

    const-string v1, "description"

    move-object/from16 v17, v2

    const-string v2, "icon"

    move-object/from16 p1, v5

    const-string v5, "Fail to parse: "

    if-eqz v13, :cond_1b

    invoke-virtual {v13}, Ljava/lang/String;->hashCode()I

    move-result v18

    move/from16 v19, v6

    const-string v6, "ObjectId"

    move-object/from16 v20, v10

    const-string v10, "date"

    move/from16 v21, v11

    sparse-switch v18, :sswitch_data_0

    goto/16 :goto_9

    :sswitch_0
    const-string v6, "Settings"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    goto/16 :goto_9

    :cond_2
    new-instance v1, Lc9/k0;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lc9/k0;-><init>(I)V

    invoke-virtual {v1, v0}, Lc9/k0;->b(Lorg/json/JSONObject;)Lc9/d;

    move-result-object v0

    goto/16 :goto_c

    :sswitch_1
    const-string v11, "Email"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    goto/16 :goto_9

    :cond_3
    new-instance v1, Lc9/l0;

    invoke-direct {v1}, Lc9/l0;-><init>()V

    const-string v2, "body"

    const-string v7, "subject"

    const-string v11, "sender"

    new-instance v13, Lc9/j;

    invoke-direct {v13}, Lc9/j;-><init>()V

    :try_start_3
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v11, "jsonObject.getString(JSON_NAME_SENDER)"

    invoke-static {v6, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v13, Lc9/i0;->b:Ljava/lang/String;

    :cond_4
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "jsonObject.getString(JSON_NAME_SUBJECT)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v13, Lc9/i0;->a:Ljava/lang/String;

    :cond_5
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v13, Lc9/j;->m:J

    :cond_6
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "jsonObject.getString(JSON_NAME_BODY)"

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v13, Lc9/i0;->c:Ljava/lang/String;

    :cond_7
    invoke-virtual {v1, v0}, Lc9/j0;->a(Lorg/json/JSONObject;)Landroid/content/Intent;

    move-result-object v0

    iput-object v0, v13, Lc9/i0;->i:Landroid/content/Intent;

    if-eqz v0, :cond_8

    const v2, 0x10008000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_6

    :catch_3
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_8
    :goto_6
    move-object v0, v13

    goto/16 :goto_c

    :sswitch_2
    const-string v6, "Apps"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    goto/16 :goto_9

    :cond_9
    new-instance v1, Lc9/l0;

    invoke-direct {v1}, Lc9/l0;-><init>()V

    const-string v6, "appName"

    new-instance v7, Lc9/p;

    invoke-direct {v7}, Lc9/p;-><init>()V

    :try_start_4
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v10, v7, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v10, "jsonObject.getString(JSON_NAME_APP_NAME)"

    invoke-static {v6, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v7, Lc9/i0;->a:Ljava/lang/String;

    :cond_a
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iput-object v2, v7, Lc9/i0;->g:Landroid/net/Uri;

    :cond_b
    invoke-virtual {v1, v0}, Lc9/j0;->a(Lorg/json/JSONObject;)Landroid/content/Intent;

    move-result-object v0

    iput-object v0, v7, Lc9/i0;->i:Landroid/content/Intent;

    if-eqz v0, :cond_c

    const v2, 0x10008000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_7

    :catch_4
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_c
    :goto_7
    move-object v0, v7

    goto/16 :goto_c

    :sswitch_3
    const-string v6, "Contacts"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    goto/16 :goto_9

    :cond_d
    new-instance v1, Lc9/k0;

    const/4 v11, 0x0

    invoke-direct {v1, v11}, Lc9/k0;-><init>(I)V

    invoke-virtual {v1, v0}, Lc9/k0;->b(Lorg/json/JSONObject;)Lc9/d;

    move-result-object v0

    goto/16 :goto_c

    :sswitch_4
    const-string v11, "MyFiles"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_e

    goto/16 :goto_9

    :cond_e
    new-instance v1, Lc9/l0;

    invoke-direct {v1}, Lc9/l0;-><init>()V

    const-string v7, "mimeType"

    const-string v11, "filePath"

    const-string v13, "fileSize"

    const-string v14, "fileName"

    new-instance v15, Lc9/s;

    invoke-direct {v15}, Lc9/s;-><init>()V

    :try_start_5
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-virtual {v0, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v14, "jsonObject.getString(JSON_NAME_FILE_NAME)"

    invoke-static {v6, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v15, Lc9/i0;->a:Ljava/lang/String;

    :cond_f
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_10

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iput-object v2, v15, Lc9/i0;->g:Landroid/net/Uri;

    :cond_10
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "jsonObject.getString(JSON_NAME_DATE)"

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v15, Lc9/s;->m:Ljava/lang/String;

    :cond_11
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    iput-wide v13, v15, Lc9/s;->n:J

    :cond_12
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "jsonObject.getString(JSON_NAME_FILE_PATH)"

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v15, Lc9/s;->o:Ljava/lang/String;

    :cond_13
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "jsonObject.getString(JSON_NAME_MIME_TYPE)"

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_14
    invoke-virtual {v1, v0}, Lc9/j0;->a(Lorg/json/JSONObject;)Landroid/content/Intent;

    move-result-object v0

    iput-object v0, v15, Lc9/i0;->i:Landroid/content/Intent;

    if-eqz v0, :cond_15

    const v2, 0x10008000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_8

    :catch_5
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_15
    :goto_8
    move-object v0, v15

    goto/16 :goto_c

    :sswitch_5
    const-string v6, "Message"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_16

    goto/16 :goto_9

    :cond_16
    new-instance v1, Lc9/k0;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lc9/k0;-><init>(I)V

    invoke-virtual {v1, v0}, Lc9/k0;->b(Lorg/json/JSONObject;)Lc9/d;

    move-result-object v0

    goto/16 :goto_c

    :sswitch_6
    const-string v6, "Members"

    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_17

    goto :goto_9

    :cond_17
    new-instance v6, Lc9/l0;

    invoke-direct {v6}, Lc9/l0;-><init>()V

    new-instance v10, Lc9/p;

    invoke-direct {v10}, Lc9/p;-><init>()V

    :try_start_6
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_18

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v7, v10, Lc9/i0;->a:Ljava/lang/String;

    :cond_18
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_19

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iput-object v2, v10, Lc9/i0;->g:Landroid/net/Uri;

    :cond_19
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jsonObject.getString(JSON_NAME_DESCRIPTION)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v10, Lc9/i0;->b:Ljava/lang/String;

    :cond_1a
    invoke-virtual {v6, v0}, Lc9/j0;->a(Lorg/json/JSONObject;)Landroid/content/Intent;

    move-result-object v0

    iput-object v0, v10, Lc9/i0;->i:Landroid/content/Intent;

    if-eqz v0, :cond_1e

    const v1, 0x10008000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_6

    goto/16 :goto_b

    :catch_6
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_b

    :cond_1b
    move/from16 v19, v6

    move-object/from16 v20, v10

    move/from16 v21, v11

    :goto_9
    new-instance v6, Lc9/j0;

    invoke-direct {v6}, Lc9/j0;-><init>()V

    new-instance v10, Lc9/d;

    invoke-direct {v10}, Lc9/d;-><init>()V

    :try_start_7
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v11, v10, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lc9/j0;->a(Lorg/json/JSONObject;)Landroid/content/Intent;

    move-result-object v11

    iput-object v11, v10, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1c

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v7, v10, Lc9/i0;->a:Ljava/lang/String;

    :cond_1c
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1d

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v7, "jsonObject.getString(\n  \u2026                        )"

    invoke-static {v1, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_a

    :cond_1d
    move-object/from16 v1, v17

    :goto_a
    iput-object v1, v10, Lc9/i0;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, v10, Lc9/i0;->g:Landroid/net/Uri;
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_b

    :catch_7
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1e
    :goto_b
    move-object v0, v10

    :goto_c
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v5, p1

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move/from16 v6, v19

    move-object/from16 v10, v20

    move/from16 v11, v21

    goto/16 :goto_4

    :cond_1f
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object/from16 p1, v5

    move/from16 v19, v6

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    :cond_20
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x64389f07 -> :sswitch_6
        -0x63dc6819 -> :sswitch_5
        -0x4439fff5 -> :sswitch_4
        -0x1df83b8d -> :sswitch_3
        0x1f3e92 -> :sswitch_2
        0x3ff5b7c -> :sswitch_1
        0x595d2043 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v0, Lg9/x2;->k:I

    iget-object v4, v0, Lg9/x2;->m:Ljava/lang/Object;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    const-string v9, "query"

    iget-object v10, v0, Lg9/x2;->l:Ljava/lang/Object;

    iget-object v11, v0, Lg9/x2;->n:Ljava/lang/Object;

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_8

    :pswitch_0
    const-string v2, "query: "

    new-instance v3, Lc9/w0;

    iget-object v5, v0, Lg9/f0;->h:Ljava/lang/String;

    iget-object v6, v0, Lg9/f0;->e:Ljava/lang/String;

    invoke-direct {v3, v6, v5}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v5, v4

    check-cast v5, Lf9/c1;

    iget-object v6, v5, Lf9/c1;->d:Ljava/lang/String;

    invoke-virtual {v3, v6}, Lc9/w0;->n(Ljava/lang/String;)V

    iget-object v6, v5, Lf9/c1;->e:Ljava/lang/String;

    invoke-virtual {v3, v6}, Lc9/w0;->h(Ljava/lang/String;)V

    iget-object v6, v5, Lf9/c1;->f:Landroid/content/ComponentName;

    iput-object v6, v3, Lc9/w0;->j:Landroid/content/ComponentName;

    iget-object v6, v5, Lf9/c1;->g:Ljava/lang/String;

    iput-object v6, v3, Lc9/w0;->h:Ljava/lang/String;

    iget-object v6, v5, Lf9/c1;->h:Landroid/graphics/drawable/Drawable;

    iput-object v6, v3, Lc9/w0;->i:Landroid/graphics/drawable/Drawable;

    iget-object v6, v5, Lf9/c1;->o:Landroid/content/Intent;

    iput-object v6, v3, Lc9/w0;->l:Landroid/content/Intent;

    iget-object v6, v5, Lf9/c1;->n:Landroid/content/Intent;

    if-eqz v6, :cond_0

    iget-object v7, v3, Lc9/w0;->b:Ljava/lang/String;

    invoke-virtual {v6, v9, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    move-object v6, v8

    :goto_0
    iput-object v6, v3, Lc9/w0;->k:Landroid/content/Intent;

    new-instance v6, Landroid/net/Uri$Builder;

    invoke-direct {v6}, Landroid/net/Uri$Builder;-><init>()V

    const-string v7, "content"

    invoke-virtual {v6, v7}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v6

    iget-object v7, v5, Lf9/c1;->k:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v6

    iget-object v0, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v9, v0}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-string v0, "requestId"

    const-string v7, "-1"

    invoke-virtual {v6, v0, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    const-string v0, "limit"

    const-string v7, "20"

    invoke-virtual {v6, v0, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v6}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v13

    move-object v12, v10

    check-cast v12, Landroid/content/ContentResolver;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    iget-object v0, v1, Lg9/v;->b:Landroid/os/CancellationSignal;

    move-object/from16 v18, v0

    invoke-virtual/range {v12 .. v18}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_1

    :try_start_0
    check-cast v11, Ljava/lang/String;

    check-cast v4, Lf9/c1;

    iget-object v0, v4, Lf9/c1;->a:Ljava/lang/String;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    const-string v0, "count"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "result"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v3, Lc9/w0;->d:I

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v0}, Lg9/x2;->k(Lc9/w0;Lorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v1, v8}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    move-object v3, v0

    invoke-static {v1, v2}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3

    :cond_1
    check-cast v11, Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "query: empty for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v5, Lf9/c1;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    :goto_1
    invoke-static {v3}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_1
    instance-of v3, v2, Lg9/v2;

    if-eqz v3, :cond_2

    move-object v3, v2

    check-cast v3, Lg9/v2;

    iget v4, v3, Lg9/v2;->l:I

    const/high16 v12, -0x80000000

    and-int v13, v4, v12

    if-eqz v13, :cond_2

    sub-int/2addr v4, v12

    iput v4, v3, Lg9/v2;->l:I

    goto :goto_2

    :cond_2
    new-instance v3, Lg9/v2;

    invoke-direct {v3, v0, v2}, Lg9/v2;-><init>(Lg9/x2;Lkotlin/coroutines/Continuation;)V

    :goto_2
    iget-object v2, v3, Lg9/v2;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v12, v3, Lg9/v2;->l:I

    if-eqz v12, :cond_4

    if-ne v12, v7, :cond_3

    iget-object v0, v3, Lg9/v2;->i:Ljava/util/ArrayList;

    iget-object v1, v3, Lg9/v2;->h:Lc9/w0;

    iget-object v3, v3, Lg9/v2;->e:Lc9/w0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast v11, Lf9/t0;

    invoke-virtual {v11}, Lf9/t0;->d()Z

    move-result v2

    const-string v11, "PREDICT_KEYWORD"

    if-nez v2, :cond_5

    new-instance v1, Lc9/v0;

    iget-object v0, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v1, v11, v0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_5
    new-instance v2, Lc9/w0;

    iget-object v12, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v2, v11, v12}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v11, Lf9/m;

    check-cast v10, Landroid/content/ContentResolver;

    iget-object v12, v1, Lg9/v;->g:Lmm/j;

    invoke-virtual {v12}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v12

    const-string v13, "<get-locale>(...)"

    invoke-static {v12, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v12, Ljava/util/Locale;

    iget-object v1, v1, Lg9/v;->b:Landroid/os/CancellationSignal;

    invoke-direct {v11, v10, v12, v1}, Lf9/m;-><init>(Landroid/content/ContentResolver;Ljava/util/Locale;Landroid/os/CancellationSignal;)V

    iget-object v1, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-static {v1, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v11, v1, v8}, Lf9/m;->c(Ljava/lang/String;Ljava/util/HashMap;)Ljava/util/ArrayList;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_6

    sget-object v9, Ljava/util/Locale;->KOREA:Ljava/util/Locale;

    invoke-virtual {v9}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v11, Lf9/m;->h:Ljava/util/Locale;

    invoke-virtual {v10}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    const-string v9, "isKoreanQwertyConversionEnabled"

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v8, v9, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v11, v1, v8}, Lf9/m;->c(Ljava/lang/String;Ljava/util/HashMap;)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_3

    :cond_6
    move-object v1, v8

    :goto_3
    iput-object v2, v3, Lg9/v2;->e:Lc9/w0;

    iput-object v2, v3, Lg9/v2;->h:Lc9/w0;

    iput-object v1, v3, Lg9/v2;->i:Ljava/util/ArrayList;

    iput v7, v3, Lg9/v2;->l:I

    invoke-virtual {v0, v3}, Lg9/x2;->j(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_7

    goto :goto_7

    :cond_7
    move-object v3, v2

    move-object v2, v0

    move-object v0, v1

    move-object v1, v3

    :goto_4
    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lc9/w;

    iget-object v9, v9, Lc9/w;->m:Ljava/lang/String;

    iget-object v10, v1, Lc9/w0;->b:Ljava/lang/String;

    invoke-static {v9, v10, v7}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_9
    invoke-static {v4, v0}, Lnm/m;->P0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, Lnm/m;->C0(Ljava/lang/Iterable;)Ly0/b1;

    move-result-object v0

    sget-object v2, Lj8/j0;->u:Lj8/j0;

    invoke-static {v0, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v0

    new-instance v2, Lg9/w2;

    invoke-direct {v2, v1, v6}, Lg9/w2;-><init>(Lc9/w0;I)V

    invoke-static {v0, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v0

    sget-object v2, Lj8/j0;->v:Lj8/j0;

    invoke-static {v0, v2}, Lcn/m;->x0(Lcn/g;Lj8/j0;)Lcn/c;

    move-result-object v0

    invoke-static {v0, v5}, Lcn/m;->G0(Lcn/c;I)Lcn/j;

    move-result-object v0

    invoke-static {v0}, Lcn/m;->H0(Lcn/j;)Ljava/util/List;

    move-result-object v0

    iget-object v1, v1, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object v1, v3

    :goto_6
    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    :goto_7
    return-object v4

    :goto_8
    invoke-virtual/range {p1 .. p1}, Lg9/v;->d()Z

    move-result v2

    const-string v3, "com.spotify.music/"

    if-nez v2, :cond_a

    new-instance v1, Lc9/v0;

    iget-object v0, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v1, v3, v0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_1a

    :cond_a
    check-cast v11, Ljava/lang/String;

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_9

    :cond_b
    move-object v2, v8

    :goto_9
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "queryImpl: secret="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v4, :cond_1e

    check-cast v10, Lf9/c2;

    iget-object v2, v0, Lg9/f0;->h:Ljava/lang/String;

    iget-object v0, v1, Lg9/v;->i:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    const-string v11, "Authorization"

    iget v12, v10, Lf9/c2;->c:I

    const-string v13, "Bearer "

    invoke-static {v2, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "countryCode"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "can not get access token: "

    iget-object v14, v10, Lf9/c2;->b:Ljava/lang/String;

    const-string v0, "start get access token"

    invoke-static {v14, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_2
    new-instance v0, Ljava/net/URL;

    iget-object v15, v10, Lf9/c2;->e:Ljava/lang/String;

    invoke-direct {v0, v15}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    instance-of v15, v0, Ljava/net/HttpURLConnection;

    if-eqz v15, :cond_c

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    move-object v15, v0

    goto :goto_a

    :cond_c
    move-object v15, v8

    :goto_a
    if-eqz v15, :cond_d

    :try_start_3
    invoke-virtual {v15, v7}, Ljava/net/URLConnection;->setDoOutput(Z)V

    invoke-virtual {v10, v4}, Lf9/c2;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v11, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "POST"

    invoke-virtual {v15, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    invoke-virtual {v15, v12}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {v15, v12}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const-string v0, "grant_type=client_credentials"

    new-instance v4, Ljava/io/OutputStreamWriter;

    invoke-virtual {v15}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    :try_start_4
    invoke-virtual {v4, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/OutputStreamWriter;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :try_start_5
    invoke-static {v4, v8}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    new-instance v4, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {v15}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    :try_start_6
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "access_token"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "jsonObject.getString(\"access_token\")"

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    invoke-static {v4, v8}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_d

    :catchall_2
    move-exception v0

    move-object v5, v0

    :try_start_8
    throw v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :catchall_3
    move-exception v0

    move-object/from16 v17, v0

    :try_start_9
    invoke-static {v4, v5}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v17
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    :catchall_4
    move-exception v0

    move-object v5, v0

    :try_start_a
    throw v5
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :catchall_5
    move-exception v0

    move-object/from16 v17, v0

    :try_start_b
    invoke-static {v4, v5}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v17
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :catchall_6
    move-exception v0

    goto/16 :goto_18

    :catch_0
    move-exception v0

    goto :goto_b

    :cond_d
    if-eqz v15, :cond_e

    goto :goto_c

    :catchall_7
    move-exception v0

    goto/16 :goto_17

    :catch_1
    move-exception v0

    move-object v15, v8

    :goto_b
    :try_start_c
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    if-eqz v15, :cond_e

    :goto_c
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_e
    const-string v0, ""

    :goto_d
    const-string v4, "URL Connection Error code: "

    const-string v5, "get JSON from web api with token : "

    invoke-virtual {v5, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_d
    new-instance v5, Ljava/net/URL;

    iget-object v9, v10, Lf9/c2;->f:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "/search?q="

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "&type=artist,playlist,album,track,show,episode&limit=3&market="

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    instance-of v5, v1, Ljava/net/HttpURLConnection;

    if-eqz v5, :cond_f

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_b

    goto :goto_e

    :cond_f
    move-object v1, v8

    :goto_e
    if-eqz v1, :cond_12

    :try_start_e
    invoke-virtual {v13, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v11, v0}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    invoke-virtual {v1, v12}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v5, 0xc8

    if-ne v0, v5, :cond_11

    new-instance v4, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    :try_start_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :goto_f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_10

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_f

    :cond_10
    new-instance v5, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    :try_start_10
    invoke-static {v4, v8}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_2
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    move-object v8, v5

    goto :goto_11

    :catch_2
    move-exception v0

    move-object v8, v5

    goto :goto_10

    :catchall_8
    move-exception v0

    move-object v5, v0

    :try_start_11
    throw v5
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    :catchall_9
    move-exception v0

    move-object v9, v0

    :try_start_12
    invoke-static {v4, v5}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v9

    :cond_11
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_3
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    goto :goto_11

    :catchall_a
    move-exception v0

    goto/16 :goto_16

    :catch_3
    move-exception v0

    :goto_10
    move-object/from16 v19, v8

    move-object v8, v1

    move-object/from16 v1, v19

    goto :goto_12

    :cond_12
    :goto_11
    if-eqz v1, :cond_14

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_13

    :catchall_b
    move-exception v0

    goto/16 :goto_15

    :catch_4
    move-exception v0

    move-object v1, v8

    :goto_12
    :try_start_13
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "can not get JSON from web api: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_b

    if-eqz v8, :cond_13

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_13
    move-object v8, v1

    :cond_14
    :goto_13
    if-eqz v8, :cond_1a

    iget-object v0, v10, Lf9/c2;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "context.resources"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Lf9/v1;

    invoke-direct {v4, v7}, Lf9/v1;-><init>(I)V

    invoke-virtual {v4, v8, v0}, Lf9/w1;->e(Lorg/json/JSONObject;Landroid/content/res/Resources;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v7

    if-eqz v5, :cond_15

    new-instance v5, Lc9/d0;

    invoke-direct {v5}, Lc9/d0;-><init>()V

    const v9, 0x7f13024f

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-string v11, "resources.getString(R.st\u2026.search_category_artists)"

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v9, v5, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_15
    new-instance v4, Lf9/v1;

    const/4 v5, 0x3

    invoke-direct {v4, v5}, Lf9/v1;-><init>(I)V

    invoke-virtual {v4, v8, v0}, Lf9/w1;->e(Lorg/json/JSONObject;Landroid/content/res/Resources;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v7

    if-eqz v5, :cond_16

    new-instance v5, Lc9/d0;

    invoke-direct {v5}, Lc9/d0;-><init>()V

    const v9, 0x7f130251

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-string v11, "resources.getString(R.st\u2026earch_category_playlists)"

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v9, v5, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_16
    new-instance v4, Lf9/v1;

    invoke-direct {v4, v6}, Lf9/v1;-><init>(I)V

    invoke-virtual {v4, v8, v0}, Lf9/w1;->e(Lorg/json/JSONObject;Landroid/content/res/Resources;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v7

    if-eqz v5, :cond_17

    new-instance v5, Lc9/d0;

    invoke-direct {v5}, Lc9/d0;-><init>()V

    const v6, 0x7f13024e

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v9, "resources.getString(R.st\u2026g.search_category_albums)"

    invoke-static {v6, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v5, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_17
    new-instance v4, Lf9/v1;

    const/4 v5, 0x5

    invoke-direct {v4, v5}, Lf9/v1;-><init>(I)V

    invoke-virtual {v4, v8, v0}, Lf9/w1;->e(Lorg/json/JSONObject;Landroid/content/res/Resources;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v7

    if-eqz v5, :cond_18

    new-instance v5, Lc9/d0;

    invoke-direct {v5}, Lc9/d0;-><init>()V

    const v6, 0x7f130253

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v9, "resources.getString(R.st\u2026ng.search_category_songs)"

    invoke-static {v6, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v5, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_18
    new-instance v4, Lf9/v1;

    const/4 v5, 0x4

    invoke-direct {v4, v5}, Lf9/v1;-><init>(I)V

    invoke-virtual {v4, v8, v0}, Lf9/w1;->e(Lorg/json/JSONObject;Landroid/content/res/Resources;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v7

    if-eqz v5, :cond_19

    new-instance v5, Lc9/d0;

    invoke-direct {v5}, Lc9/d0;-><init>()V

    const v6, 0x7f130252

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v9, "resources.getString(R.st\u2026search_category_podcasts)"

    invoke-static {v6, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v5, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_19
    new-instance v4, Lf9/v1;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Lf9/v1;-><init>(I)V

    invoke-virtual {v4, v8, v0}, Lf9/w1;->e(Lorg/json/JSONObject;Landroid/content/res/Resources;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    xor-int/2addr v5, v7

    if-eqz v5, :cond_1b

    new-instance v5, Lc9/d0;

    invoke-direct {v5}, Lc9/d0;-><init>()V

    const v6, 0x7f130250

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v6, "resources.getString(R.st\u2026search_category_episodes)"

    invoke-static {v0, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v5, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_14

    :cond_1a
    sget-object v1, Lnm/o;->e:Lnm/o;

    :cond_1b
    :goto_14
    new-instance v0, Lc9/w0;

    invoke-direct {v0, v3, v2}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, v10, Lf9/c2;->g:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lc9/w0;->n(Ljava/lang/String;)V

    iget-object v4, v0, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "spotify:search:"

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iput-object v3, v0, Lc9/w0;->f:Ljava/lang/String;

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const v2, 0x10008000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "android-app://"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v10, Lf9/c2;->h:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.intent.extra.REFERRER"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iput-object v1, v0, Lc9/w0;->k:Landroid/content/Intent;

    goto :goto_19

    :goto_15
    move-object v1, v8

    :goto_16
    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1c
    throw v0

    :catchall_c
    move-exception v0

    move-object v8, v15

    :goto_17
    move-object v15, v8

    :goto_18
    if-eqz v15, :cond_1d

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1d
    throw v0

    :cond_1e
    new-instance v1, Lc9/v0;

    iget-object v0, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {v1, v3, v0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    :goto_19
    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_1a
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final j(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p1, Lg9/u2;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lg9/u2;

    iget v1, v0, Lg9/u2;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg9/u2;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg9/u2;

    invoke-direct {v0, p0, p1}, Lg9/u2;-><init>(Lg9/x2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p1, v0, Lg9/u2;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg9/u2;->i:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lg9/x2;->m:Ljava/lang/Object;

    check-cast p0, Lf9/y;

    iput v3, v0, Lg9/u2;->i:I

    invoke-virtual {p0, v0}, Lf9/y;->c(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    check-cast p1, Ljava/lang/Iterable;

    new-instance p0, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Lc9/w;

    invoke-direct {v1, v0}, Lc9/w;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    return-object p0
.end method
