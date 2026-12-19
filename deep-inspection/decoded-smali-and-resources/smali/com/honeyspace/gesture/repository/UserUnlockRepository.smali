.class public final Lcom/honeyspace/gesture/repository/UserUnlockRepository;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/UserUnlockSource;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "userUnlockSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/UserUnlockRepository;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    return-void
.end method


# virtual methods
.method public final getUserUnlocked()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/UserUnlockRepository;->userUnlockSource:Lcom/honeyspace/common/utils/UserUnlockSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
