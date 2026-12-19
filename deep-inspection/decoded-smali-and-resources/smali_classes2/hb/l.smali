.class public final Lhb/l;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lhb/i0;

.field public h:Lcom/honeyspace/sdk/source/entity/PackageOperation;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lhb/i0;

.field public k:I


# direct methods
.method public constructor <init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhb/l;->j:Lhb/i0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lhb/l;->i:Ljava/lang/Object;

    iget p1, p0, Lhb/l;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lhb/l;->k:I

    iget-object p1, p0, Lhb/l;->j:Lhb/i0;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lhb/i0;->z0(Lhb/i0;Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
