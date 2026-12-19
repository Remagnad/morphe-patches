.class final Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic $listener:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;

.field final synthetic this$0:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$1;->$listener:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    const-string v1, "Recent displayStyle monitor close"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;->access$getWindowContext(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository;)Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$1;->$listener:Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyleRepository$info$1$listener$1;

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    return-void
.end method
