.class public final Ls8/b;
.super Le5/c;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final synthetic e:Le5/d;

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    new-instance v0, Le5/a;

    invoke-direct {v0}, Le5/a;-><init>()V

    invoke-direct {p0}, Le5/c;-><init>()V

    iput-object v0, p0, Ls8/b;->e:Le5/d;

    const-string v0, "OneHanded"

    iput-object v0, p0, Ls8/b;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final V()V
    .locals 0

    iget-object p0, p0, Ls8/b;->e:Le5/d;

    invoke-interface {p0}, Le5/d;->V()V

    return-void
.end method

.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Ls8/b;->e:Le5/d;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ls8/b;->h:Ljava/lang/String;

    return-object p0
.end method

.method public final v()V
    .locals 0

    iget-object p0, p0, Ls8/b;->e:Le5/d;

    invoke-interface {p0}, Le5/d;->v()V

    return-void
.end method
