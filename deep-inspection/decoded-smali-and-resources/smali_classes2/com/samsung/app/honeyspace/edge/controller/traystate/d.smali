.class public final synthetic Lcom/samsung/app/honeyspace/edge/controller/traystate/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/d;->e:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/d;->e:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->b(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method
