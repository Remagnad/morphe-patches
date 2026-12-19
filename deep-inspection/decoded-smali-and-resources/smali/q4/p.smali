.class public final Lq4/p;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

.field public final synthetic h:Z


# direct methods
.method public constructor <init>(Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lq4/p;->e:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    iput-boolean p2, p0, Lq4/p;->h:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lq4/p;

    iget-object v0, p0, Lq4/p;->e:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    iget-boolean p0, p0, Lq4/p;->h:Z

    invoke-direct {p1, v0, p0, p2}, Lq4/p;-><init>(Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lq4/p;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lq4/p;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lq4/p;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lq4/p;->e:Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;

    iget-object v0, p1, Lcom/android/homescreen/settings/CoverMainSyncSettingsActivity;->n:Lw8/c0;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lw8/c0;->c:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/AppCompatButton;

    invoke-virtual {p1}, Lq4/i;->i()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-boolean p0, p0, Lq4/p;->h:Z

    if-ne p1, p0, :cond_0

    move v2, v1

    :cond_0
    xor-int/lit8 p0, v2, 0x1

    invoke-virtual {v0, p0}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p0, :cond_1

    const/16 p0, 0xff

    goto :goto_0

    :cond_1
    const/16 p0, 0x66

    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_2
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
