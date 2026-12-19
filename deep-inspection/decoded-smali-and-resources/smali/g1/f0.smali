.class public final Lg1/f0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lg1/k0;

.field public h:Ljava/io/FileInputStream;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lg1/k0;

.field public k:I


# direct methods
.method public constructor <init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg1/f0;->j:Lg1/k0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg1/f0;->i:Ljava/lang/Object;

    iget p1, p0, Lg1/f0;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg1/f0;->k:I

    iget-object p1, p0, Lg1/f0;->j:Lg1/k0;

    invoke-virtual {p1, p0}, Lg1/k0;->g(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
