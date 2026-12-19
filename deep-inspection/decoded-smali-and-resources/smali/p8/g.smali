.class public final synthetic Lp8/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p3, p0, Lp8/g;->a:I

    iput-object p1, p0, Lp8/g;->b:Ljava/lang/Object;

    iput-object p2, p0, Lp8/g;->c:Ljava/lang/Object;

    iput-object p4, p0, Lp8/g;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 18

    move-object/from16 v0, p0

    iget v1, v0, Lp8/g;->a:I

    const-string v2, "this$0"

    iget-object v3, v0, Lp8/g;->d:Ljava/lang/Object;

    iget-object v4, v0, Lp8/g;->c:Ljava/lang/Object;

    iget-object v0, v0, Lp8/g;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    check-cast v0, Lp8/j;

    check-cast v4, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    check-cast v3, Lq8/g;

    move-object/from16 v1, p1

    check-cast v1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$RestoreLayoutInfo;

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$generatedComponentManager"

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$honeySpaceComponentManager"

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$RestoreLayoutInfo;->mPath:Ljava/lang/String;

    iget-object v5, v1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$RestoreLayoutInfo;->mFileName:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "RestoreLayoutInfo : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v5, v0, Lp8/j;->h:Ljava/util/HashMap;

    invoke-virtual {v5, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lp8/x;

    if-eqz v2, :cond_3

    iget-object v2, v2, Lp8/x;->b:Lcom/sec/android/app/launcher/plugins/Plugin;

    instance-of v5, v2, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    check-cast v2, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;

    goto :goto_0

    :cond_0
    move-object v2, v6

    :goto_0
    if-eqz v2, :cond_3

    iget-object v5, v0, Lp8/j;->e:Landroid/content/Context;

    const-string v7, "com.honeyspace.data.prefs"

    const/4 v8, 0x0

    invoke-virtual {v5, v7, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v9, "context.getSharedPrefere\u2026ATE\n                    )"

    invoke-static {v7, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v9, "AutoBackupFile"

    iget-object v10, v1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$RestoreLayoutInfo;->mFileName:Ljava/lang/String;

    invoke-interface {v7, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v7, Lj8/i0;

    invoke-direct {v7, v5}, Lj8/i0;-><init>(Landroid/content/Context;)V

    sget-object v12, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v13, v1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$RestoreLayoutInfo;->mPath:Ljava/lang/String;

    const-string v5, "it.mPath"

    invoke-static {v13, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "HomeStar"

    const/4 v15, 0x0

    sget-object v16, Lj8/j0;->j:Lj8/j0;

    const/16 v17, 0x8

    move-object v11, v7

    invoke-static/range {v11 .. v17}, Lj8/i0;->a(Lj8/i0;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Ljava/lang/String;ZLum/c;I)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    sget-object v9, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v9}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v9

    if-eqz v9, :cond_1

    sget-object v12, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v13, v1, Lcom/sec/android/app/launcher/plugins/model/BackupLayout$RestoreLayoutInfo;->mPath:Ljava/lang/String;

    invoke-static {v13, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "HomeStar"

    const/4 v15, 0x0

    sget-object v16, Lj8/j0;->k:Lj8/j0;

    const/16 v17, 0x8

    move-object v11, v7

    invoke-static/range {v11 .. v17}, Lj8/i0;->a(Lj8/i0;Lcom/honeyspace/sdk/database/field/DisplayType;Ljava/lang/String;Ljava/lang/String;ZLum/c;I)Lcom/honeyspace/common/utils/BnrUtils$BnrResult;

    :cond_1
    const/4 v1, 0x1

    invoke-static {v4, v8, v1, v6}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-class v4, Lj8/u;

    invoke-static {v1, v4}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj8/u;

    check-cast v1, Lgl/q;

    iget-object v1, v1, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object v4, v0, Lp8/j;->i:Lum/a;

    invoke-interface {v4}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    if-eqz v7, :cond_2

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lp8/i;

    invoke-direct {v10, v1, v0, v3, v6}, Lp8/i;-><init>(Lcom/honeyspace/common/di/HoneySpaceInfo;Lp8/j;Lq8/g;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    invoke-interface {v2}, Lcom/sec/android/app/launcher/plugins/model/BackupLayout;->restoreComplete()V

    :cond_3
    return-void

    :goto_1
    check-cast v0, Ljava/util/List;

    check-cast v4, Lmd/k;

    check-cast v3, Ljava/util/List;

    move-object/from16 v1, p1

    check-cast v1, Lmd/b;

    sget v5, Lmd/k;->s:I

    const-string v5, "$userList"

    invoke-static {v0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "$items"

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "key"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v1, Lmd/b;->b:Landroid/os/UserHandle;

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "makeAppInfoFromPendingList : wrong key state - "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    const-string v0, "context"

    iget-object v4, v4, Lmd/l;->e:Landroid/content/Context;

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    iget-object v1, v1, Lmd/b;->a:Ljava/lang/String;

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v4, "launcherapps"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type android.content.pm.LauncherApps"

    invoke-static {v0, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/content/pm/LauncherApps;

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v0

    const-string v1, "launcherApps.getActivityList(packageName, user)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
