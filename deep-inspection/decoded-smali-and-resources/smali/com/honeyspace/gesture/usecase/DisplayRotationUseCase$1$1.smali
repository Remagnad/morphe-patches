.class final Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase$1$1;->this$0:Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lcom/honeyspace/gesture/entity/DisplayInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/entity/DisplayInfo;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase$1$1;->this$0:Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/entity/DisplayInfo;->getRotation()I

    move-result p1

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;->access$set_displayRotation$p(Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;I)V

    .line 3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/gesture/entity/DisplayInfo;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase$1$1;->emit(Lcom/honeyspace/gesture/entity/DisplayInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
