.class public final Leb/e;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Leb/o0;

.field public h:Ljava/util/Collection;

.field public i:Ljava/util/Iterator;

.field public j:Ljava/util/Collection;

.field public k:Z

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Leb/o0;

.field public n:I


# direct methods
.method public constructor <init>(Leb/o0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/e;->m:Leb/o0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Leb/e;->l:Ljava/lang/Object;

    iget p1, p0, Leb/e;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Leb/e;->n:I

    iget-object p1, p0, Leb/e;->m:Leb/o0;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, p0}, Leb/o0;->l(Ljava/util/Map;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
