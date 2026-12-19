.class public final Lg9/u2;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lg9/x2;

.field public i:I


# direct methods
.method public constructor <init>(Lg9/x2;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/u2;->h:Lg9/x2;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg9/u2;->e:Ljava/lang/Object;

    iget p1, p0, Lg9/u2;->i:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg9/u2;->i:I

    iget-object p1, p0, Lg9/u2;->h:Lg9/x2;

    invoke-virtual {p1, p0}, Lg9/x2;->j(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
