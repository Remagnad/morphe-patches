.class public final Lof/w1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lof/n2;

.field public final synthetic h:Landroid/content/Context;

.field public final synthetic i:I

.field public final synthetic j:Landroid/appwidget/AppWidgetProviderInfo;


# direct methods
.method public constructor <init>(Lof/n2;Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/w1;->e:Lof/n2;

    iput-object p2, p0, Lof/w1;->h:Landroid/content/Context;

    iput p3, p0, Lof/w1;->i:I

    iput-object p4, p0, Lof/w1;->j:Landroid/appwidget/AppWidgetProviderInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lof/w1;

    iget-object v1, p0, Lof/w1;->e:Lof/n2;

    iget-object v2, p0, Lof/w1;->h:Landroid/content/Context;

    iget v3, p0, Lof/w1;->i:I

    iget-object v4, p0, Lof/w1;->j:Landroid/appwidget/AppWidgetProviderInfo;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lof/w1;-><init>(Lof/n2;Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/w1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/w1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/w1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lof/w1;->e:Lof/n2;

    iget-object p1, p1, Lof/n2;->i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    const-string v0, "context"

    iget-object v1, p0, Lof/w1;->h:Landroid/content/Context;

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v0, p0, Lof/w1;->i:I

    iget-object p0, p0, Lof/w1;->j:Landroid/appwidget/AppWidgetProviderInfo;

    invoke-virtual {p1, v1, v0, p0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->createWidgetView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object p0

    return-object p0
.end method
