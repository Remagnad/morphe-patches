.class public final Landroidx/fragment/app/o0;
.super Landroidx/activity/k;
.source "SourceFile"


# instance fields
.field public final synthetic d:I

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/x0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Landroidx/fragment/app/o0;->d:I

    .line 3
    iput-object p1, p0, Landroidx/fragment/app/o0;->e:Ljava/lang/Object;

    invoke-direct {p0, v0}, Landroidx/activity/k;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Landroidx/fragment/app/o0;->d:I

    .line 1
    iput-object p1, p0, Landroidx/fragment/app/o0;->e:Ljava/lang/Object;

    .line 2
    invoke-direct {p0, v0}, Landroidx/activity/k;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget v0, p0, Landroidx/fragment/app/o0;->d:I

    const/4 v1, 0x1

    iget-object p0, p0, Landroidx/fragment/app/o0;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Landroidx/fragment/app/x0;

    invoke-virtual {p0, v1}, Landroidx/fragment/app/x0;->y(Z)Z

    iget-object v0, p0, Landroidx/fragment/app/x0;->h:Landroidx/fragment/app/o0;

    iget-boolean v0, v0, Landroidx/activity/k;->a:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/x0;->P()Z

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/fragment/app/x0;->g:Landroidx/activity/p;

    invoke-virtual {p0}, Landroidx/activity/p;->b()V

    :goto_0
    return-void

    :goto_1
    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;->o:Z

    if-eqz v0, :cond_1

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lbi/g;

    invoke-direct {v2, p0, v1}, Lbi/g;-><init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeSettings;I)V

    const-wide/16 v3, 0x12c

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
