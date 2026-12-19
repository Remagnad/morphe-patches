.class public final Lg1/y;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lg1/y;->e:I

    iput-object p2, p0, Lg1/y;->h:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/sdk/HoneySystemSource;
    .locals 2

    iget v0, p0, Lg1/y;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lg1/y;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/honeyspace/core/repository/o2;

    iget-object p0, p0, Lcom/honeyspace/core/repository/o2;->e:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p0, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySystemSource()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_0
    .end packed-switch
.end method

.method public final b()Ljava/io/File;
    .locals 5

    iget v0, p0, Lg1/y;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "There are multiple DataStores active for the same file: "

    iget-object p0, p0, Lg1/y;->h:Ljava/lang/Object;

    check-cast p0, Lg1/k0;

    iget-object p0, p0, Lg1/k0;->a:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lg1/k0;->l:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    sget-object v3, Lg1/k0;->k:Ljava/util/LinkedHashSet;

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_0

    const-string v0, "it"

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    return-object p0

    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ". You should either maintain your DataStore as a singleton or confirm that there is no two DataStore\'s active on the same file (by confirming that the scope is cancelled)."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0

    :goto_0
    iget-object p0, p0, Lg1/y;->h:Ljava/lang/Object;

    check-cast p0, Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/io/File;

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "name"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, ""

    invoke-static {v0, v1}, Ldn/n;->I0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "preferences_pb"

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File extension for file: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " does not match required extension for Preferences file: preferences_pb"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Landroid/content/SharedPreferences;
    .locals 2

    iget v0, p0, Lg1/y;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lg1/y;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 8
    :pswitch_0
    check-cast p0, Lq8/k;

    .line 9
    iget-object p0, p0, Lq8/k;->e:Landroid/content/Context;

    const-string v0, "com.honeyspace.data.prefs"

    .line 10
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0

    .line 11
    :goto_0
    check-cast p0, Lv8/i0;

    .line 12
    iget-object p0, p0, Lv8/i0;->e:Landroid/content/Context;

    const-string v0, "com.sec.android.app.launcher.prefs.IconCache"

    .line 13
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x17
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 2

    iget v0, p0, Lg1/y;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lg1/y;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 108
    :pswitch_0
    check-cast p0, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 109
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 110
    :goto_0
    check-cast p0, Lp9/d;

    .line 111
    iget-object v0, p0, Lp9/d;->a:Landroid/content/Context;

    .line 112
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 113
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 114
    iget-object p0, p0, Lp9/d;->a:Landroid/content/Context;

    .line 115
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 2

    iget v0, p0, Lg1/y;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lg1/y;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 128
    :pswitch_0
    check-cast p0, Li8/g;

    .line 129
    iget-object p0, p0, Li8/g;->e:Landroid/content/Context;

    .line 130
    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 131
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    return-object p0

    .line 132
    :goto_0
    check-cast p0, Lj8/t;

    .line 133
    iget-object p0, p0, Lj8/t;->e:Landroid/content/Context;

    .line 134
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 135
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getGlobalSettingsDataSource()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0xf
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Integer;
    .locals 3

    iget v0, p0, Lg1/y;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lg1/y;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    check-cast p0, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "appWidgetId"

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 2
    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 3
    :goto_0
    check-cast p0, Lu4/d;

    .line 4
    iget-object v0, p0, Lu4/d;->s:Lu4/q;

    .line 5
    check-cast v0, Lu4/n;

    invoke-virtual {v0}, Lu4/n;->f()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v2

    .line 6
    iget-object p0, p0, Lu4/p;->k:Lcom/honeyspace/sdk/database/field/DisplayType;

    .line 7
    invoke-interface {v0, v2, p0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    sget-object v1, Lmm/n;->a:Lmm/n;

    iget v2, v0, Lg1/y;->e:I

    const-class v3, Lcom/honeyspace/common/di/SingletonEntryPoint;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v7, v0, Lg1/y;->h:Ljava/lang/Object;

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_4

    .line 14
    :pswitch_1
    invoke-virtual/range {p0 .. p0}, Lg1/y;->a()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v0

    return-object v0

    .line 15
    :pswitch_2
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()V

    return-object v1

    .line 16
    :pswitch_3
    check-cast v7, Lf9/y;

    invoke-static {v7}, Lf9/y;->a(Lf9/y;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 17
    :pswitch_4
    check-cast v7, Lcom/honeyspace/dexservice/SecondaryLauncher;

    .line 18
    iget-object v0, v7, Lcom/honeyspace/dexservice/SecondaryLauncher;->displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;

    if-eqz v0, :cond_0

    .line 19
    invoke-virtual {v0}, Lcom/honeyspace/common/utils/DisplayHelper;->getClassicDexDisplay()Landroid/view/Display;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, "displayHelper"

    .line 20
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    .line 21
    :pswitch_5
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    .line 22
    :pswitch_6
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    .line 23
    :pswitch_7
    invoke-virtual/range {p0 .. p0}, Lg1/y;->a()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v0

    return-object v0

    .line 24
    :pswitch_8
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()V

    return-object v1

    .line 25
    :pswitch_9
    new-instance v0, Lp8/m;

    check-cast v7, Lp8/w;

    .line 26
    iget-object v1, v7, Lp8/y;->i:Ljava/util/HashMap;

    .line 27
    new-instance v2, Lp8/s;

    invoke-direct {v2, v4, v7}, Lp8/s;-><init>(ILp8/w;)V

    new-instance v3, Lp8/s;

    const/4 v4, 0x2

    invoke-direct {v3, v4, v7}, Lp8/s;-><init>(ILp8/w;)V

    invoke-direct {v0, v1, v2, v3}, Lp8/m;-><init>(Ljava/util/HashMap;Lp8/s;Lp8/s;)V

    return-object v0

    .line 28
    :pswitch_a
    check-cast v7, Lj8/d1;

    .line 29
    iget-object v0, v7, Lj8/d1;->e:Landroid/content/Context;

    .line 30
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 31
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    return-object v0

    .line 32
    :pswitch_b
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v0

    return-object v0

    .line 33
    :pswitch_c
    check-cast v7, Lj8/h;

    .line 34
    iget-object v0, v7, Lj8/h;->e:Landroid/content/Context;

    .line 35
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 36
    invoke-static {v0, v3}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 37
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getCommonSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    return-object v0

    .line 38
    :pswitch_d
    check-cast v7, Li8/i;

    .line 39
    iget-object v0, v7, Li8/i;->k:Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    .line 40
    invoke-interface {v0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    return-object v0

    .line 41
    :pswitch_e
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v0

    return-object v0

    .line 42
    :pswitch_f
    new-instance v0, Lcom/honeyspace/ui/common/GridOccupancy;

    check-cast v7, Lu4/x0;

    invoke-virtual {v7}, Lu4/p;->g()I

    move-result v1

    invoke-virtual {v7}, Lu4/p;->h()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    return-object v0

    .line 43
    :pswitch_10
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 44
    :pswitch_11
    check-cast v7, Lcom/android/launcher3/LauncherProvider;

    invoke-virtual {v7}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lu4/o;

    .line 45
    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lu4/o;

    .line 46
    check-cast v0, Lgl/t;

    .line 47
    iget-object v0, v0, Lgl/t;->Y:Ljavax/inject/Provider;

    .line 48
    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lu4/n;

    return-object v0

    .line 49
    :pswitch_12
    check-cast v7, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;

    sget v0, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->s:I

    .line 50
    iget-object v0, v7, Lcom/android/homescreen/settings/HomeScreenSettingsActivity;->p:Lmm/j;

    .line 51
    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq4/z;

    .line 52
    check-cast v0, Lgl/q;

    .line 53
    iget-object v0, v0, Lgl/q;->x1:Ljavax/inject/Provider;

    .line 54
    invoke-interface {v0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/SPayHandler;

    return-object v0

    .line 55
    :pswitch_13
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    return-object v0

    .line 56
    :pswitch_14
    check-cast v7, Lp4/m;

    .line 57
    iget-object v0, v7, Lp4/m;->a:Landroid/content/Context;

    .line 58
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    .line 59
    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    .line 60
    invoke-interface {v0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object v0

    .line 61
    iget-object v1, v7, Lp4/m;->a:Landroid/content/Context;

    .line 62
    invoke-virtual {v1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/Display;->getDisplayId()I

    move-result v6

    :cond_1
    invoke-interface {v0, v6}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object v0

    const-class v1, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    .line 63
    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    .line 64
    invoke-interface {v0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getWhiteBgColorUpdater()Lcom/honeyspace/common/utils/whitebg/WhiteBgColorUpdater;

    move-result-object v0

    return-object v0

    .line 65
    :pswitch_15
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 66
    :pswitch_16
    check-cast v7, Ly3/m;

    .line 67
    iget-object v0, v7, Ly3/m;->c:Ly3/j;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v4, v6

    :goto_0
    if-nez v4, :cond_3

    .line 68
    sget-object v0, Ly3/u;->c:Ly3/u;

    goto :goto_1

    .line 69
    :cond_3
    sget-object v0, Ly3/k;->a:Ly3/k;

    .line 70
    iget-object v1, v7, Ly3/m;->b:Landroid/content/Context;

    .line 71
    invoke-virtual {v0, v1}, Ly3/k;->a(Landroid/content/Context;)Ly3/u;

    move-result-object v0

    :goto_1
    return-object v0

    .line 72
    :pswitch_17
    check-cast v7, Ll3/g;

    .line 73
    iget-object v0, v7, Ll3/g;->h:Ljava/lang/String;

    const/16 v1, 0x14

    if-eqz v0, :cond_4

    .line 74
    iget-boolean v0, v7, Ll3/g;->j:Z

    if-eqz v0, :cond_4

    .line 75
    new-instance v0, Ljava/io/File;

    .line 76
    iget-object v2, v7, Ll3/g;->e:Landroid/content/Context;

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v2}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "context.noBackupFilesDir"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    iget-object v3, v7, Ll3/g;->h:Ljava/lang/String;

    .line 79
    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    new-instance v2, Ll3/f;

    .line 81
    iget-object v9, v7, Ll3/g;->e:Landroid/content/Context;

    .line 82
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    .line 83
    new-instance v11, Lj4/c;

    invoke-direct {v11, v1, v5}, Lj4/c;-><init>(ILjava/lang/Object;)V

    .line 84
    iget-object v12, v7, Ll3/g;->i:Lf3/i0;

    .line 85
    iget-boolean v13, v7, Ll3/g;->k:Z

    move-object v8, v2

    .line 86
    invoke-direct/range {v8 .. v13}, Ll3/f;-><init>(Landroid/content/Context;Ljava/lang/String;Lj4/c;Lf3/i0;Z)V

    goto :goto_2

    .line 87
    :cond_4
    new-instance v2, Ll3/f;

    .line 88
    iget-object v15, v7, Ll3/g;->e:Landroid/content/Context;

    .line 89
    iget-object v0, v7, Ll3/g;->h:Ljava/lang/String;

    .line 90
    new-instance v3, Lj4/c;

    invoke-direct {v3, v1, v5}, Lj4/c;-><init>(ILjava/lang/Object;)V

    .line 91
    iget-object v1, v7, Ll3/g;->i:Lf3/i0;

    .line 92
    iget-boolean v4, v7, Ll3/g;->k:Z

    move-object v14, v2

    move-object/from16 v16, v0

    move-object/from16 v17, v3

    move-object/from16 v18, v1

    move/from16 v19, v4

    .line 93
    invoke-direct/range {v14 .. v19}, Ll3/f;-><init>(Landroid/content/Context;Ljava/lang/String;Lj4/c;Lf3/i0;Z)V

    .line 94
    :goto_2
    iget-boolean v0, v7, Ll3/g;->m:Z

    .line 95
    invoke-virtual {v2, v0}, Landroid/database/sqlite/SQLiteOpenHelper;->setWriteAheadLoggingEnabled(Z)V

    return-object v2

    .line 96
    :pswitch_18
    check-cast v7, Lk/d;

    .line 97
    invoke-virtual {v7}, Lk/d;->d()Lk3/j;

    move-result-object v0

    return-object v0

    .line 98
    :pswitch_19
    check-cast v7, Ll2/e;

    .line 99
    iget-object v0, v7, Ll2/e;->a:Li2/b;

    .line 100
    invoke-virtual {v0, v6}, Li2/b;->a(I)Ljava/util/List;

    move-result-object v0

    .line 101
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 102
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ln2/d;

    .line 103
    invoke-interface {v2}, Ln2/b;->f()Ln2/c;

    move-result-object v3

    invoke-interface {v2}, Ln2/d;->getLabel()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_5
    return-object v1

    .line 104
    :pswitch_1a
    new-instance v0, Lb2/d;

    check-cast v7, Landroidx/picker/controller/strategy/LimitedSelectStrategy;

    invoke-virtual {v7}, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->getItemLimitedSize()I

    move-result v1

    invoke-direct {v0, v1}, Lb2/d;-><init>(I)V

    return-object v0

    .line 105
    :pswitch_1b
    invoke-virtual/range {p0 .. p0}, Lg1/y;->b()Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 106
    :pswitch_1c
    invoke-virtual/range {p0 .. p0}, Lg1/y;->b()Ljava/io/File;

    move-result-object v0

    return-object v0

    .line 107
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lg1/y;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_0
        :pswitch_e
        :pswitch_d
        :pswitch_c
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
    .end packed-switch
.end method

.method public final invoke()V
    .locals 4

    iget v0, p0, Lg1/y;->e:I

    iget-object p0, p0, Lg1/y;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 116
    :pswitch_0
    check-cast p0, Lcom/honeyspace/core/repository/y;

    const/4 v0, 0x0

    .line 117
    invoke-virtual {p0, v0}, Lcom/honeyspace/core/repository/y;->b(Z)V

    return-void

    .line 118
    :goto_0
    check-cast p0, Lf9/b2;

    .line 119
    iget-object v0, p0, Lf9/b2;->g:Landroid/support/v4/media/r;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Landroid/support/v4/media/r;->a()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_1

    :cond_0
    move-object v0, v1

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "disconnectMediaBrowser "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lf9/b2;->d:Ljava/lang/String;

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    iget-object p0, p0, Lf9/b2;->g:Landroid/support/v4/media/r;

    if-eqz p0, :cond_2

    .line 122
    invoke-virtual {p0}, Landroid/support/v4/media/r;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 123
    iget-object p0, p0, Landroid/support/v4/media/r;->a:Landroid/support/v4/media/h;

    iget-object v0, p0, Landroid/support/v4/media/f;->g:Landroid/support/v4/media/n;

    if-eqz v0, :cond_1

    .line 124
    iget-object v2, p0, Landroid/support/v4/media/f;->h:Landroid/os/Messenger;

    if-eqz v2, :cond_1

    const/4 v3, 0x7

    .line 125
    :try_start_0
    invoke-virtual {v0, v3, v1, v2}, Landroid/support/v4/media/n;->s(ILandroid/os/Bundle;Landroid/os/Messenger;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string v0, "MediaBrowserCompat"

    const-string v1, "Remote error unregistering client messenger."

    .line 126
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    :cond_1
    :goto_2
    iget-object p0, p0, Landroid/support/v4/media/f;->b:Landroid/media/browse/MediaBrowser;

    invoke-virtual {p0}, Landroid/media/browse/MediaBrowser;->disconnect()V

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_0
    .end packed-switch
.end method
