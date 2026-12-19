.class public final Lof/q;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Landroidx/appcompat/widget/SwitchCompat;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/SwitchCompat;Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/q;->e:Landroidx/appcompat/widget/SwitchCompat;

    iput-object p2, p0, Lof/q;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lof/q;

    iget-object v0, p0, Lof/q;->e:Landroidx/appcompat/widget/SwitchCompat;

    iget-object p0, p0, Lof/q;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    invoke-direct {p1, v0, p0, p2}, Lof/q;-><init>(Landroidx/appcompat/widget/SwitchCompat;Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/q;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/q;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/q;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lof/q;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->b(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;)Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    const-string v0, "pref_media_page_enabled"

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result p1

    iget-object p0, p0, Lof/q;->e:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
