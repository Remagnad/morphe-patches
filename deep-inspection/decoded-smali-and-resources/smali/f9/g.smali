.class public final Lf9/g;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lf9/j;

.field public h:Lkotlinx/coroutines/sync/Mutex;

.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lf9/j;

.field public l:I


# direct methods
.method public constructor <init>(Lf9/j;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf9/g;->k:Lf9/j;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lf9/g;->j:Ljava/lang/Object;

    iget p1, p0, Lf9/g;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lf9/g;->l:I

    iget-object p1, p0, Lf9/g;->k:Lf9/j;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lf9/j;->b(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
