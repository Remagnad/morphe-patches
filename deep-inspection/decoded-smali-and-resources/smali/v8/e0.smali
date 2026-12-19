.class public final Lv8/e0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lv8/i0;

.field public h:Ljava/lang/String;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lv8/i0;

.field public k:I


# direct methods
.method public constructor <init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lv8/e0;->j:Lv8/i0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lv8/e0;->i:Ljava/lang/Object;

    iget p1, p0, Lv8/e0;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lv8/e0;->k:I

    iget-object p1, p0, Lv8/e0;->j:Lv8/i0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lv8/i0;->A(Ljava/lang/String;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    new-instance p1, Lmm/h;

    invoke-direct {p1, p0}, Lmm/h;-><init>(Ljava/lang/Object;)V

    return-object p1
.end method
