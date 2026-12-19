.class public final Ldc/g;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ldc/m;

.field public h:Ljava/util/List;

.field public i:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public j:Ljava/util/Iterator;

.field public k:Z

.field public l:Z

.field public m:I

.field public n:I

.field public synthetic o:Ljava/lang/Object;

.field public final synthetic p:Ldc/m;

.field public q:I


# direct methods
.method public constructor <init>(Ldc/m;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldc/g;->p:Ldc/m;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iput-object p1, p0, Ldc/g;->o:Ljava/lang/Object;

    iget p1, p0, Ldc/g;->q:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldc/g;->q:I

    iget-object v0, p0, Ldc/g;->p:Ldc/m;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, p0

    invoke-virtual/range {v0 .. v5}, Ldc/m;->i(Ljava/util/List;ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
