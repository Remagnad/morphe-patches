.class public final Lq4/e0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lcom/android/homescreen/settings/MinusOnePageSettingActivity;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/settings/MinusOnePageSettingActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lq4/e0;->h:Lcom/android/homescreen/settings/MinusOnePageSettingActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lq4/e0;

    iget-object p0, p0, Lq4/e0;->h:Lcom/android/homescreen/settings/MinusOnePageSettingActivity;

    invoke-direct {v0, p0, p2}, Lq4/e0;-><init>(Lcom/android/homescreen/settings/MinusOnePageSettingActivity;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lq4/e0;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lq4/e0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lq4/e0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lq4/e0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lq4/e0;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    sget v0, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->u:I

    iget-object p0, p0, Lq4/e0;->h:Lcom/android/homescreen/settings/MinusOnePageSettingActivity;

    invoke-virtual {p0, p1}, Lcom/android/homescreen/settings/MinusOnePageSettingActivity;->l(Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
