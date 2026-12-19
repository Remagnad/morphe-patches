.class public final Lf9/k;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lf9/l;

.field public h:Ljava/util/Collection;

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;

.field public m:Ljava/lang/Object;

.field public n:Ljava/lang/Object;

.field public o:J

.field public synthetic p:Ljava/lang/Object;

.field public final synthetic q:Lf9/l;

.field public r:I


# direct methods
.method public constructor <init>(Lf9/l;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf9/k;->q:Lf9/l;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iput-object p1, p0, Lf9/k;->p:Ljava/lang/Object;

    iget p1, p0, Lf9/k;->r:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lf9/k;->r:I

    const/4 p1, 0x0

    const-wide/16 v0, 0x0

    iget-object v2, p0, Lf9/k;->q:Lf9/l;

    invoke-virtual {v2, p1, v0, v1, p0}, Lf9/l;->a(Ljava/lang/String;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
