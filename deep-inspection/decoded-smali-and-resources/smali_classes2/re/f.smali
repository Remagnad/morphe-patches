.class public final Lre/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lre/g;

.field public final synthetic h:I


# direct methods
.method public constructor <init>(Lre/g;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lre/f;->e:Lre/g;

    iput p2, p0, Lre/f;->h:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lre/f;

    iget-object v0, p0, Lre/f;->e:Lre/g;

    iget p0, p0, Lre/f;->h:I

    invoke-direct {p1, v0, p0, p2}, Lre/f;-><init>(Lre/g;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lre/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lre/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lre/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lre/f;->e:Lre/g;

    invoke-static {p1}, Lre/g;->a(Lre/g;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lre/g;->c()I

    move-result p0

    goto :goto_0

    :cond_0
    iget p0, p0, Lre/f;->h:I

    :goto_0
    const/4 v0, -0x1

    sget-object v1, Landroid/os/VibrationEffect$SemMagnitudeType;->TYPE_TOUCH:Landroid/os/VibrationEffect$SemMagnitudeType;

    invoke-static {p0, v0, v1}, Landroid/os/VibrationEffect;->semCreateWaveform(IILandroid/os/VibrationEffect$SemMagnitudeType;)Landroid/os/VibrationEffect;

    move-result-object p0

    const-string v0, "semCreateWaveform(\n     \u2026.TYPE_TOUCH\n            )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lre/g;->d(Lre/g;)Landroid/os/Vibrator;

    move-result-object p1

    invoke-static {}, Lre/g;->b()Landroid/media/AudioAttributes;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;Landroid/media/AudioAttributes;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
