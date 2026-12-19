.class public final Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistPot$createView$2;
.super Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lka/y1;


# direct methods
.method public constructor <init>(Lka/y1;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistPot$createView$2;->e:Lka/y1;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPause(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onPause(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistPot$createView$2;->e:Lka/y1;

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->M1:Z

    invoke-virtual {p0}, Lka/y1;->k()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lka/y1;->p:Lja/d;

    iget-object p0, p0, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->onVisibilityChanged(Z)V

    :cond_0
    return-void
.end method

.method public final onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onResume(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistPot$createView$2;->e:Lka/y1;

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->M1:Z

    invoke-virtual {p0}, Lka/y1;->k()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lka/y1;->p:Lja/d;

    iget-object p0, p0, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    invoke-interface {p0, p1}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->onVisibilityChanged(Z)V

    :cond_0
    return-void
.end method
