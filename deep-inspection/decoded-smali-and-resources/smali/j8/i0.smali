.class public final Lj8/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ljava/lang/String;

.field public final i:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

.field public j:Lj8/z0;

.field public k:Lj8/t;

.field public l:Lj8/h1;

.field public m:Lj8/y;

.field public n:Lj8/g;

.field public o:Lj8/a;

.field public final p:Landroid/util/SparseBooleanArray;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj8/i0;->e:Landroid/content/Context;

    const-string p1, "RestoreManager"

    iput-object p1, p0, Lj8/i0;->h:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;-><init>(IIJZILkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lj8/i0;->i:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    new-instance p1, Landroid/util/SparseBooleanArray;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/util/SparseBooleanArray;-><init>(I)V

    iput-object p1, p0, Lj8/i0;->p:Landroid/util/SparseBooleanArray;

    return-void
.end method

.method public static a(Lj8/i0;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Ljava/lang/String;ZLum/c;I)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;
    .locals 18

    move-object/from16 v8, p0

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    and-int/lit8 v2, p6, 0x1

    if-eqz v2, :cond_0

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    move-object v9, v2

    goto :goto_0

    :cond_0
    move-object/from16 v9, p1

    :goto_0
    and-int/lit8 v2, p6, 0x8

    const/4 v10, 0x0

    if-eqz v2, :cond_1

    move v11, v10

    goto :goto_1

    :cond_1
    move/from16 v11, p4

    :goto_1
    iget-object v12, v8, Lj8/i0;->i:Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    const-string v2, "displayType"

    invoke-static {v9, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "source"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "/homescreen.exml"

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string v3, "HomeStar"

    invoke-static {v3, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    iget-object v13, v8, Lj8/i0;->e:Landroid/content/Context;

    if-eqz v1, :cond_4

    const-string v1, "com.honeyspace.data.prefs"

    invoke-virtual {v13, v1, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "context.getSharedPrefere\u2026ODE_PRIVATE\n            )"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    const-string v4, "/"

    const-string v5, "AutoBackupFile"

    if-ne v9, v2, :cond_3

    new-instance v2, Ljava/io/File;

    const-string v3, ""

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    const/16 v5, 0x2e

    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v1, v5, v10}, Ldn/n;->C0(ILjava/lang/CharSequence;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_2

    move-object v3, v1

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_front.exml"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    new-instance v2, Ljava/io/File;

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v4, v1}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-eq v9, v1, :cond_5

    sget-object v1, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/BnrUtils;->isFoldableToBarCoverRestore()Z

    move-result v1

    if-eqz v1, :cond_6

    if-nez v11, :cond_6

    :cond_5
    new-instance v1, Ljava/io/File;

    const-string v3, "/homescreen_front.exml"

    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_6

    move-object v2, v1

    :cond_6
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "execute with "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x2

    :try_start_0
    new-instance v15, Ljava/io/FileInputStream;

    invoke-direct {v15, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v2, p5

    :try_start_1
    invoke-interface {v2, v15}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    :try_start_2
    move-object v6, v7

    check-cast v6, Ljava/io/InputStream;

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    if-ne v9, v2, :cond_7

    if-nez v11, :cond_7

    :try_start_3
    new-instance v2, Lj8/e0;

    invoke-direct {v2, v13}, Lj8/e0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Lj8/e0;->q(Ljava/lang/String;)V

    new-instance v0, Lj8/e0;

    invoke-direct {v0, v13}, Lj8/e0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lj8/e0;->a()V

    iget-object v2, v8, Lj8/i0;->e:Landroid/content/Context;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const-string v4, "Clear WidgetHost before restore"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/4 v5, 0x0

    const/16 v0, 0x8

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object v14, v6

    move v6, v0

    move-object/from16 v17, v7

    move-object/from16 v7, v16

    :try_start_4
    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    new-instance v0, Landroid/appwidget/AppWidgetHost;

    const/16 v1, 0x400

    invoke-direct {v0, v13, v1}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->deleteHost()V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Landroid/appwidget/AppWidgetHost;

    const/16 v1, 0x401

    invoke-direct {v0, v13, v1}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->deleteHost()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    :goto_3
    const/4 v1, 0x2

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object/from16 v17, v7

    :goto_4
    move v3, v1

    move-object/from16 v2, v17

    goto/16 :goto_a

    :cond_7
    move-object v14, v6

    move-object/from16 v17, v7

    :cond_8
    :goto_5
    const/4 v0, 0x3

    if-eqz v14, :cond_9

    :try_start_5
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v1

    invoke-virtual {v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    const-string v2, "utf-8"

    invoke-interface {v1, v14, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    new-array v2, v0, [Lmm/f;

    new-instance v3, Lmm/f;

    sget-object v4, Lj8/h0;->e:Lj8/h0;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v3, v4, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v3, v2, v10

    new-instance v3, Lmm/f;

    sget-object v4, Lj8/h0;->h:Lj8/h0;

    invoke-direct {v3, v4, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x1

    aput-object v3, v2, v4

    new-instance v3, Lmm/f;

    sget-object v4, Lj8/h0;->i:Lj8/h0;

    invoke-direct {v3, v4, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    const/4 v4, 0x2

    :try_start_6
    aput-object v3, v2, v4

    invoke-static {v2}, Lnm/u;->t0([Lmm/f;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v8, v1, v9, v2, v11}, Lj8/i0;->b(Lorg/xmlpull/v1/XmlPullParser;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move v1, v4

    goto :goto_6

    :catchall_2
    move-exception v0

    goto :goto_7

    :catchall_3
    move-exception v0

    goto :goto_3

    :cond_9
    const/4 v1, 0x2

    :goto_6
    :try_start_7
    invoke-virtual {v12}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->getResult()I

    move-result v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    const/4 v3, 0x1

    if-ne v2, v3, :cond_a

    :try_start_8
    invoke-virtual {v12, v0}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    move v4, v1

    :goto_7
    move v1, v4

    goto :goto_4

    :cond_a
    :goto_8
    const/4 v0, 0x0

    move-object/from16 v2, v17

    :try_start_9
    invoke-static {v2, v0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    :try_start_a
    invoke-static {v15, v0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    goto/16 :goto_f

    :catch_0
    move-exception v0

    goto :goto_c

    :catchall_5
    move-exception v0

    move-object/from16 v2, v17

    goto :goto_9

    :catchall_6
    move-exception v0

    move-object v2, v7

    :goto_9
    move v3, v1

    :goto_a
    move-object v1, v0

    :try_start_b
    throw v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    :catchall_7
    move-exception v0

    move-object v4, v0

    :try_start_c
    invoke-static {v2, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    :catchall_8
    move-exception v0

    goto :goto_b

    :catchall_9
    move-exception v0

    move v3, v1

    :goto_b
    move-object v1, v0

    :try_start_d
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    :catchall_a
    move-exception v0

    move-object v2, v0

    :try_start_e
    invoke-static {v15, v1}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1

    :catch_1
    move-exception v0

    move v1, v3

    :goto_c
    instance-of v2, v0, Ljava/lang/RuntimeException;

    if-eqz v2, :cond_b

    const/4 v4, 0x1

    goto :goto_d

    :cond_b
    instance-of v4, v0, Ljava/security/GeneralSecurityException;

    :goto_d
    if-eqz v4, :cond_c

    const/4 v4, 0x1

    goto :goto_e

    :cond_c
    instance-of v4, v0, Ljava/io/IOException;

    :goto_e
    const-string v2, "Error occurred while generate XML "

    if-eqz v4, :cond_d

    const/4 v3, 0x1

    invoke-virtual {v12, v3}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    invoke-virtual {v12, v3}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_f

    :cond_d
    const/4 v3, 0x1

    invoke-virtual {v12, v3}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setResult(I)V

    invoke-virtual {v12, v1}, Lcom/honeyspace/common/utils/BnrUtils$BnrResult;->setErrorCode(I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_f
    return-object v12
.end method

.method public static c(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 2

    const-string v0, "homeOnly"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lj8/h0;->h:Lj8/h0;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const-string v0, "easy"

    invoke-static {p0, v0, v1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lj8/h0;->i:Lj8/h0;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    sget-object p0, Lj8/h0;->e:Lj8/h0;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method


# virtual methods
.method public final b(Lorg/xmlpull/v1/XmlPullParser;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;Z)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "_full_sync_backup"

    const-string v5, "Error occurred during parse settings : "

    iget-object v6, v1, Lj8/i0;->e:Landroid/content/Context;

    const-string v7, "com.sec.android.app.launcher.prefs.PostPosition"

    const/4 v8, 0x0

    invoke-virtual {v6, v7, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    if-eqz v7, :cond_0

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v7, "postPosition sharedPref deleted successfully"

    invoke-static {v1, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    new-instance v7, Lj8/z0;

    invoke-direct {v7, v6, v2}, Lj8/z0;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    iput-object v7, v1, Lj8/i0;->j:Lj8/z0;

    new-instance v7, Lj8/t;

    invoke-direct {v7, v6, v2, v3}, Lj8/t;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V

    iput-object v7, v1, Lj8/i0;->k:Lj8/t;

    new-instance v7, Lj8/g;

    invoke-direct {v7, v6, v2, v3}, Lj8/g;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V

    iput-object v7, v1, Lj8/i0;->n:Lj8/g;

    new-instance v7, Lj8/h1;

    invoke-direct {v7, v6, v2, v3}, Lj8/h1;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V

    iput-object v7, v1, Lj8/i0;->l:Lj8/h1;

    new-instance v7, Lj8/y;

    invoke-direct {v7, v6, v2, v3}, Lj8/y;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V

    iput-object v7, v1, Lj8/i0;->m:Lj8/y;

    new-instance v7, Lj8/a;

    invoke-direct {v7, v6, v2, v3}, Lj8/a;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/util/HashMap;)V

    iput-object v7, v1, Lj8/i0;->o:Lj8/a;

    :try_start_0
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v2

    :cond_1
    :goto_0
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v7

    const/4 v9, 0x3

    if-ne v7, v9, :cond_2

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v9

    if-le v9, v2, :cond_28

    :cond_2
    const/4 v9, 0x1

    if-eq v7, v9, :cond_28

    const/4 v10, 0x2

    if-eq v7, v10, :cond_3

    goto :goto_0

    :cond_3
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "tag "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v11}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v11, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v11}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v11
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v12, "tagName"

    if-eqz v11, :cond_4

    :try_start_1
    invoke-static {v7, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v4, v8}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-static {v7}, Ldn/n;->x0(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v3}, Lj8/i0;->c(Ljava/lang/String;Ljava/util/HashMap;)V

    move v11, v9

    goto :goto_1

    :cond_4
    move v11, v8

    :goto_1
    invoke-static {v7, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v12, "from_iOS"

    invoke-static {v7, v12, v8}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    const-string v13, "com.honeyspace.data.prefs"

    invoke-virtual {v6, v13, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v13

    invoke-interface {v13}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    const-string v14, "restored_from_ios"

    invoke-interface {v13, v14, v12}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v13}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v13, v1, Lj8/i0;->j:Lj8/z0;

    const/4 v14, 0x0

    if-eqz v13, :cond_27

    invoke-virtual {v13, v0, v12}, Lj8/z0;->b(Lorg/xmlpull/v1/XmlPullParser;Z)V
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    const-string v12, "appsLayoutRestoreParser"

    if-eqz p4, :cond_6

    :try_start_2
    const-string v9, "viewType_appOrder"

    invoke-static {v7, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    iget-object v9, v1, Lj8/i0;->n:Lj8/g;

    if-eqz v9, :cond_5

    invoke-virtual {v9, v7, v0, v11}, Lj8/g;->a(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Z)V

    goto :goto_0

    :cond_5
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_6
    iget-object v13, v1, Lj8/i0;->k:Lj8/t;
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    const-string v15, "homeLayoutRestoreParser"

    if-eqz v13, :cond_26

    :try_start_3
    invoke-virtual {v13, v7, v0, v11}, Lj8/t;->b(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Z)V

    iget-object v13, v1, Lj8/i0;->n:Lj8/g;

    if-eqz v13, :cond_25

    invoke-virtual {v13, v7, v0, v11}, Lj8/g;->a(Ljava/lang/String;Lorg/xmlpull/v1/XmlPullParser;Z)V

    const-string v12, "home"

    invoke-static {v12, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12
    :try_end_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    sget-object v13, Lj8/h0;->e:Lj8/h0;

    iget-object v10, v1, Lj8/i0;->p:Landroid/util/SparseBooleanArray;

    const-string v16, "applistItemRestoreParser"

    const-string v17, "hotseatItemRestoreParser"

    const-string v18, "workspaceItemRestoreParser"

    if-eqz v12, :cond_9

    :try_start_4
    invoke-virtual {v10, v8, v9}, Landroid/util/SparseBooleanArray;->put(IZ)V

    iget-object v12, v1, Lj8/i0;->l:Lj8/h1;

    if-eqz v12, :cond_8

    iget-object v9, v1, Lj8/i0;->k:Lj8/t;

    if-eqz v9, :cond_7

    invoke-virtual {v9, v13}, Lj8/t;->a(Lj8/h0;)I

    move-result v9

    invoke-virtual {v12, v0, v9, v13, v11}, Lj8/h1;->E(Lorg/xmlpull/v1/XmlPullParser;ILj8/h0;Z)V

    goto/16 :goto_4

    :cond_7
    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_8
    invoke-static/range {v18 .. v18}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_9
    const-string v9, "hotseat"

    invoke-static {v9, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-virtual {v10, v8}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v9

    if-nez v9, :cond_c

    const/4 v9, 0x1

    invoke-virtual {v10, v8, v9}, Landroid/util/SparseBooleanArray;->put(IZ)V

    iget-object v9, v1, Lj8/i0;->l:Lj8/h1;

    if-eqz v9, :cond_b

    iget-object v12, v1, Lj8/i0;->k:Lj8/t;

    if-eqz v12, :cond_a

    invoke-virtual {v12, v13}, Lj8/t;->a(Lj8/h0;)I

    move-result v12

    invoke-virtual {v9, v13, v12}, Lj8/h1;->v(Lj8/h0;I)V

    goto :goto_2

    :cond_a
    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_b
    invoke-static/range {v18 .. v18}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_c
    :goto_2
    iget-object v9, v1, Lj8/i0;->m:Lj8/y;

    if-eqz v9, :cond_d

    invoke-virtual {v9, v0, v13, v11}, Lj8/y;->B(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto :goto_4

    :cond_d
    invoke-static/range {v17 .. v17}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_e
    const-string v9, "appOrder"

    invoke-static {v9, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_13

    invoke-virtual {v10, v8}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v9

    if-nez v9, :cond_11

    iget-object v9, v1, Lj8/i0;->l:Lj8/h1;

    if-eqz v9, :cond_10

    iget-object v12, v1, Lj8/i0;->k:Lj8/t;

    if-eqz v12, :cond_f

    invoke-virtual {v12, v13}, Lj8/t;->a(Lj8/h0;)I

    move-result v12

    invoke-virtual {v9, v13, v12}, Lj8/h1;->v(Lj8/h0;I)V

    goto :goto_3

    :cond_f
    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_10
    invoke-static/range {v18 .. v18}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_11
    :goto_3
    iget-object v9, v1, Lj8/i0;->o:Lj8/a;

    if-eqz v9, :cond_12

    invoke-virtual {v9, v0, v13, v11}, Lj8/a;->x(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto :goto_4

    :cond_12
    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_13
    :goto_4
    const-string v9, "homeOnly"

    invoke-static {v9, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9
    :try_end_4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    sget-object v12, Lj8/h0;->h:Lj8/h0;

    if-eqz v9, :cond_16

    :try_start_5
    iget-object v9, v1, Lj8/i0;->l:Lj8/h1;

    if-eqz v9, :cond_15

    iget-object v13, v1, Lj8/i0;->k:Lj8/t;

    if-eqz v13, :cond_14

    invoke-virtual {v13, v12}, Lj8/t;->a(Lj8/h0;)I

    move-result v13

    invoke-virtual {v9, v0, v13, v12, v11}, Lj8/h1;->E(Lorg/xmlpull/v1/XmlPullParser;ILj8/h0;Z)V

    goto :goto_5

    :cond_14
    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_15
    invoke-static/range {v18 .. v18}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_16
    const-string v9, "hotseat_homeOnly"

    invoke-static {v9, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_18

    iget-object v9, v1, Lj8/i0;->m:Lj8/y;

    if-eqz v9, :cond_17

    invoke-virtual {v9, v0, v12, v11}, Lj8/y;->B(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto :goto_5

    :cond_17
    invoke-static/range {v17 .. v17}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_18
    :goto_5
    const-string v9, "home_easy"

    invoke-static {v9, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9
    :try_end_5
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    sget-object v12, Lj8/h0;->i:Lj8/h0;

    if-eqz v9, :cond_1b

    const/4 v7, 0x2

    const/4 v9, 0x1

    :try_start_6
    invoke-virtual {v10, v7, v9}, Landroid/util/SparseBooleanArray;->put(IZ)V

    iget-object v7, v1, Lj8/i0;->l:Lj8/h1;

    if-eqz v7, :cond_1a

    iget-object v9, v1, Lj8/i0;->k:Lj8/t;

    if-eqz v9, :cond_19

    invoke-virtual {v9, v12}, Lj8/t;->a(Lj8/h0;)I

    move-result v9

    invoke-virtual {v7, v0, v9, v12, v11}, Lj8/h1;->E(Lorg/xmlpull/v1/XmlPullParser;ILj8/h0;Z)V

    goto/16 :goto_0

    :cond_19
    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_1a
    invoke-static/range {v18 .. v18}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_1b
    const-string v9, "hotseat_easy"

    invoke-static {v9, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_20

    const/4 v9, 0x2

    invoke-virtual {v10, v9}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v7

    if-nez v7, :cond_1e

    const/4 v7, 0x1

    invoke-virtual {v10, v9, v7}, Landroid/util/SparseBooleanArray;->put(IZ)V

    iget-object v7, v1, Lj8/i0;->l:Lj8/h1;

    if-eqz v7, :cond_1d

    iget-object v9, v1, Lj8/i0;->k:Lj8/t;

    if-eqz v9, :cond_1c

    invoke-virtual {v9, v12}, Lj8/t;->a(Lj8/h0;)I

    move-result v9

    invoke-virtual {v7, v12, v9}, Lj8/h1;->v(Lj8/h0;I)V

    goto :goto_6

    :cond_1c
    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_1d
    invoke-static/range {v18 .. v18}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_1e
    :goto_6
    iget-object v7, v1, Lj8/i0;->m:Lj8/y;

    if-eqz v7, :cond_1f

    invoke-virtual {v7, v0, v12, v11}, Lj8/y;->B(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto/16 :goto_0

    :cond_1f
    invoke-static/range {v17 .. v17}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_20
    const-string v9, "appOrder_easy"

    invoke-static {v9, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    const/4 v7, 0x2

    invoke-virtual {v10, v7}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v7

    if-nez v7, :cond_23

    iget-object v7, v1, Lj8/i0;->l:Lj8/h1;

    if-eqz v7, :cond_22

    iget-object v9, v1, Lj8/i0;->k:Lj8/t;

    if-eqz v9, :cond_21

    invoke-virtual {v9, v12}, Lj8/t;->a(Lj8/h0;)I

    move-result v9

    invoke-virtual {v7, v12, v9}, Lj8/h1;->v(Lj8/h0;I)V

    goto :goto_7

    :cond_21
    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_22
    invoke-static/range {v18 .. v18}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_23
    :goto_7
    iget-object v7, v1, Lj8/i0;->o:Lj8/a;

    if-eqz v7, :cond_24

    invoke-virtual {v7, v0, v12, v11}, Lj8/a;->x(Lorg/xmlpull/v1/XmlPullParser;Lj8/h0;Z)V

    goto/16 :goto_0

    :cond_24
    invoke-static/range {v16 .. v16}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_25
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_26
    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14

    :cond_27
    const-string v0, "settingRestoreParser"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v14
    :try_end_6
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_8

    :catch_1
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_28
    :goto_8
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lj8/i0;->h:Ljava/lang/String;

    return-object p0
.end method
