.class public final Ls9/x;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ls9/i0;

.field public h:Lc9/w0;

.field public i:Ljava/util/Collection;

.field public j:Ljava/util/Iterator;

.field public k:Lc9/i0;

.field public l:Ljava/util/Collection;

.field public m:I

.field public n:I

.field public synthetic o:Ljava/lang/Object;

.field public final synthetic p:Ls9/i0;

.field public q:I


# direct methods
.method public constructor <init>(Ls9/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/x;->p:Ls9/i0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ls9/x;->o:Ljava/lang/Object;

    iget p1, p0, Ls9/x;->q:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ls9/x;->q:I

    iget-object p1, p0, Ls9/x;->p:Ls9/i0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ls9/i0;->g(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
