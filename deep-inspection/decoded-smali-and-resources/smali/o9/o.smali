.class public final Lo9/o;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lo9/p;

.field public h:Lc9/w0;

.field public i:Ljava/util/List;

.field public j:Z

.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lo9/p;

.field public n:I


# direct methods
.method public constructor <init>(Lo9/p;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/o;->m:Lo9/p;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iput-object p1, p0, Lo9/o;->l:Ljava/lang/Object;

    iget p1, p0, Lo9/o;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lo9/o;->n:I

    iget-object v0, p0, Lo9/o;->m:Lo9/p;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, p0

    invoke-virtual/range {v0 .. v5}, Lo9/p;->b(Lc9/w0;ZLjava/util/List;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
