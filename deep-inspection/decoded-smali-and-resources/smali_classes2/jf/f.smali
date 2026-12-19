.class public final Ljf/f;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ljf/q;

.field public h:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public i:Ljava/util/List;

.field public j:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

.field public k:Lcom/honeyspace/sdk/database/field/DisplayType;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Ljf/q;

.field public n:I


# direct methods
.method public constructor <init>(Ljf/q;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljf/f;->m:Ljf/q;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iput-object p1, p0, Ljf/f;->l:Ljava/lang/Object;

    iget p1, p0, Ljf/f;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ljf/f;->n:I

    iget-object v0, p0, Ljf/f;->m:Ljf/q;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p0

    invoke-static/range {v0 .. v6}, Ljf/q;->c(Ljf/q;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lcom/honeyspace/sdk/database/entity/ItemGroupData;ZLcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
