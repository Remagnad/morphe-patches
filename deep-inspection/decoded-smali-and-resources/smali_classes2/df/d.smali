.class public final Ldf/d;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ldf/f;

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;

.field public m:Ljava/lang/Object;

.field public n:Ljava/lang/CharSequence;

.field public synthetic o:Ljava/lang/Object;

.field public final synthetic p:Ldf/f;

.field public q:I


# direct methods
.method public constructor <init>(Ldf/f;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldf/d;->p:Ldf/f;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ldf/d;->o:Ljava/lang/Object;

    iget p1, p0, Ldf/d;->q:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldf/d;->q:I

    iget-object p1, p0, Ldf/d;->p:Ldf/f;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, v0, p0}, Ldf/f;->d(Ldf/f;Ljava/util/Map;Ljava/util/LinkedHashMap;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
