.class public final Lti/r;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lti/w;

.field public h:Ljava/lang/Object;

.field public i:Ljava/util/ArrayList;

.field public j:I

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lti/w;

.field public m:I


# direct methods
.method public constructor <init>(Lti/w;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lti/r;->l:Lti/w;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lti/r;->k:Ljava/lang/Object;

    iget p1, p0, Lti/r;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lti/r;->m:I

    iget-object p1, p0, Lti/r;->l:Lti/w;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lti/w;->b(Lti/w;Lui/i;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
