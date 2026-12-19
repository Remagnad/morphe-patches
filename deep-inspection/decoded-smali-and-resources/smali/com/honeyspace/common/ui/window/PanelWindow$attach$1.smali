.class final Lcom/honeyspace/common/ui/window/PanelWindow$attach$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/ui/window/PanelWindow;->attach()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/common/ui/window/PanelWindow;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/ui/window/PanelWindow;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/ui/window/PanelWindow$attach$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow$attach$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 1

    .line 2
    iget-object p0, p0, Lcom/honeyspace/common/ui/window/PanelWindow$attach$1;->this$0:Lcom/honeyspace/common/ui/window/PanelWindow;

    iget-object v0, p0, Lcom/honeyspace/common/ui/window/PanelWindow;->outsideTouchHandler:Lum/a;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getOutsideTouchHandler()Lum/a;

    move-result-object p0

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    .line 3
    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->destroy()V

    :goto_0
    return-void
.end method
