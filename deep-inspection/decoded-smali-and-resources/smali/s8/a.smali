.class public final Ls8/a;
.super Lb5/c;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final synthetic e:Lb5/d;

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    new-instance v0, Lb5/a;

    invoke-direct {v0}, Lb5/a;-><init>()V

    invoke-direct {p0}, Lb5/c;-><init>()V

    iput-object v0, p0, Ls8/a;->e:Lb5/d;

    const-string v0, "BackAnimation"

    iput-object v0, p0, Ls8/a;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final D(Landroid/window/IOnBackInvokedCallback;Landroid/view/IRemoteAnimationRunner;)V
    .locals 0

    iget-object p0, p0, Ls8/a;->e:Lb5/d;

    invoke-interface {p0, p1, p2}, Lb5/d;->D(Landroid/window/IOnBackInvokedCallback;Landroid/view/IRemoteAnimationRunner;)V

    return-void
.end method

.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Ls8/a;->e:Lb5/d;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final e()V
    .locals 0

    iget-object p0, p0, Ls8/a;->e:Lb5/d;

    invoke-interface {p0}, Lb5/d;->e()V

    return-void
.end method

.method public final g(Lcom/android/internal/view/AppearanceRegion;)V
    .locals 0

    iget-object p0, p0, Ls8/a;->e:Lb5/d;

    invoke-interface {p0, p1}, Lb5/d;->g(Lcom/android/internal/view/AppearanceRegion;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ls8/a;->h:Ljava/lang/String;

    return-object p0
.end method
