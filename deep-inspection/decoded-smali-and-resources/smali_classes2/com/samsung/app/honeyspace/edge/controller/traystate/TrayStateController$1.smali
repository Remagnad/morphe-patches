.class Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ldl/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStartPanelRevolving()V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->j(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/ui/view/CocktailBarIndicatorView;->d()V

    return-void
.end method

.method public onViewChanged(ILcl/d;)V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {v0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->S(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;ILcl/d;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->R(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;Lcl/d;)V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController$1;->this$0:Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;->f(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateController;)Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/samsung/app/honeyspace/edge/controller/drag/DragContainer;->updateVisibility(Lcl/d;)V

    return-void
.end method
