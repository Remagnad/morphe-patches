.class public final Lti/m;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lti/w;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lti/w;

.field public j:I


# direct methods
.method public constructor <init>(Lti/w;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lti/m;->i:Lti/w;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lti/m;->h:Ljava/lang/Object;

    iget p1, p0, Lti/m;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lti/m;->j:I

    iget-object p1, p0, Lti/m;->i:Lti/w;

    invoke-virtual {p1, p0}, Lti/w;->n(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
