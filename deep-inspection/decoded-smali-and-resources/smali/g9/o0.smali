.class public final Lg9/o0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lg9/c1;

.field public h:Lg9/v;

.field public i:Ljava/util/Collection;

.field public j:Ljava/util/Iterator;

.field public k:Ljava/lang/Object;

.field public l:Z

.field public synthetic m:Ljava/lang/Object;

.field public final synthetic n:Lg9/c1;

.field public o:I


# direct methods
.method public constructor <init>(Lg9/c1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/o0;->n:Lg9/c1;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lg9/o0;->m:Ljava/lang/Object;

    iget p1, p0, Lg9/o0;->o:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg9/o0;->o:I

    iget-object p1, p0, Lg9/o0;->n:Lg9/c1;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v1, p0}, Lg9/c1;->j(Lg9/v;IILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
