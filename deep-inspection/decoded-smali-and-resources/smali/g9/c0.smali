.class public final Lg9/c0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;

.field public k:Ljava/util/List;

.field public l:Ljava/util/Iterator;

.field public synthetic m:Ljava/lang/Object;

.field public final synthetic n:Lg9/d0;

.field public o:I


# direct methods
.method public constructor <init>(Lg9/d0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/c0;->n:Lg9/d0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg9/c0;->m:Ljava/lang/Object;

    iget p1, p0, Lg9/c0;->o:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg9/c0;->o:I

    iget-object p1, p0, Lg9/c0;->n:Lg9/d0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lg9/d0;->a(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
