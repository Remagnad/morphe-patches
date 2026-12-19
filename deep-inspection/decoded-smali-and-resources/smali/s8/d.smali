.class public final Ls8/d;
.super Lcom/android/wm/shell/pip/c;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public e:Lcom/android/wm/shell/pip/d;

.field public final synthetic h:Lcom/android/wm/shell/pip/d;

.field public final i:Ljava/lang/String;

.field public final j:Ls8/c;

.field public final k:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    new-instance v0, Lcom/android/wm/shell/pip/a;

    invoke-direct {v0}, Lcom/android/wm/shell/pip/a;-><init>()V

    invoke-direct {p0}, Lcom/android/wm/shell/pip/c;-><init>()V

    iput-object v0, p0, Ls8/d;->e:Lcom/android/wm/shell/pip/d;

    iput-object v0, p0, Ls8/d;->h:Lcom/android/wm/shell/pip/d;

    const-string v0, "Pip"

    iput-object v0, p0, Ls8/d;->i:Ljava/lang/String;

    new-instance v0, Ls8/c;

    invoke-direct {v0, p0}, Ls8/c;-><init>(Ls8/d;)V

    iput-object v0, p0, Ls8/d;->j:Ls8/c;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ls8/d;->k:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final B(ILandroid/content/ComponentName;Landroid/graphics/Rect;Landroid/view/SurfaceControl;)V
    .locals 0

    iget-object p0, p0, Ls8/d;->e:Lcom/android/wm/shell/pip/d;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/android/wm/shell/pip/d;->B(ILandroid/content/ComponentName;Landroid/graphics/Rect;Landroid/view/SurfaceControl;)V

    return-void
.end method

.method public final C()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Ls8/d;->e:Lcom/android/wm/shell/pip/d;

    invoke-interface {v0}, Lcom/android/wm/shell/pip/d;->C()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fail: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final H(I)V
    .locals 0

    iget-object p0, p0, Ls8/d;->h:Lcom/android/wm/shell/pip/d;

    invoke-interface {p0, p1}, Lcom/android/wm/shell/pip/d;->H(I)V

    return-void
.end method

.method public final I(IZ)V
    .locals 0

    iget-object p0, p0, Ls8/d;->e:Lcom/android/wm/shell/pip/d;

    invoke-interface {p0, p1, p2}, Lcom/android/wm/shell/pip/d;->I(IZ)V

    return-void
.end method

.method public final Q(ILandroid/content/ComponentName;)V
    .locals 0

    iget-object p0, p0, Ls8/d;->h:Lcom/android/wm/shell/pip/d;

    invoke-interface {p0, p1, p2}, Lcom/android/wm/shell/pip/d;->Q(ILandroid/content/ComponentName;)V

    return-void
.end method

.method public final Y(Lcom/android/wm/shell/pip/d;)V
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setProxy() called with: binder = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Ls8/d;->e:Lcom/android/wm/shell/pip/d;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/wm/shell/pip/d;->b(Lcom/android/wm/shell/pip/g;)V
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setProxy: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    iput-object p1, p0, Ls8/d;->e:Lcom/android/wm/shell/pip/d;

    iget-object p0, p0, Ls8/d;->j:Ls8/c;

    invoke-interface {p1, p0}, Lcom/android/wm/shell/pip/d;->b(Lcom/android/wm/shell/pip/g;)V

    return-void
.end method

.method public final a(IZ)V
    .locals 0

    iget-object p0, p0, Ls8/d;->h:Lcom/android/wm/shell/pip/d;

    invoke-interface {p0, p1, p2}, Lcom/android/wm/shell/pip/d;->a(IZ)V

    return-void
.end method

.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Ls8/d;->h:Lcom/android/wm/shell/pip/d;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final b(Lcom/android/wm/shell/pip/g;)V
    .locals 2

    const-string v0, "listener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Ls8/d;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Ls8/d;->e:Lcom/android/wm/shell/pip/d;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/wm/shell/pip/d;->b(Lcom/android/wm/shell/pip/g;)V

    iget-object p0, p0, Ls8/d;->e:Lcom/android/wm/shell/pip/d;

    invoke-interface {p0, p1}, Lcom/android/wm/shell/pip/d;->b(Lcom/android/wm/shell/pip/g;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ls8/d;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final m(Landroid/content/ComponentName;Landroid/content/pm/ActivityInfo;Landroid/app/PictureInPictureParams;ILandroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 6

    iget-object v0, p0, Ls8/d;->e:Lcom/android/wm/shell/pip/d;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-interface/range {v0 .. v5}, Lcom/android/wm/shell/pip/d;->m(Landroid/content/ComponentName;Landroid/content/pm/ActivityInfo;Landroid/app/PictureInPictureParams;ILandroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p0

    const-string p1, "this._proxy.startSwipePi\u2026atKeepClearArea\n        )"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
