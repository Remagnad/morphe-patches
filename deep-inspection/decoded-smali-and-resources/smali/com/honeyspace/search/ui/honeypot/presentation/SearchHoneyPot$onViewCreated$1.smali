.class public final Lcom/honeyspace/search/ui/honeypot/presentation/SearchHoneyPot$onViewCreated$1;
.super Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lr9/n;


# direct methods
.method public constructor <init>(Lr9/n;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/search/ui/honeypot/presentation/SearchHoneyPot$onViewCreated$1;->e:Lr9/n;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 3

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/SearchHoneyPot$onViewCreated$1;->e:Lr9/n;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "SearchHoneyPot"

    const-string v0, "onViewCreated: onResume"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lr9/f;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lr9/f;-><init>(Lr9/n;I)V

    const-wide/16 v1, 0x32

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
