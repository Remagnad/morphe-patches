.class public final Lbi/d;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

.field public h:Lti/w;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

.field public k:I


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lbi/d;->j:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lbi/d;->i:Ljava/lang/Object;

    iget p1, p0, Lbi/d;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lbi/d;->k:I

    iget-object p1, p0, Lbi/d;->j:Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;

    invoke-static {p1, p0}, Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;->a(Lcom/samsung/app/honeyspace/edge/appsedge/app/AppsEdgeDataProvider;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
