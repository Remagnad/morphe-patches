.class final Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->ready()V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field final synthetic this$1:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p2, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;->this$1:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string v1, "HoneyDrawingMonitor.ready() draw is called. "

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;->this$1:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->access$setSelfDrawn$p(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;Z)V

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;->this$1:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->access$finishSelfDrawing(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)V

    .line 5
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;->this$1:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;

    invoke-static {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->access$getViewDrawingMonitor$p(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)Lcom/honeyspace/ui/common/ViewDrawingMonitor;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->unRegister()V

    return-void
.end method
