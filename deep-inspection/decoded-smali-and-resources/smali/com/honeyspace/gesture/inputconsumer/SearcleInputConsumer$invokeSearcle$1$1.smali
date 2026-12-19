.class final Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$invokeSearcle$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$invokeSearcle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$invokeSearcle$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$invokeSearcle$1$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer$invokeSearcle$1$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;->access$getSystemUiProxy$p(Lcom/honeyspace/gesture/inputconsumer/SearcleInputConsumer;)Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->invokeSearcle()V

    return-void
.end method
