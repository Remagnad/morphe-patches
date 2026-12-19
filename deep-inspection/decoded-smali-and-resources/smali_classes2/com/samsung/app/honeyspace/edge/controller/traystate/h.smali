.class public final synthetic Lcom/samsung/app/honeyspace/edge/controller/traystate/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/h;->e:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/h;->e:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    invoke-static {p0, p1, p2, p3}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->j(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method
