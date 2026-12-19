.class public final Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $default$inlined:Ljava/lang/Object;

.field final synthetic $this_default$inlined:Lj1/d;

.field final synthetic $this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

.field final synthetic this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Lj1/d;Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iput-object p3, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$this_default$inlined:Lj1/d;

    iput-object p4, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$default$inlined:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    instance-of v0, p2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;

    iget v1, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p1, Lj1/f;

    iget-object v2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iget-object v4, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$this_default$inlined:Lj1/d;

    invoke-virtual {p1, v4}, Lj1/f;->a(Lj1/d;)Ljava/lang/Object;

    move-result-object v5

    iget-object v6, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$default$inlined:Ljava/lang/Object;

    const-string v7, "[default] common preference load : "

    const-string v8, " = "

    const-string v9, ", "

    invoke-static {v7, v4, v8, v5, v9}, Lcom/honeyspace/ui/common/parser/a;->p(Ljava/lang/String;Lj1/d;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$this_default$inlined:Lj1/d;

    invoke-virtual {p1, v2}, Lj1/f;->a(Lj1/d;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$default$inlined:Ljava/lang/Object;

    :cond_3
    iput v3, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;->label:I

    invoke-interface {p2, p1, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final emit$$forInline(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    new-instance v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2$1;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;Lkotlin/coroutines/Continuation;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p1, Lj1/f;

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->this$0:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    iget-object v2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$this_default$inlined:Lj1/d;

    invoke-virtual {p1, v2}, Lj1/f;->a(Lj1/d;)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$default$inlined:Ljava/lang/Object;

    const-string v5, "[default] common preference load : "

    const-string v6, " = "

    const-string v7, ", "

    invoke-static {v5, v2, v6, v3, v7}, Lcom/honeyspace/ui/common/parser/a;->p(Ljava/lang/String;Lj1/d;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$this_default$inlined:Lj1/d;

    invoke-virtual {p1, v1}, Lj1/f;->a(Lj1/d;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$createFlowForCover$$inlined$default$1$1$2;->$default$inlined:Ljava/lang/Object;

    :cond_0
    invoke-interface {v0, p1, p2}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
