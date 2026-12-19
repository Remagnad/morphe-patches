.class public final Lh8/w2;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lh8/y2;

.field public h:Ljava/lang/String;

.field public i:Ljava/util/Map;

.field public j:Ljava/util/Iterator;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lh8/y2;

.field public m:I


# direct methods
.method public constructor <init>(Lh8/y2;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lh8/w2;->l:Lh8/y2;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lh8/w2;->k:Ljava/lang/Object;

    iget p1, p0, Lh8/w2;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lh8/w2;->m:I

    iget-object p1, p0, Lh8/w2;->l:Lh8/y2;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lh8/y2;->b(Lh8/y2;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
