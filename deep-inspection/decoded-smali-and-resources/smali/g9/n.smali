.class public final Lg9/n;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lg9/p;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lg9/p;

.field public j:I


# direct methods
.method public constructor <init>(Lg9/p;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/n;->i:Lg9/p;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg9/n;->h:Ljava/lang/Object;

    iget p1, p0, Lg9/n;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg9/n;->j:I

    iget-object p1, p0, Lg9/n;->i:Lg9/p;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lg9/p;->g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
