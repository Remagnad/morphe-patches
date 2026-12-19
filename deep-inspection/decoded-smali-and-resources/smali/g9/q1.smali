.class public final Lg9/q1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lg9/r1;

.field public h:Lkotlin/jvm/internal/z;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lg9/r1;

.field public k:I


# direct methods
.method public constructor <init>(Lg9/r1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/q1;->j:Lg9/r1;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg9/q1;->i:Ljava/lang/Object;

    iget p1, p0, Lg9/q1;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg9/q1;->k:I

    iget-object p1, p0, Lg9/q1;->j:Lg9/r1;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lg9/r1;->a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
