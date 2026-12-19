.class public final Ljf/l;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ljf/q;

.field public h:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public i:Ljava/util/List;

.field public j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

.field public k:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public l:Ljava/lang/Object;

.field public m:Ljava/util/Iterator;

.field public n:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public o:Z

.field public p:Z

.field public q:I

.field public synthetic r:Ljava/lang/Object;

.field public final synthetic s:Ljf/q;

.field public t:I


# direct methods
.method public constructor <init>(Ljf/q;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljf/l;->s:Ljf/q;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iput-object p1, p0, Ljf/l;->r:Ljava/lang/Object;

    iget p1, p0, Ljf/l;->t:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ljf/l;->t:I

    iget-object v0, p0, Ljf/l;->s:Ljf/q;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v7, p0

    invoke-static/range {v0 .. v7}, Ljf/q;->f(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;ZZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
