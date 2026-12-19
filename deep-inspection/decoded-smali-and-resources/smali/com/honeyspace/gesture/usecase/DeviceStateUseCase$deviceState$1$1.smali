.class final Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/h;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lum/h;"
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.honeyspace.gesture.usecase.DeviceStateUseCase$deviceState$1$1"
    f = "DeviceStateUseCase.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field synthetic L$0:Ljava/lang/Object;

.field synthetic L$1:Ljava/lang/Object;

.field synthetic L$2:Ljava/lang/Object;

.field synthetic Z$0:Z

.field label:I

.field final synthetic this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    const/4 p1, 0x5

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data;Lcom/honeyspace/gesture/entity/DisplayInfo;Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data<",
            "+",
            "Lcom/honeyspace/sdk/NaviMode;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/honeyspace/gesture/entity/DisplayInfo;",
            "Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/honeyspace/gesture/entity/DeviceState;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-direct {v0, p0, p5}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;-><init>(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->L$1:Ljava/lang/Object;

    iput-object p3, v0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->L$2:Ljava/lang/Object;

    iput-boolean p4, v0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->Z$0:Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    invoke-virtual {v0, p0}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 2
    check-cast p1, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data;

    check-cast p2, Lcom/honeyspace/gesture/entity/DisplayInfo;

    check-cast p3, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    check-cast p4, Ljava/lang/Boolean;

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    check-cast p5, Lkotlin/coroutines/Continuation;

    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->invoke(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data;Lcom/honeyspace/gesture/entity/DisplayInfo;Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->label:I

    if-nez v0, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data;

    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->L$1:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lcom/honeyspace/gesture/entity/DisplayInfo;

    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->L$2:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    iget-boolean v8, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->Z$0:Z

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data;->component1()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/sdk/NaviMode;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data;->component3()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$Data;->component4()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    iget-object p1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, v4, v1, v5, v1}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase$deviceState$1$1;->this$0:Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;->access$DeviceState(Lcom/honeyspace/gesture/usecase/DeviceStateUseCase;Lcom/honeyspace/sdk/NaviMode;IZZLcom/honeyspace/gesture/entity/DisplayInfo;Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;Z)Lcom/honeyspace/gesture/entity/DeviceState;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
