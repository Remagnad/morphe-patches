.class public final Ls9/c0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lc9/w0;

.field public h:Ljava/util/ArrayList;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/lang/String;

.field public l:Ljava/util/ArrayList;

.field public synthetic m:Ljava/lang/Object;

.field public final synthetic n:Ls9/i0;

.field public o:I


# direct methods
.method public constructor <init>(Ls9/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/c0;->n:Ls9/i0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ls9/c0;->m:Ljava/lang/Object;

    iget p1, p0, Ls9/c0;->o:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ls9/c0;->o:I

    iget-object p1, p0, Ls9/c0;->n:Ls9/i0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ls9/i0;->h(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
