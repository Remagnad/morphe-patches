.class public final Lhc/j;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lhc/k;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lhc/k;

.field public j:I


# direct methods
.method public constructor <init>(Lhc/k;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/j;->i:Lhc/k;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lhc/j;->h:Ljava/lang/Object;

    iget p1, p0, Lhc/j;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lhc/j;->j:I

    iget-object p1, p0, Lhc/j;->i:Lhc/k;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lhc/k;->shouldMakeVirtualView(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
