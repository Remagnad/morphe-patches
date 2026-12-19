.class public Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;
.super Landroid/content/ContentProvider;
.source "SourceFile"


# static fields
.field public static final i:Landroid/net/Uri;


# instance fields
.field public e:I

.field public h:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "content://com.samsung.app.honeyspace.edge.settings.cocktailbaruicontrollerprovider"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->i:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Bundle;)V
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v1, "provider"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method public final call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->hashCode()I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v10, 0x6

    const/4 v11, 0x5

    const-string v12, "startResizePanelViewDown"

    const-string v13, "stopResizePanelViewDown"

    const/4 v14, 0x1

    sparse-switch v5, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    :try_start_1
    const-string v5, "setScreenState"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/16 v5, 0xa

    goto/16 :goto_1

    :sswitch_1
    const-string v5, "resumePanelCloseOnCompassCalibration"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/16 v5, 0x8

    goto/16 :goto_1

    :sswitch_2
    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v11

    goto :goto_1

    :sswitch_3
    const-string v5, "showMediaPermissionDialog"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/16 v5, 0x9

    goto :goto_1

    :sswitch_4
    const-string v5, "setPanelViewVisible"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v7

    goto :goto_1

    :sswitch_5
    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v10

    goto :goto_1

    :sswitch_6
    const-string v5, "pausePanelCloseOnCompassCalibration"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x7

    goto :goto_1

    :sswitch_7
    const-string v5, "closeCocktailPanel"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v14

    goto :goto_1

    :sswitch_8
    const-string v5, "hidePanelView"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x2

    goto :goto_1

    :sswitch_9
    const-string v5, "openCocktailPanel"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v6

    goto :goto_1

    :sswitch_a
    const-string v5, "showPanelView"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_0

    const/4 v5, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v5, -0x1

    :goto_1
    const-string v15, "setCompassCalibratingState"

    const-string v8, "delay"

    const-string v9, "Edge.CocktailBarUiControllerProvider"

    packed-switch v5, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    :try_start_2
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lcom/honeyspace/ui/common/widget/a;

    const/16 v7, 0x1d

    invoke-direct {v6, v7, v2}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_5

    :pswitch_1
    const-string v5, "showMediaPermissionDialog: "

    invoke-static {v9, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {p0 .. p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6}, Landroid/content/Intent;-><init>()V

    new-instance v7, Landroid/content/ComponentName;

    const-class v8, Lcom/samsung/app/honeyspace/edge/CocktailBarPermissionActivity;

    invoke-direct {v7, v5, v8}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 v7, 0x10000

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const v7, 0x8000

    invoke-virtual {v6, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v7, 0x10000000

    invoke-virtual {v6, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v5, v6}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_5

    :pswitch_2
    const-string v5, "resumePanelCloseOnCompassCalibration: "

    invoke-static {v9, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v5, Lk9/a;->m:Lzj/a;

    if-nez v5, :cond_1

    invoke-static {v15}, Lk9/a;->u0(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_1
    sput-boolean v6, Lk9/a;->n:Z

    goto/16 :goto_5

    :pswitch_3
    const-string v5, "pausePanelCloseOnCompassCalibration: "

    invoke-static {v9, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v5, Lk9/a;->m:Lzj/a;

    if-nez v5, :cond_2

    invoke-static {v15}, Lk9/a;->u0(Ljava/lang/String;)V

    goto/16 :goto_5

    :cond_2
    sput-boolean v14, Lk9/a;->n:Z

    goto/16 :goto_5

    :pswitch_4
    if-nez v2, :cond_3

    iput v6, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->e:I

    goto :goto_2

    :cond_3
    invoke-virtual {v2, v8, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->e:I

    :goto_2
    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->a(Landroid/os/Bundle;)V

    invoke-static {v9, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    if-nez v5, :cond_4

    goto/16 :goto_5

    :cond_4
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lyk/a;

    invoke-direct {v6, v0, v10}, Lyk/a;-><init>(Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;I)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_5

    :pswitch_5
    if-nez v2, :cond_5

    iput v6, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->e:I

    goto :goto_3

    :cond_5
    invoke-virtual {v2, v8, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->e:I

    :goto_3
    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->a(Landroid/os/Bundle;)V

    invoke-static {v9, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    if-nez v5, :cond_6

    goto/16 :goto_5

    :cond_6
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lyk/a;

    invoke-direct {v6, v0, v11}, Lyk/a;-><init>(Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;I)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_5

    :pswitch_6
    if-nez v2, :cond_7

    iput v6, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->e:I

    goto :goto_4

    :cond_7
    invoke-virtual {v2, v8, v6}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->e:I

    :goto_4
    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->a(Landroid/os/Bundle;)V

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    if-eqz v5, :cond_8

    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lyk/a;

    invoke-direct {v6, v0, v7}, Lyk/a;-><init>(Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;I)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    :pswitch_7
    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->a(Landroid/os/Bundle;)V

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    if-eqz v5, :cond_8

    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lyk/a;

    const/4 v7, 0x3

    invoke-direct {v6, v0, v7}, Lyk/a;-><init>(Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;I)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    :pswitch_8
    invoke-virtual {v0, v2}, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->a(Landroid/os/Bundle;)V

    iget-object v5, v0, Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;->h:Ljava/lang/String;

    if-eqz v5, :cond_8

    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lyk/a;

    const/4 v7, 0x2

    invoke-direct {v6, v0, v7}, Lyk/a;-><init>(Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;I)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    :pswitch_9
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lyk/a;

    invoke-direct {v6, v0, v14}, Lyk/a;-><init>(Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;I)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    :pswitch_a
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v7, Lyk/a;

    invoke-direct {v7, v0, v6}, Lyk/a;-><init>(Lcom/samsung/app/honeyspace/edge/settings/CocktailBarUiControllerProvider;I)V

    invoke-virtual {v5, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_8
    :goto_5
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    invoke-super/range {p0 .. p3}, Landroid/content/ContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7e9597b4 -> :sswitch_a
        -0x699235ea -> :sswitch_9
        -0x4982dc59 -> :sswitch_8
        -0x3f8382d8 -> :sswitch_7
        -0x282b223f -> :sswitch_6
        -0x253098ab -> :sswitch_5
        -0x139d1615 -> :sswitch_4
        0x148768fe -> :sswitch_3
        0x22198ef5 -> :sswitch_2
        0x4bc605b8 -> :sswitch_1
        0x6d0131c3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method public final delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final onCreate()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
