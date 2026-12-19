.class public final Ls9/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final c:Lf9/f;

.field public final d:Lw9/i;

.field public final e:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final f:Ljava/lang/String;

.field public g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lf9/f;Lw9/i;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appGridManager"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageIconMaker"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls9/g;->a:Landroid/content/Context;

    iput-object p2, p0, Ls9/g;->b:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p3, p0, Ls9/g;->c:Lf9/f;

    iput-object p4, p0, Ls9/g;->d:Lw9/i;

    iput-object p5, p0, Ls9/g;->e:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    const-string p1, "CardBuildContext"

    iput-object p1, p0, Ls9/g;->f:Ljava/lang/String;

    const/4 p1, 0x2

    iput p1, p0, Ls9/g;->g:I

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/ComponentName;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    const-string v0, "componentName.packageName"

    iget-object v1, p0, Ls9/g;->a:Landroid/content/Context;

    instance-of v2, p4, Ls9/f;

    if-eqz v2, :cond_0

    move-object v2, p4

    check-cast v2, Ls9/f;

    iget v3, v2, Ls9/f;->k:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ls9/f;->k:I

    goto :goto_0

    :cond_0
    new-instance v2, Ls9/f;

    invoke-direct {v2, p0, p4}, Ls9/f;-><init>(Ls9/g;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v2, Ls9/f;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Ls9/f;->k:I

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v5, :cond_1

    iget-object p1, v2, Ls9/f;->h:Landroid/content/ComponentName;

    iget-object p0, v2, Ls9/f;->e:Ls9/g;

    :try_start_0
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_6

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_1
    const-string p4, "launcherapps"

    invoke-virtual {v1, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p4

    const-string v4, "null cannot be cast to non-null type android.content.pm.LauncherApps"

    invoke-static {p4, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p4, Landroid/content/pm/LauncherApps;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v6, p2}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {p4, v4, v6}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p4

    const/4 v4, 0x0

    if-eqz p4, :cond_5

    invoke-interface {p4}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {p4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_4
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v6}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move p4, v5

    goto :goto_2

    :cond_5
    :goto_1
    move p4, v4

    :goto_2
    if-nez p2, :cond_6

    move-object v6, v1

    goto :goto_3

    :cond_6
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {p2}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v7

    invoke-virtual {v1, v6, v4, v7}, Landroid/content/Context;->semCreatePackageContextAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/Context;

    move-result-object v6

    :goto_3
    iget-object v7, p0, Ls9/g;->e:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    sget-object v8, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getCOLOR_THEME_APP_ICON()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v8

    invoke-interface {v7, v8}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-nez v7, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-ne v7, v5, :cond_8

    move v7, v5

    goto :goto_5

    :cond_8
    :goto_4
    move v7, v4

    :goto_5
    const-string v8, "contextAsUser.packageManager"

    iget-object v9, p0, Ls9/g;->d:Lw9/i;

    if-eqz p3, :cond_9

    if-nez v7, :cond_9

    :try_start_2
    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-static {p2, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    iget p3, p3, Landroid/content/res/Configuration;->densityDpi:I

    invoke-virtual {v9, p2, p1, p3}, Lw9/i;->e(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;I)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object p0

    return-object p0

    :cond_9
    if-nez p4, :cond_a

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-static {p2, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, p1, p2}, Lw9/i;->a(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object p0

    return-object p0

    :cond_a
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p3}, Lhi/a;->i0(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_b

    iget-object p2, p0, Ls9/g;->f:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isLiveIconApp "

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const-string p3, "context.packageManager"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, p2, p3}, Lw9/i;->b(Landroid/content/pm/PackageManager;Ljava/lang/String;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object p0

    return-object p0

    :cond_b
    new-instance p3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    sget-object p4, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {p4, p2}, Lcom/honeyspace/sdk/UserHandleWrapper;->getUserHandle(I)Landroid/os/UserHandle;

    move-result-object p2

    invoke-direct {p3, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iget-object p2, p0, Ls9/g;->b:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p2

    iput-object p0, v2, Ls9/f;->e:Ls9/g;

    iput-object p1, v2, Ls9/f;->h:Landroid/content/ComponentName;

    iput v5, v2, Ls9/f;->k:I

    invoke-interface {p2, p3, v4, v2}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v3, :cond_c

    return-object v3

    :cond_c
    :goto_6
    check-cast p4, Lcom/honeyspace/sdk/source/entity/IconAndLabel;
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object p4

    :catch_0
    move-exception p1

    iget-object p0, p0, Ls9/g;->f:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "getAppIconAndLabel exception : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :catch_1
    iget-object p0, p0, Ls9/g;->f:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "getAppIconAndLabel: use package icon "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7
    const/4 p0, 0x0

    return-object p0
.end method

.method public final b()I
    .locals 3

    iget v0, p0, Ls9/g;->g:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Ls9/g;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0b0022

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    :goto_1
    return v2
.end method

.method public final c(Landroid/content/Context;Lc9/w0;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ls9/g;->d:Lw9/i;

    if-eqz p3, :cond_1

    iget-object p0, p2, Lc9/w0;->j:Landroid/content/ComponentName;

    if-nez p0, :cond_0

    new-instance p0, Landroid/content/ComponentName;

    iget-object p3, p2, Lc9/w0;->f:Ljava/lang/String;

    iget-object p2, p2, Lc9/w0;->g:Ljava/lang/String;

    invoke-direct {p0, p3, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const-string p3, "context.packageManager"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->densityDpi:I

    invoke-virtual {v0, p2, p0, p1}, Lw9/i;->e(Landroid/content/pm/PackageManager;Landroid/content/ComponentName;I)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-virtual {v0, p1, p2, p0, p4}, Lw9/i;->f(Landroid/content/Context;Lc9/w0;Ls9/g;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
