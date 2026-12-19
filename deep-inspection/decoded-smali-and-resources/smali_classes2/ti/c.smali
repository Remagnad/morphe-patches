.class public final Lti/c;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

.field public h:Lti/w;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lti/w;

.field public k:I


# direct methods
.method public constructor <init>(Lti/w;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lti/c;->j:Lti/w;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lti/c;->i:Ljava/lang/Object;

    iget p1, p0, Lti/c;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lti/c;->k:I

    iget-object p1, p0, Lti/c;->j:Lti/w;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lti/w;->d(Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
