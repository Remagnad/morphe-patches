.class public final Lpl/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lpl/d;->e:Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lpl/d;

    iget-object p0, p0, Lpl/d;->e:Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;

    invoke-direct {p1, p0, p2}, Lpl/d;-><init>(Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmm/n;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lpl/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lpl/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lpl/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p1, "close OverlayApps due to TaskBar Long click"

    iget-object p0, p0, Lpl/d;->e:Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
