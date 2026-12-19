.class public final Ldi/l;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lti/w;

.field public final h:Ldi/m;

.field public final i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final j:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final k:Lgi/l;

.field public final l:Ljava/lang/String;

.field public legacyRestoreHelper:Ldi/j;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final m:Z


# direct methods
.method public constructor <init>(Lti/w;Ldi/m;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lkotlinx/coroutines/CoroutineDispatcher;Lgi/l;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "dbHelper"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "xmlParser"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "settingDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "logger"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldi/l;->e:Lti/w;

    iput-object p2, p0, Ldi/l;->h:Ldi/m;

    iput-object p3, p0, Ldi/l;->i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p4, p0, Ldi/l;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p5, p0, Ldi/l;->k:Lgi/l;

    const-string p1, "AppsEdge.AppsEdgeRestoreHelper"

    iput-object p1, p0, Ldi/l;->l:Ljava/lang/String;

    sget-boolean p1, Lki/d;->a:Z

    sget-boolean p1, Lki/d;->f:Z

    iput-boolean p1, p0, Ldi/l;->m:Z

    return-void
.end method

.method public static a(Ldi/h;)Lui/i;
    .locals 11

    iget v1, p0, Ldi/h;->a:I

    iget v3, p0, Ldi/h;->c:I

    iget v4, p0, Ldi/h;->d:I

    iget-object v5, p0, Ldi/h;->e:Ljava/lang/String;

    iget v6, p0, Ldi/h;->f:I

    iget v2, p0, Ldi/h;->h:I

    iget-object v10, p0, Ldi/h;->i:Ljava/lang/String;

    iget-object v7, p0, Ldi/h;->b:Ljava/lang/String;

    iget v8, p0, Ldi/h;->j:I

    iget v9, p0, Ldi/h;->k:I

    new-instance p0, Lui/i;

    move-object v0, p0

    invoke-direct/range {v0 .. v10}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final b(Ljava/io/File;Ldi/d;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p2

    sget-object v10, Lmm/n;->a:Lmm/n;

    if-nez v0, :cond_0

    return-object v10

    :cond_0
    iget-object v1, v8, Ldi/l;->h:Ldi/m;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v2

    invoke-interface {v2, v1}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    new-instance v0, Lorg/xml/sax/InputSource;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v5}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    invoke-interface {v2, v0}, Lorg/xml/sax/XMLReader;->parse(Lorg/xml/sax/InputSource;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {v4, v3}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    move-object v5, v0

    :try_start_4
    invoke-static {v4, v2}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "AppsEdgeXmlParser : "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    iget-object v1, v1, Ldi/m;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v10

    :cond_1
    sget-boolean v0, Lki/c;->a:Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "2.5"

    iget-object v7, v8, Ldi/l;->k:Lgi/l;

    iget-object v11, v8, Ldi/l;->l:Ljava/lang/String;

    const/16 v12, 0x64

    if-eqz v5, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldi/h;

    iget-object v13, v5, Ldi/h;->b:Ljava/lang/String;

    iget v5, v5, Ldi/h;->c:I

    if-eq v5, v12, :cond_3

    const/16 v6, 0xc8

    if-eq v5, v6, :cond_2

    goto :goto_1

    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "restoreSettingValue mOldDeviceType="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v11, v5}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-static {v6, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "110500"

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_2

    :cond_4
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "restoreSettingValue mOldSepVersion="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v11, v5}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    if-nez v4, :cond_6

    goto :goto_3

    :cond_6
    const v0, 0x15f90

    sub-int v0, v4, v0

    div-int/lit16 v0, v0, 0x2710

    rem-int/lit16 v4, v4, 0x2710

    div-int/2addr v4, v12

    :try_start_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_3
    const/4 v0, 0x0

    :goto_4
    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    cmpg-float v4, v0, v4

    if-gez v4, :cond_7

    const-string v0, "cancel restore.."

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v10

    :cond_7
    const-string v4, "6.0"

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    cmpg-float v0, v0, v4

    const/4 v6, 0x4

    const/16 v12, 0x12c

    const/16 v13, 0x190

    const/4 v14, 0x2

    const-string v15, ";"

    const-string v3, "restoreData "

    if-gez v0, :cond_18

    iget-object v0, v8, Ldi/l;->legacyRestoreHelper:Ldi/j;

    if-eqz v0, :cond_17

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldi/h;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Ldi/j;->j:Lgi/l;

    iget-object v5, v0, Ldi/j;->k:Ljava/lang/String;

    invoke-virtual {v4, v5, v2}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget v2, v11, Ldi/h;->c:I

    if-eqz v2, :cond_13

    if-eq v2, v14, :cond_d

    if-eq v2, v6, :cond_c

    iget-object v4, v0, Ldi/j;->h:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eq v2, v12, :cond_b

    if-eq v2, v13, :cond_a

    const/16 v5, 0x1f4

    if-eq v2, v5, :cond_9

    const/16 v5, 0x258

    if-eq v2, v5, :cond_8

    goto :goto_5

    :cond_8
    sget-object v2, Lki/a;->f:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v5, v11, Ldi/h;->b:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto :goto_5

    :cond_9
    sget-object v2, Lki/a;->i:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v5, v11, Ldi/h;->b:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto :goto_5

    :cond_a
    sget-object v2, Lki/a;->h:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v5, v11, Ldi/h;->b:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto :goto_5

    :cond_b
    sget-object v2, Lki/a;->g:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v5, v11, Ldi/h;->b:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto :goto_5

    :cond_c
    iget-object v2, v11, Ldi/h;->b:Ljava/lang/String;

    iget v4, v11, Ldi/h;->d:I

    invoke-virtual {v0, v4, v2, v7}, Ldi/j;->b(ILjava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_5

    :cond_d
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v11, Ldi/h;->g:Ljava/lang/String;

    const-string v5, "#"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    const/16 v13, 0xa

    invoke-static {v4, v13}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v5, v13}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    const-string v12, "@"

    const/4 v6, 0x0

    invoke-static {v13, v12, v6}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v16

    if-eqz v16, :cond_e

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v13, v6}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    const/4 v12, 0x1

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v13, v6

    check-cast v13, Ljava/lang/String;

    :cond_e
    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x4

    const/16 v12, 0x12c

    goto :goto_6

    :cond_f
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v6, 0x0

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v12, v6, 0x1

    if-ltz v6, :cond_11

    check-cast v5, Ljava/lang/String;

    const/4 v13, 0x0

    invoke-static {v5, v15, v13}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v16

    if-eqz v16, :cond_10

    invoke-virtual {v0, v6, v5, v2}, Ldi/j;->b(ILjava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_8

    :cond_10
    invoke-virtual {v0, v6, v5, v2}, Ldi/j;->a(ILjava/lang/String;Ljava/util/ArrayList;)V

    :goto_8
    move v6, v12

    goto :goto_7

    :cond_11
    invoke-static {}, Luh/a;->k0()V

    const/4 v4, 0x0

    throw v4

    :cond_12
    const/4 v4, 0x0

    const/4 v13, 0x0

    invoke-interface {v8, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :cond_13
    const/4 v4, 0x0

    const/4 v13, 0x0

    iget-object v2, v11, Ldi/h;->b:Ljava/lang/String;

    iget v5, v11, Ldi/h;->d:I

    invoke-virtual {v0, v5, v2, v7}, Ldi/j;->a(ILjava/lang/String;Ljava/util/ArrayList;)V

    :goto_9
    const/4 v6, 0x4

    const/16 v12, 0x12c

    const/16 v13, 0x190

    goto/16 :goto_5

    :cond_14
    const/4 v4, 0x0

    new-instance v1, Ldi/i;

    invoke-direct {v1, v0, v8, v7, v4}, Ldi/i;-><init>(Ldi/j;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iget-object v0, v0, Ldi/j;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0, v1, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_15

    goto :goto_a

    :cond_15
    move-object v0, v10

    :goto_a
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_16

    return-object v0

    :cond_16
    return-object v10

    :cond_17
    const-string v0, "legacyRestoreHelper"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldi/h;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v11, v12}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget v12, v2, Ldi/h;->c:I

    if-eqz v12, :cond_22

    if-eq v12, v14, :cond_21

    const/4 v14, 0x4

    if-eq v12, v14, :cond_1d

    iget-object v13, v8, Ldi/l;->i:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    const/16 v14, 0x12c

    if-eq v12, v14, :cond_1c

    const/16 v14, 0x190

    if-eq v12, v14, :cond_1b

    const/16 v14, 0x1f4

    if-eq v12, v14, :cond_1a

    const/16 v14, 0x258

    if-eq v12, v14, :cond_19

    goto/16 :goto_c

    :cond_19
    sget-object v12, Lki/a;->f:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v2, v2, Ldi/h;->b:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v13, v12, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto/16 :goto_c

    :cond_1a
    const/16 v14, 0x258

    sget-object v12, Lki/a;->i:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v2, v2, Ldi/h;->b:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v13, v12, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto/16 :goto_c

    :cond_1b
    const/16 v14, 0x258

    sget-object v12, Lki/a;->h:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v2, v2, Ldi/h;->b:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v13, v12, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto/16 :goto_c

    :cond_1c
    const/16 v14, 0x258

    sget-object v12, Lki/a;->g:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v2, v2, Ldi/h;->b:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v13, v12, v2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->put(Lcom/honeyspace/sdk/source/entity/SettingsKey;Ljava/lang/Object;)V

    goto/16 :goto_c

    :cond_1d
    const/16 v14, 0x258

    invoke-static {v2}, Ldi/l;->a(Ldi/h;)Lui/i;

    move-result-object v12

    iget-object v14, v2, Ldi/h;->i:Ljava/lang/String;

    filled-new-array {v15}, [Ljava/lang/String;

    move-result-object v13

    invoke-static {v14, v13}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v13

    iget-boolean v14, v8, Ldi/l;->m:Z

    if-nez v14, :cond_1e

    sget-object v14, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->COUNT:Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairInfo;->getType()I

    move-result v14

    invoke-interface {v13, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    const-string v14, "3"

    invoke-static {v13, v14}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1e

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1e
    iget v13, v2, Ldi/h;->h:I

    const/4 v14, -0x1

    if-ne v13, v14, :cond_1f

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_1f
    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-nez v13, :cond_20

    iget v13, v2, Ldi/h;->h:I

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v13

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_20
    iget v2, v2, Ldi/h;->h:I

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_25

    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    goto :goto_c

    :cond_21
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_22
    invoke-static {v2}, Ldi/l;->a(Ldi/h;)Lui/i;

    move-result-object v12

    iget v13, v2, Ldi/h;->h:I

    const/4 v14, -0x1

    if-ne v13, v14, :cond_23

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_23
    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v5, v13}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-nez v13, :cond_24

    iget v13, v2, Ldi/h;->h:I

    invoke-static {v13}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v13

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_24
    iget v2, v2, Ldi/h;->h:I

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_25

    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_25
    :goto_c
    const/4 v14, 0x2

    goto/16 :goto_b

    :cond_26
    new-instance v11, Ldi/k;

    const/4 v7, 0x0

    move-object v1, v11

    move-object/from16 v2, p0

    move-object v3, v0

    invoke-direct/range {v1 .. v7}, Ldi/k;-><init>(Ldi/l;Ljava/util/List;Ljava/util/List;Ljava/util/Map;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iget-object v0, v8, Ldi/l;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v0, v11, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_27

    goto :goto_d

    :cond_27
    move-object v0, v10

    :goto_d
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_28

    return-object v0

    :cond_28
    return-object v10
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ldi/l;->l:Ljava/lang/String;

    return-object p0
.end method
