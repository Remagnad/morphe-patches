.class public final synthetic Lbi/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;I)V
    .locals 0

    iput p2, p0, Lbi/g;->e:I

    iput-object p1, p0, Lbi/g;->h:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget v0, p0, Lbi/g;->e:I

    iget-object p0, p0, Lbi/g;->h:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;

    const-string v1, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    sget v0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->v:I

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->appLauncher:Lgi/a;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lgi/a;->c()Landroid/content/Intent;

    move-result-object v0

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    new-instance v2, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v2}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setForceLaunchWindowingMode(Ljava/lang/Object;I)V

    new-instance v2, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v2}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {v2, v1, v3}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setSplashscreenStyle(Ljava/lang/Object;I)V

    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void

    :cond_0
    const-string p0, "appLauncher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :goto_0
    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->q:Lgi/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lgi/b;->b(Landroid/content/Context;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
