.class public final Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ComponentCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/channels/ProducerScope<",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;Lkotlinx/coroutines/channels/ProducerScope;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;",
            "Lkotlinx/coroutines/channels/ProducerScope<",
            "-",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;->$$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    const-string v0, "onConfigurationChanged"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;->$$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->access$loadDisplayStyle(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;)Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onLowMemory()V
    .locals 0

    return-void
.end method
