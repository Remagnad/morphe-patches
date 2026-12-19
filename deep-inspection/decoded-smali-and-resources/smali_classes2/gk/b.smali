.class public final Lgk/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/i;


# instance fields
.field public final a:Lcom/samsung/app/honeyspace/edge/controller/traystate/a;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgk/b;->a:Lcom/samsung/app/honeyspace/edge/controller/traystate/a;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/dynamicanimation/animation/k;FF)V
    .locals 7

    sget-boolean v0, Lxj/a;->x:Z

    iget-object p0, p0, Lgk/b;->a:Lcom/samsung/app/honeyspace/edge/controller/traystate/a;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "open panel ani : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/a;->a:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    iget v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/a;->b:I

    iget-object v3, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/a;->c:Landroid/view/View;

    move-object v4, p1

    invoke-static/range {v1 .. v6}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;ILandroid/view/View;Landroidx/dynamicanimation/animation/k;Ljava/lang/Float;Ljava/lang/Float;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0

    :cond_0
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/a;->a:Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/a;->b:I

    iget-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/a;->c:Landroid/view/View;

    move-object v3, p1

    invoke-static/range {v0 .. v5}, Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;->c(Lcom/samsung/app/honeyspace/edge/controller/traystate/AbstractTrayState;ILandroid/view/View;Landroidx/dynamicanimation/animation/k;Ljava/lang/Float;Ljava/lang/Float;)V

    :goto_0
    return-void
.end method
