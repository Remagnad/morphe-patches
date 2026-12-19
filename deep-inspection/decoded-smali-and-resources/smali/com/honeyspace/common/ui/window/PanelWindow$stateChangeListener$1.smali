.class public final Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/ui/window/PanelWindow;-><init>(Landroid/content/Context;IIIZZLandroid/view/WindowManager$LayoutParams;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/common/ui/window/PanelWindow;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/ui/window/PanelWindow;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->onWindowAttached()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow$stateChangeListener$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->onWindowDetached()V

    return-void
.end method
