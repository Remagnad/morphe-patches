.class public final Ldc/h;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ldc/m;

.field public h:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public i:Ljava/util/List;

.field public j:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public k:Z

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Ldc/m;

.field public n:I


# direct methods
.method public constructor <init>(Ldc/m;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldc/h;->m:Ldc/m;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iput-object p1, p0, Ldc/h;->l:Ljava/lang/Object;

    iget p1, p0, Ldc/h;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldc/h;->n:I

    iget-object v0, p0, Ldc/h;->m:Ldc/m;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p0

    invoke-virtual/range {v0 .. v6}, Ldc/m;->j(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
