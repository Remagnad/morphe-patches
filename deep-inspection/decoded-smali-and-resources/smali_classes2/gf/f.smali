.class public final Lgf/f;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Landroid/view/LayoutInflater;

.field public final c:Lkotlinx/coroutines/CoroutineScope;

.field public final d:Ljava/util/ArrayList;

.field public e:I


# direct methods
.method public constructor <init>(Landroid/view/LayoutInflater;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "inflate"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x14

    iput v0, p0, Lgf/f;->a:I

    iput-object p1, p0, Lgf/f;->b:Landroid/view/LayoutInflater;

    iput-object p2, p0, Lgf/f;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lgf/f;->d:Ljava/util/ArrayList;

    return-void
.end method
