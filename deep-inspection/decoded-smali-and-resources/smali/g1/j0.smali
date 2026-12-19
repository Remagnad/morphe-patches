.class public final Lg1/j0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lg1/k0;

.field public h:Ljava/io/File;

.field public i:Ljava/io/FileOutputStream;

.field public j:Ljava/io/FileOutputStream;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lg1/k0;

.field public m:I


# direct methods
.method public constructor <init>(Lg1/k0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg1/j0;->l:Lg1/k0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg1/j0;->k:Ljava/lang/Object;

    iget p1, p0, Lg1/j0;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg1/j0;->m:I

    iget-object p1, p0, Lg1/j0;->l:Lg1/k0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lg1/k0;->j(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
