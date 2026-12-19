.class public final Lhl/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhl/f;->e:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lhl/f;

    iget-object p0, p0, Lhl/f;->e:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    invoke-direct {p1, p0, p2}, Lhl/f;-><init>(Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmm/n;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhl/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhl/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhl/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget p1, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->o:I

    iget-object p0, p0, Lhl/f;->e:Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/AppPickerUtils;->isFolderOpened()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, v1

    :goto_0
    sget-object v0, Lmm/n;->a:Lmm/n;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    invoke-virtual {p0, p0}, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;->j(Landroid/content/Context;)V

    move-object v1, v0

    :cond_1
    if-nez v1, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->finishAfterTransition()V

    :cond_2
    return-object v0
.end method
