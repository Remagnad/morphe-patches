.class public final Lmd/s;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lmd/v;

.field public i:I


# direct methods
.method public constructor <init>(Lmd/v;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lmd/s;->h:Lmd/v;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lmd/s;->e:Ljava/lang/Object;

    iget p1, p0, Lmd/s;->i:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lmd/s;->i:I

    iget-object p1, p0, Lmd/s;->h:Lmd/v;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lmd/v;->a(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
