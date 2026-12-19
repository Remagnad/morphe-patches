.class public final Lh8/a3;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lh8/g3;

.field public h:Landroid/content/Context;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lh8/g3;

.field public k:I


# direct methods
.method public constructor <init>(Lh8/g3;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lh8/a3;->j:Lh8/g3;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lh8/a3;->i:Ljava/lang/Object;

    iget p1, p0, Lh8/a3;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lh8/a3;->k:I

    iget-object p1, p0, Lh8/a3;->j:Lh8/g3;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, p0}, Lh8/g3;->createHoneyList(Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
