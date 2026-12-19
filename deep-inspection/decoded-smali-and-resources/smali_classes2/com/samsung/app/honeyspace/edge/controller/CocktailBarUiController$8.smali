.class Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private configurationChanged(Landroid/content/res/Configuration;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lhk/y;->i(Landroid/content/Context;)Z

    move-result v2

    const-string v3, "Edge.CocktailBarUiController"

    if-eqz v2, :cond_2

    const-string v2, "callOnConfigurationChanged: skip by dex"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v2, Lxj/a;->i:Z

    if-eqz v2, :cond_0

    invoke-static/range {p1 .. p1}, Lhk/y;->k(Landroid/content/res/Configuration;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->h(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->setUiState(I)V

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v2

    iget v2, v2, Lhk/e;->a:I

    iget v4, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v2, v4, :cond_3

    move v2, v6

    goto :goto_0

    :cond_3
    move v2, v5

    :goto_0
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v4

    iget v4, v4, Lhk/e;->c:I

    iget v7, v1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    if-eq v4, v7, :cond_4

    move v4, v6

    goto :goto_1

    :cond_4
    move v4, v5

    :goto_1
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v7

    iget v7, v7, Lhk/e;->b:I

    iget v8, v1, Landroid/content/res/Configuration;->densityDpi:I

    if-eq v7, v8, :cond_5

    move v7, v6

    goto :goto_2

    :cond_5
    move v7, v5

    :goto_2
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v8

    iget-boolean v8, v8, Lhk/e;->h:Z

    iget-object v9, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v9}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v9

    invoke-static {v9}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result v9

    if-eq v8, v9, :cond_6

    move v8, v6

    goto :goto_3

    :cond_6
    move v8, v5

    :goto_3
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v9

    iget-boolean v9, v9, Lhk/e;->g:Z

    iget-object v10, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v10}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    const-string v11, "navigation_bar_gesture_while_hidden"

    invoke-static {v10, v11, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v10

    if-ne v10, v6, :cond_7

    move v10, v6

    goto :goto_4

    :cond_7
    move v10, v5

    :goto_4
    if-eq v9, v10, :cond_8

    move v9, v6

    goto :goto_5

    :cond_8
    move v9, v5

    :goto_5
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v10

    iget v10, v10, Lhk/e;->d:I

    iget v11, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    if-eq v10, v11, :cond_9

    move v10, v6

    goto :goto_6

    :cond_9
    move v10, v5

    :goto_6
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v11

    iget v11, v11, Lhk/e;->e:I

    iget v12, v1, Landroid/content/res/Configuration;->screenWidthDp:I

    if-eq v11, v12, :cond_a

    move v11, v6

    goto :goto_7

    :cond_a
    move v11, v5

    :goto_7
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v12

    iget v12, v12, Lhk/e;->j:I

    sget-object v13, Ltm/a;->o:Lbk/a;

    if-nez v13, :cond_b

    new-instance v13, Lbk/a;

    const/4 v14, 0x5

    invoke-direct {v13, v14}, Lbk/a;-><init>(I)V

    sput-object v13, Ltm/a;->o:Lbk/a;

    :cond_b
    sget-object v13, Ltm/a;->o:Lbk/a;

    invoke-virtual {v13, v1}, Lbk/a;->a(Ljava/lang/Object;)I

    move-result v13

    if-eq v12, v13, :cond_c

    move v12, v6

    goto :goto_8

    :cond_c
    move v12, v5

    :goto_8
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v13

    iget v13, v13, Lhk/e;->f:I

    iget v14, v1, Landroid/content/res/Configuration;->fontWeightAdjustment:I

    if-eq v13, v14, :cond_d

    move v13, v6

    goto :goto_9

    :cond_d
    move v13, v5

    :goto_9
    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v14

    iget-boolean v14, v14, Lhk/e;->k:Z

    invoke-static/range {p1 .. p1}, Lhk/y;->k(Landroid/content/res/Configuration;)Z

    move-result v15

    if-eq v14, v15, :cond_e

    iget-object v14, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v14}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v14}, Lhi/a;->r0(Landroid/content/Context;)Z

    move-result v14

    if-eqz v14, :cond_e

    iget-object v14, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v14}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v14

    invoke-static {v14}, Lhi/a;->l0(Landroid/content/Context;)Z

    move-result v14

    if-nez v14, :cond_e

    move v14, v6

    goto :goto_a

    :cond_e
    move v14, v5

    :goto_a
    if-nez v7, :cond_11

    if-nez v4, :cond_11

    if-nez v8, :cond_11

    if-nez v9, :cond_11

    if-nez v2, :cond_f

    if-nez v11, :cond_11

    :cond_f
    if-nez v12, :cond_11

    if-nez v13, :cond_11

    if-eqz v14, :cond_10

    goto :goto_b

    :cond_10
    move v12, v5

    goto :goto_c

    :cond_11
    :goto_b
    move v12, v6

    :goto_c
    if-nez v2, :cond_12

    if-eqz v12, :cond_13

    :cond_12
    move v5, v6

    :cond_13
    if-nez v5, :cond_14

    if-eqz v10, :cond_14

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {}, Lhk/e;->a()Lhk/e;

    move-result-object v6

    iget v6, v6, Lhk/e;->d:I

    iget v15, v1, Landroid/content/res/Configuration;->screenHeightDp:I

    sub-int/2addr v6, v15

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    invoke-static {v5, v6}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->i(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;I)Z

    move-result v5

    if-eqz v5, :cond_14

    const-string v2, "TaskbarHideWithTouchHold is executed"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->m(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/content/res/Configuration;)V

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->l(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/content/res/Configuration;)V

    return-void

    :cond_14
    if-nez v12, :cond_16

    if-nez v2, :cond_15

    if-eqz v10, :cond_15

    goto :goto_d

    :cond_15
    const/4 v5, 0x0

    goto :goto_e

    :cond_16
    :goto_d
    const/4 v5, 0x1

    :goto_e
    if-nez v2, :cond_18

    if-eqz v5, :cond_17

    goto :goto_f

    :cond_17
    const/4 v6, 0x0

    goto :goto_10

    :cond_18
    :goto_f
    const/4 v6, 0x1

    :goto_10
    if-eqz v8, :cond_19

    iget-object v12, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v12}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v12

    invoke-static {v12}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->getInstance(Landroid/content/Context;)Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;

    move-result-object v12

    invoke-virtual {v12}, Lcom/samsung/app/honeyspace/edge/controller/blur/CocktailBlurManager;->onNightModeChanged()V

    iget-object v12, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v12}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v12

    const-string v15, "appsedge_pref"

    const/4 v1, 0x0

    invoke-virtual {v12, v15, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v12, "reload_icon_cache"

    const/4 v15, 0x1

    invoke-interface {v1, v12, v15}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_19
    if-eqz v6, :cond_1f

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v12, "onConfigurationChanged : orientation = "

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " densityDpi = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " sw = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " darkMode = "

    const-string v7, " navigation = "

    invoke-static {v1, v4, v2, v8, v7}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v2, " h = "

    const-string v7, " w = "

    invoke-static {v1, v9, v2, v10, v7}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v2, " fontWeight = "

    const-string v7, " folded in smartview = "

    invoke-static {v1, v11, v2, v13, v7}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v5, :cond_1a

    sget-boolean v1, Lxj/a;->i:Z

    if-eqz v1, :cond_1b

    :cond_1a
    invoke-static {}, Lhk/f;->b()Lhk/f;

    move-result-object v1

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lhk/f;->c(Landroid/content/Context;)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v4}, Lk9/c;->l0(Landroid/content/Context;Z)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lk9/c;->j0(Landroid/content/Context;)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lhk/p;->a(Landroid/content/Context;)V

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lk9/c;->P0(Landroid/content/Context;)V

    :cond_1b
    if-eqz v5, :cond_1c

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->j(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)V

    move-object/from16 v1, p1

    goto/16 :goto_14

    :cond_1c
    move-object/from16 v1, p1

    iget v2, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1d

    sget-boolean v2, Lxj/a;->i:Z

    if-eqz v2, :cond_25

    :cond_1d
    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->e(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->initSipValues()V

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->e(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    move-result-object v2

    const/16 v3, 0x12c

    invoke-virtual {v2, v1, v3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->sendPanelConfigChanged(Landroid/content/res/Configuration;I)V

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->h(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->getCurrentUiState()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1e

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initTriggerContainer()V

    :cond_1e
    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->initView()V

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->f(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->updateActivatePanelView()V

    goto :goto_14

    :cond_1f
    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->g(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lwk/i;

    move-result-object v2

    iget-object v3, v2, Lwk/i;->d:Ldl/c;

    if-nez v3, :cond_20

    goto :goto_13

    :cond_20
    iget v3, v3, Ldl/c;->i:I

    iget-object v4, v2, Lwk/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x0

    :goto_11
    if-ge v7, v5, :cond_24

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcl/d;

    if-nez v8, :cond_21

    goto :goto_12

    :cond_21
    invoke-virtual {v8}, Lcl/d;->getCocktail()Lcom/samsung/android/cocktailbar/Cocktail;

    move-result-object v9

    if-nez v9, :cond_22

    goto :goto_12

    :cond_22
    if-ne v3, v7, :cond_23

    invoke-virtual {v8, v1}, Lcl/d;->y(Landroid/content/res/Configuration;)V

    goto :goto_12

    :cond_23
    iget-object v9, v2, Lwk/i;->h:Lwk/o;

    invoke-virtual {v9, v8, v1}, Lwk/o;->a(Lcl/d;Landroid/content/res/Configuration;)V

    :goto_12
    add-int/lit8 v7, v7, 0x1

    goto :goto_11

    :cond_24
    :goto_13
    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->f(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v2

    if-eqz v2, :cond_25

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->f(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/panelcontainer/PanelContainerController;->onConfigurationChanged()V

    :cond_25
    :goto_14
    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->h(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    if-nez v6, :cond_26

    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->e(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiHandler;->sendPanelConfigChanged(Landroid/content/res/Configuration;I)V

    goto :goto_15

    :cond_26
    iget-object v2, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v2, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->m(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/content/res/Configuration;)V

    :goto_15
    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v0, v1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->l(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;Landroid/content/res/Configuration;)V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->this$0:Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;->d(Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lhk/j;->j(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "Edge.CocktailBarUiController:onConfigurationChanged"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/CocktailBarUiController$8;->configurationChanged(Landroid/content/res/Configuration;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method
