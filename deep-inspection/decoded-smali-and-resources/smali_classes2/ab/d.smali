.class public final Lab/d;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lab/i;

.field public h:Lcom/honeyspace/sdk/database/entity/ItemData;

.field public i:Ljava/util/List;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lab/i;

.field public l:I


# direct methods
.method public constructor <init>(Lab/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lab/d;->k:Lab/i;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lab/d;->j:Ljava/lang/Object;

    iget p1, p0, Lab/d;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lab/d;->l:I

    iget-object p1, p0, Lab/d;->k:Lab/i;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, p0}, Lab/i;->h(Lab/i;Lcom/honeyspace/sdk/database/entity/ItemData;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
