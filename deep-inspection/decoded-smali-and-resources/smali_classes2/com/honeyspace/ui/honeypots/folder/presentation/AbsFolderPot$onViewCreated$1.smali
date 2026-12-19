.class public final Lcom/honeyspace/ui/honeypots/folder/presentation/AbsFolderPot$onViewCreated$1;
.super Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;
.source "SourceFile"


# instance fields
.field public final synthetic e:Leb/o0;


# direct methods
.method public constructor <init>(Leb/o0;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/AbsFolderPot$onViewCreated$1;->e:Leb/o0;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPause(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onPause(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/AbsFolderPot$onViewCreated$1;->e:Leb/o0;

    invoke-virtual {p0}, Leb/o0;->f()V

    return-void
.end method
