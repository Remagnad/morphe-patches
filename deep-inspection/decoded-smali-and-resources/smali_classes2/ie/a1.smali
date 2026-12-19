.class public final Lie/a1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .locals 0

    iput p2, p0, Lie/a1;->e:I

    iput-object p1, p0, Lie/a1;->h:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;
    .locals 2

    iget v0, p0, Lie/a1;->e:I

    const-class v1, Lof/p;

    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lof/p;

    check-cast p0, Lgl/t;

    iget-object p0, p0, Lgl/t;->N0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    return-object p0

    :goto_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lof/p;

    check-cast p0, Lgl/t;

    iget-object p0, p0, Lgl/t;->N0:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    return-object p0

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Lcom/honeyspace/common/log/SALogging;
    .locals 2

    iget v0, p0, Lie/a1;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 24
    :pswitch_1
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 25
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_2
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 27
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 28
    :goto_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 29
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final invoke()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 2

    iget v0, p0, Lie/a1;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 10
    :sswitch_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 11
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 12
    :sswitch_1
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 13
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 14
    :goto_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 15
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_1
        0x10 -> :sswitch_0
    .end sparse-switch
.end method

.method public final invoke()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 2

    iget v0, p0, Lie/a1;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 16
    :sswitch_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 17
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getCommonSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    .line 18
    :sswitch_1
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 19
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getCommonSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    .line 20
    :sswitch_2
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 21
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getCommonSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    .line 22
    :goto_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 23
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getCommonSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x5 -> :sswitch_2
        0x8 -> :sswitch_1
        0xa -> :sswitch_0
    .end sparse-switch
.end method

.method public final invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;
    .locals 2

    iget v0, p0, Lie/a1;->e:I

    const-class v1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    .line 1
    :pswitch_1
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 2
    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    .line 3
    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;->getRecentStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 4
    :pswitch_2
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 5
    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    .line 6
    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;->getRecentStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 7
    :goto_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 8
    invoke-static {p0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;

    .line 9
    invoke-interface {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStylerEntryPoint;->getRecentStyler()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 5

    iget v0, p0, Lie/a1;->e:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 30
    :pswitch_0
    new-instance v0, Lqh/a;

    .line 31
    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context.applicationContext"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    new-instance v3, Lzf/b;

    invoke-direct {v3, v1}, Lzf/b;-><init>(Landroid/content/Context;)V

    .line 33
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    new-instance v1, Lzf/c;

    invoke-direct {v1, p0}, Lzf/c;-><init>(Landroid/content/Context;)V

    .line 35
    invoke-direct {v0, v3, v1}, Lqh/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 36
    :pswitch_1
    new-instance v0, Lt5/e;

    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "context.applicationContext"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lt5/e;-><init>(Landroid/content/Context;I)V

    return-object v0

    .line 37
    :pswitch_2
    new-instance v0, Lqh/a;

    .line 38
    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context.applicationContext"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    new-instance v4, Lzf/b;

    invoke-direct {v4, v3}, Lzf/b;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    new-instance v2, Lzf/c;

    invoke-direct {v2, p0}, Lzf/c;-><init>(Landroid/content/Context;)V

    .line 43
    invoke-direct {v0, v1, v4, v2}, Lqh/a;-><init>(Landroid/content/Context;Lzf/b;Lzf/c;)V

    return-object v0

    .line 44
    :pswitch_3
    new-instance v0, Lqh/a;

    .line 45
    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context.applicationContext"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    new-instance v3, Lzf/b;

    invoke-direct {v3, v1}, Lzf/b;-><init>(Landroid/content/Context;)V

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    new-instance v1, Lzf/c;

    invoke-direct {v1, p0}, Lzf/c;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-direct {v0, v3, v1}, Lqh/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 50
    :pswitch_4
    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "context.applicationContext"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    sget-object v0, Lcg/b;->c:Lcg/b;

    if-nez v0, :cond_0

    .line 52
    const-class v0, Lcg/b;

    invoke-static {v0}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    .line 53
    monitor-enter v0

    .line 54
    :try_start_0
    new-instance v1, Lcg/b;

    .line 55
    new-instance v2, Lzf/b;

    invoke-direct {v2, p0}, Lzf/b;-><init>(Landroid/content/Context;)V

    .line 56
    invoke-direct {v1, v2}, Lcg/b;-><init>(Lzf/b;)V

    .line 57
    sput-object v1, Lcg/b;->c:Lcg/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 59
    :cond_0
    :goto_0
    sget-object p0, Lcg/b;->c:Lcg/b;

    return-object p0

    .line 60
    :pswitch_5
    new-instance v0, Lbg/b;

    .line 61
    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "context.applicationContext"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    new-instance v1, Lzf/b;

    invoke-direct {v1, p0}, Lzf/b;-><init>(Landroid/content/Context;)V

    .line 63
    invoke-direct {v0, v1}, Lbg/b;-><init>(Lzf/b;)V

    return-object v0

    .line 64
    :pswitch_6
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 65
    :pswitch_7
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 66
    :pswitch_8
    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 67
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getBackgroundUtils()Lcom/honeyspace/sdk/BackgroundUtils;

    move-result-object p0

    return-object p0

    .line 68
    :pswitch_9
    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 69
    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 70
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p0

    return-object p0

    .line 71
    :pswitch_a
    invoke-virtual {p0}, Lie/a1;->a()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    move-result-object p0

    return-object p0

    .line 72
    :pswitch_b
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    .line 73
    :pswitch_c
    invoke-virtual {p0}, Lie/a1;->a()Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;

    move-result-object p0

    return-object p0

    .line 74
    :pswitch_d
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    .line 75
    :pswitch_e
    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 76
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    return-object p0

    .line 77
    :pswitch_f
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    .line 78
    :pswitch_10
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 79
    :pswitch_11
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 80
    :pswitch_12
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p0

    return-object p0

    .line 81
    :pswitch_13
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 82
    :pswitch_14
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 83
    :pswitch_15
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 84
    :pswitch_16
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 85
    :pswitch_17
    invoke-virtual {p0}, Lie/a1;->invoke()Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    move-result-object p0

    return-object p0

    .line 86
    :goto_1
    new-instance v0, Lgg/b;

    .line 87
    iget-object p0, p0, Lie/a1;->h:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context.applicationContext"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    new-instance v3, Lzf/b;

    invoke-direct {v3, v1}, Lzf/b;-><init>(Landroid/content/Context;)V

    .line 89
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    new-instance v1, Lzf/c;

    invoke-direct {v1, p0}, Lzf/c;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-direct {v0, v3, v1}, Lgg/b;-><init>(Lzf/b;Lzf/c;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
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
        :pswitch_0
    .end packed-switch
.end method
