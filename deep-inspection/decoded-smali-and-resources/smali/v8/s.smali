.class public final Lv8/s;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lv8/i0;

.field public h:Ljava/lang/String;

.field public i:Ljava/util/Set;

.field public j:Ljava/util/Iterator;

.field public k:Landroid/os/UserHandle;

.field public l:Ljava/util/Iterator;

.field public m:Landroid/content/pm/LauncherActivityInfo;

.field public synthetic n:Ljava/lang/Object;

.field public final synthetic o:Lv8/i0;

.field public p:I


# direct methods
.method public constructor <init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lv8/s;->o:Lv8/i0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lv8/s;->n:Ljava/lang/Object;

    iget p1, p0, Lv8/s;->p:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lv8/s;->p:I

    iget-object p1, p0, Lv8/s;->o:Lv8/i0;

    invoke-static {p1, p0}, Lv8/i0;->b(Lv8/i0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
