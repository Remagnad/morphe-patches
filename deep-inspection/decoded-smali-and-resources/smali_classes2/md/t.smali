.class public final Lmd/t;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lmd/v;

.field public h:Ljava/lang/String;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lmd/v;

.field public k:I


# direct methods
.method public constructor <init>(Lmd/v;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lmd/t;->j:Lmd/v;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lmd/t;->i:Ljava/lang/Object;

    iget p1, p0, Lmd/t;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lmd/t;->k:I

    iget-object p1, p0, Lmd/t;->j:Lmd/v;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lmd/v;->b(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
