.class public final Lcom/honeyspace/core/background/BackgroundManagerImpl$addWallpaperView$1$observer$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/DefaultLifecycleObserver;


# instance fields
.field public final synthetic e:Ljava/lang/Runnable;

.field public final synthetic h:Li8/g;


# direct methods
.method public constructor <init>(Landroidx/emoji2/text/l;Li8/g;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/background/BackgroundManagerImpl$addWallpaperView$1$observer$1;->e:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/honeyspace/core/background/BackgroundManagerImpl$addWallpaperView$1$observer$1;->h:Li8/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDestroy(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onDestroy(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lcom/honeyspace/core/background/BackgroundManagerImpl$addWallpaperView$1$observer$1;->e:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public final onStop(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1

    const-string v0, "owner"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onStop(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lcom/honeyspace/core/background/BackgroundManagerImpl$addWallpaperView$1$observer$1;->h:Li8/g;

    iget-object p0, p0, Li8/g;->s:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/animation/Animation;->cancel()V

    :cond_0
    return-void
.end method
