.class final Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$sendKeyEvent$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;ZLcom/honeyspace/gesture/region/RegionManager;Lcom/honeyspace/gesture/utils/Vibrator;ZZLcom/honeyspace/sdk/systemui/SystemUiProxy;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$sendKeyEvent$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$sendKeyEvent$1;->invoke(I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(I)V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$sendKeyEvent$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    invoke-static {v0}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->access$getKeyPressed$p(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 3
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$sendKeyEvent$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;->access$setKeyPressed$p(Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;Z)V

    .line 4
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer$sendKeyEvent$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/HomeInputConsumer;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getSettledAction()Lcom/honeyspace/gesture/session/SettledListener;

    move-result-object p0

    .line 5
    new-instance v0, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/honeyspace/gesture/entity/SettledEvent$KeyPressEvent;-><init>(II)V

    .line 6
    invoke-interface {p0, v0}, Lcom/honeyspace/gesture/session/SettledListener;->onSettledEvent(Lcom/honeyspace/gesture/entity/SettledEvent;)V

    :cond_0
    return-void
.end method
