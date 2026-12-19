.class public final Lcom/honeyspace/core/repository/i;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/core/repository/j;

.field public h:Landroid/os/UserHandle;

.field public i:Landroid/content/pm/LauncherApps;

.field public j:Ljava/util/LinkedHashMap;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lcom/honeyspace/core/repository/j;

.field public m:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/j;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/i;->l:Lcom/honeyspace/core/repository/j;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcom/honeyspace/core/repository/i;->k:Ljava/lang/Object;

    iget p1, p0, Lcom/honeyspace/core/repository/i;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/core/repository/i;->m:I

    iget-object p1, p0, Lcom/honeyspace/core/repository/i;->l:Lcom/honeyspace/core/repository/j;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/core/repository/j;->updateDeepShortcutPinnedState(Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
