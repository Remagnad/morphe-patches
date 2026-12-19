.class public final synthetic Lcom/samsung/app/honeyspace/edge/controller/traystate/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/g;->e:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/g;->e:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    invoke-static {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->k(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;Landroid/animation/ValueAnimator;)V

    return-void
.end method
