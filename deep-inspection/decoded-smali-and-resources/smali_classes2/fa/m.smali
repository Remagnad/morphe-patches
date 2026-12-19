.class public final Lfa/m;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lfa/q;

.field public h:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public i:Ljava/util/List;

.field public j:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public k:Ljava/util/Map;

.field public l:Ljava/util/Iterator;

.field public m:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public n:I

.field public o:I

.field public p:Z

.field public synthetic q:Ljava/lang/Object;

.field public final synthetic r:Lfa/q;

.field public s:I


# direct methods
.method public constructor <init>(Lfa/q;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfa/m;->r:Lfa/q;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iput-object p1, p0, Lfa/m;->q:Ljava/lang/Object;

    iget p1, p0, Lfa/m;->s:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lfa/m;->s:I

    iget-object v0, p0, Lfa/m;->r:Lfa/q;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p0

    invoke-virtual/range {v0 .. v6}, Lfa/q;->q(Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;ILcom/honeyspace/sdk/database/field/DisplayType;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
