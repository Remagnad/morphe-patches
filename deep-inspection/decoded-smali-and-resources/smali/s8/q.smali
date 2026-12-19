.class public final Ls8/q;
.super Lcom/android/wm/shell/startingsurface/c;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public e:Lcom/android/wm/shell/startingsurface/d;

.field public final synthetic h:Lcom/android/wm/shell/startingsurface/d;

.field public final i:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    new-instance v0, Lcom/android/wm/shell/startingsurface/a;

    invoke-direct {v0}, Lcom/android/wm/shell/startingsurface/a;-><init>()V

    invoke-direct {p0}, Lcom/android/wm/shell/startingsurface/c;-><init>()V

    iput-object v0, p0, Ls8/q;->e:Lcom/android/wm/shell/startingsurface/d;

    iput-object v0, p0, Ls8/q;->h:Lcom/android/wm/shell/startingsurface/d;

    const-string v0, "StartingWindow"

    iput-object v0, p0, Ls8/q;->i:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final A(Lcom/android/wm/shell/startingsurface/g;)V
    .locals 0

    iget-object p0, p0, Ls8/q;->h:Lcom/android/wm/shell/startingsurface/d;

    invoke-interface {p0, p1}, Lcom/android/wm/shell/startingsurface/d;->A(Lcom/android/wm/shell/startingsurface/g;)V

    return-void
.end method

.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Ls8/q;->h:Lcom/android/wm/shell/startingsurface/d;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ls8/q;->i:Ljava/lang/String;

    return-object p0
.end method
