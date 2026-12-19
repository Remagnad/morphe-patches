.class public final Lg9/m2;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lg9/q2;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lg9/q2;

.field public j:I


# direct methods
.method public constructor <init>(Lg9/q2;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/m2;->i:Lg9/q2;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg9/m2;->h:Ljava/lang/Object;

    iget p1, p0, Lg9/m2;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg9/m2;->j:I

    iget-object p1, p0, Lg9/m2;->i:Lg9/q2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lg9/q2;->g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
