.class public final Lcom/samsung/app/honeyspace/edge/backup/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static k:Lcom/samsung/app/honeyspace/edge/backup/a;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/util/HashMap;

.field public final c:Ljava/util/HashMap;

.field public final d:Ljava/util/HashMap;

.field public e:Z

.field public f:Z

.field public g:I

.field public h:I

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->b:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->c:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->d:Ljava/util/HashMap;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->e:Z

    iput-boolean v1, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->f:Z

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->g:I

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->h:I

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->a:Landroid/content/Context;

    const-string p0, "edge_enable"

    const-string p1, "INT_SECURE"

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "edge_handle_transparency"

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "edge_handle_size_percent"

    const-string p1, "FLOAT_SECURE"

    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 5

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "Edge.BRUtils"

    if-eqz v0, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "addReplcaedMap: value is empty. -"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x2

    if-lt v2, v3, :cond_2

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    const/4 v3, 0x1

    aget-object v4, v0, v3

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    aget-object p0, v0, v2

    aget-object v0, v0, v3

    invoke-virtual {p1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_2
    :goto_0
    const-string p1, "addReplcaedMap: value is wrong. - "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static declared-synchronized b(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/backup/a;
    .locals 2

    const-class v0, Lcom/samsung/app/honeyspace/edge/backup/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/samsung/app/honeyspace/edge/backup/a;->k:Lcom/samsung/app/honeyspace/edge/backup/a;

    if-nez v1, :cond_0

    new-instance v1, Lcom/samsung/app/honeyspace/edge/backup/a;

    invoke-direct {v1, p0}, Lcom/samsung/app/honeyspace/edge/backup/a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/samsung/app/honeyspace/edge/backup/a;->k:Lcom/samsung/app/honeyspace/edge/backup/a;

    :cond_0
    sget-object p0, Lcom/samsung/app/honeyspace/edge/backup/a;->k:Lcom/samsung/app/honeyspace/edge/backup/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public final c(I)Ljava/util/ArrayList;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->a:Landroid/content/Context;

    invoke-static {p0}, Lwk/a;->d(Landroid/content/Context;)Lwk/g;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lwk/g;->c(I)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public final d(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 3

    :try_start_0
    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f160014

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    :goto_0
    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "value"

    const/4 v1, 0x0

    invoke-interface {p0, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/samsung/app/honeyspace/edge/backup/a;->a(Ljava/lang/String;Ljava/util/HashMap;)V

    :cond_1
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "Edge.BRUtils"

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    return-void
.end method

.method public final e(Ljava/io/File;Z)Z
    .locals 3

    new-instance v0, Lcom/samsung/app/honeyspace/edge/backup/g;

    invoke-direct {v0, p1}, Lcom/samsung/app/honeyspace/edge/backup/g;-><init>(Ljava/io/File;)V

    if-nez p2, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/backup/g;->i:Ly0/w;

    iget v1, v0, Ly0/w;->a:I

    const-string v2, "edge_enable"

    invoke-static {p2, v2, v1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    iget v0, v0, Ly0/w;->b:I

    const-string v1, "active_edge_area"

    invoke-static {p2, v1, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string p2, "split_view_by_tapping"

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->e:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->f:Z

    return v0
.end method

.method public final f(Ljava/io/File;Z)Z
    .locals 9

    new-instance v0, Lcom/samsung/app/honeyspace/edge/backup/d;

    invoke-direct {v0, p1}, Lcom/samsung/app/honeyspace/edge/backup/d;-><init>(Ljava/io/File;)V

    iget-object p1, v0, Lcom/samsung/app/honeyspace/edge/backup/d;->j:Ljava/util/ArrayList;

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, " "

    const/4 v3, 0x1

    const-string v4, "Edge.BRUtils"

    if-eqz v1, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/app/honeyspace/edge/backup/c;

    iget-object v5, v1, Lcom/samsung/app/honeyspace/edge/backup/c;->c:Ljava/lang/String;

    iget-object v6, v1, Lcom/samsung/app/honeyspace/edge/backup/c;->a:Ljava/lang/String;

    iget-object v1, v1, Lcom/samsung/app/honeyspace/edge/backup/c;->b:Ljava/lang/String;

    if-eqz v6, :cond_4

    if-eqz v5, :cond_4

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v2, "INT_SEP_VERSION"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "INT_DEVICE"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->h:I

    goto :goto_0

    :cond_3
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->g:I

    goto :goto_0

    :cond_4
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move p2, v0

    goto :goto_2

    :cond_5
    move p2, v3

    :goto_2
    if-nez p2, :cond_6

    return v0

    :cond_6
    iget p2, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->g:I

    if-nez p2, :cond_7

    goto :goto_3

    :cond_7
    const v1, 0x15f90

    sub-int v1, p2, v1

    div-int/lit16 v1, v1, 0x2710

    rem-int/lit16 p2, p2, 0x2710

    div-int/lit8 p2, p2, 0x64

    :try_start_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p2

    invoke-virtual {p2}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_3
    const/4 p2, 0x0

    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "Old oneUI version : "

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v5, ", Old device type : "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->h:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    float-to-double v5, p2

    const-wide/high16 v7, 0x4004000000000000L    # 2.5

    cmpg-double p2, v5, v7

    if-gez p2, :cond_9

    sget-boolean p2, Lxj/a;->j:Z

    if-nez p2, :cond_8

    sget-boolean p2, Lxj/a;->l:Z

    if-eqz p2, :cond_9

    :cond_8
    return v0

    :cond_9
    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->e:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->f:Z

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->b:Ljava/util/HashMap;

    const-string v1, "replaced_component"

    invoke-virtual {p0, v1, p2}, Lcom/samsung/app/honeyspace/edge/backup/a;->d(Ljava/lang/String;Ljava/util/HashMap;)V

    iget-object p2, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->c:Ljava/util/HashMap;

    const-string v1, "replaced_package"

    invoke-virtual {p0, v1, p2}, Lcom/samsung/app/honeyspace/edge/backup/a;->d(Ljava/lang/String;Ljava/util/HashMap;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/samsung/app/honeyspace/edge/backup/c;

    iget-object v1, p2, Lcom/samsung/app/honeyspace/edge/backup/c;->c:Ljava/lang/String;

    iget-object v5, p2, Lcom/samsung/app/honeyspace/edge/backup/c;->a:Ljava/lang/String;

    iget-object p2, p2, Lcom/samsung/app/honeyspace/edge/backup/c;->b:Ljava/lang/String;

    if-eqz v5, :cond_1a

    if-eqz v1, :cond_1a

    if-nez p2, :cond_a

    goto/16 :goto_a

    :cond_a
    const-string v6, "edge_handle_size_percent"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    iput-boolean v3, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->e:Z

    goto :goto_6

    :cond_b
    const-string v6, "edge_handler_position_percent"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    iput-boolean v3, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->f:Z

    :cond_c
    :goto_6
    iget-object v6, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->d:Ljava/util/HashMap;

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_d

    goto/16 :goto_b

    :cond_d
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_0

    goto/16 :goto_7

    :sswitch_0
    const-string v6, "STRING_SYSTEM"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    goto/16 :goto_7

    :cond_e
    const/16 v1, 0xb

    goto/16 :goto_8

    :sswitch_1
    const-string v6, "STRING_GLOBAL"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_7

    :cond_f
    const/16 v1, 0xa

    goto/16 :goto_8

    :sswitch_2
    const-string v6, "INT_SYSTEM"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_7

    :cond_10
    const/16 v1, 0x9

    goto/16 :goto_8

    :sswitch_3
    const-string v6, "INT_SECURE"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    goto/16 :goto_7

    :cond_11
    const/16 v1, 0x8

    goto/16 :goto_8

    :sswitch_4
    const-string v6, "SECURITY_SHARED_PREFERENCE"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_7

    :cond_12
    const/4 v1, 0x7

    goto :goto_8

    :sswitch_5
    const-string v6, "INT_GLOBAL"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_7

    :cond_13
    const/4 v1, 0x6

    goto :goto_8

    :sswitch_6
    const-string v6, "PANEL_CLASS_LIST"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_7

    :cond_14
    const/4 v1, 0x5

    goto :goto_8

    :sswitch_7
    const-string v6, "INT_SHARED_PREFERENCE"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_7

    :cond_15
    const/4 v1, 0x4

    goto :goto_8

    :sswitch_8
    const-string v6, "FLOAT_SYSTEM"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    goto :goto_7

    :cond_16
    const/4 v1, 0x3

    goto :goto_8

    :sswitch_9
    const-string v6, "FLOAT_SECURE"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    goto :goto_7

    :cond_17
    const/4 v1, 0x2

    goto :goto_8

    :sswitch_a
    const-string v6, "BOOLEAN_SHARED_PREFERENCE"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_7

    :cond_18
    move v1, v3

    goto :goto_8

    :sswitch_b
    const-string v6, "FLOAT_GLOBAL"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    goto :goto_7

    :cond_19
    move v1, v0

    goto :goto_8

    :goto_7
    const/4 v1, -0x1

    :goto_8
    const-string v6, "cocktailbar_shared_prefs"

    iget-object v7, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->a:Landroid/content/Context;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_9

    :pswitch_0
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v5, p2}, Landroid/provider/Settings$System;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_9

    :pswitch_1
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v5, p2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    goto/16 :goto_9

    :pswitch_2
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5, v6}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_9

    :pswitch_3
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5, v6}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_9

    :pswitch_4
    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->j:Ljava/lang/String;

    goto :goto_9

    :pswitch_5
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5, v6}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_9

    :pswitch_6
    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/backup/a;->i:Ljava/lang/String;

    goto :goto_9

    :pswitch_7
    invoke-virtual {v7, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_9

    :pswitch_8
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    invoke-static {v1, v5, v6}, Landroid/provider/Settings$System;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    goto :goto_9

    :pswitch_9
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    invoke-static {v1, v5, v6}, Landroid/provider/Settings$Secure;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    goto :goto_9

    :pswitch_a
    invoke-virtual {v7, v6, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v6

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_9

    :pswitch_b
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    invoke-static {v1, v5, v6}, Landroid/provider/Settings$Global;->putFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)Z

    :goto_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v4, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5

    :cond_1a
    :goto_a
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    :cond_1b
    move v0, v3

    :goto_b
    return v0

    :sswitch_data_0
    .sparse-switch
        -0x74aef0fa -> :sswitch_b
        -0x63917382 -> :sswitch_a
        -0x609c9926 -> :sswitch_9
        -0x5f7b826e -> :sswitch_8
        -0x49e8137b -> :sswitch_7
        0x26b460 -> :sswitch_6
        0xa99c213 -> :sswitch_5
        0x10679db6 -> :sswitch_4
        0x1eac19e7 -> :sswitch_3
        0x1fcd309f -> :sswitch_2
        0x50311b91 -> :sswitch_1
        0x65648a1d -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
