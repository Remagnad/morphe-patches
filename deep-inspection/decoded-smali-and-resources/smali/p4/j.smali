.class public final Lp4/j;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

.field public final synthetic i:Lkotlin/jvm/internal/z;

.field public final synthetic j:Lp4/k;

.field public final synthetic k:I


# direct methods
.method public constructor <init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;Lkotlin/jvm/internal/z;Lp4/k;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lp4/j;->h:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    iput-object p2, p0, Lp4/j;->i:Lkotlin/jvm/internal/z;

    iput-object p3, p0, Lp4/j;->j:Lp4/k;

    iput p4, p0, Lp4/j;->k:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lp4/j;

    iget-object v1, p0, Lp4/j;->h:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    iget-object v2, p0, Lp4/j;->i:Lkotlin/jvm/internal/z;

    iget-object v3, p0, Lp4/j;->j:Lp4/k;

    iget v4, p0, Lp4/j;->k:I

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lp4/j;-><init>(Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;Lkotlin/jvm/internal/z;Lp4/k;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lp4/j;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lp4/j;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lp4/j;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lp4/j;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lp4/j;->h:Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;

    iget-object v1, p1, Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;->o:Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/EasyModeWidgetDataSource;->getDarkModeMatch()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    new-instance v3, Lp4/i;

    iget-object v4, p0, Lp4/j;->j:Lp4/k;

    iget v5, p0, Lp4/j;->k:I

    iget-object v6, p0, Lp4/j;->i:Lkotlin/jvm/internal/z;

    invoke-direct {v3, v6, p1, v4, v5}, Lp4/i;-><init>(Lkotlin/jvm/internal/z;Lcom/android/homescreen/easyWidget/EasyModeWidgetSettingsView;Lp4/k;I)V

    iput v2, p0, Lp4/j;->e:I

    invoke-interface {v1, v3, p0}, Lkotlinx/coroutines/flow/SharedFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_3
    const-string p0, "dataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
