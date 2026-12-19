.class public abstract Lf/w;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final e:Lf/s0;

.field public static final h:I

.field public static i:Ljava/lang/Boolean;

.field public static j:Z

.field public static k:Ljava/lang/Object;

.field public static l:Landroid/content/Context;

.field public static final m:Landroidx/collection/c;

.field public static final n:Ljava/lang/Object;

.field public static final o:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lf/s0;

    new-instance v1, Lf/t0;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lf/t0;-><init>(I)V

    invoke-direct {v0, v1, v2}, Lf/s0;-><init>(Ljava/util/concurrent/Executor;I)V

    sput-object v0, Lf/w;->e:Lf/s0;

    const/16 v0, -0x64

    sput v0, Lf/w;->h:I

    const/4 v0, 0x0

    sput-object v0, Lf/w;->i:Ljava/lang/Boolean;

    sput-boolean v2, Lf/w;->j:Z

    sput-object v0, Lf/w;->k:Ljava/lang/Object;

    sput-object v0, Lf/w;->l:Landroid/content/Context;

    new-instance v0, Landroidx/collection/c;

    invoke-direct {v0}, Landroidx/collection/c;-><init>()V

    sput-object v0, Lf/w;->m:Landroidx/collection/c;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lf/w;->n:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lf/w;->o:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lf/w;->k:Ljava/lang/Object;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lf/w;->l:Landroid/content/Context;

    if-nez v0, :cond_2

    sget-object v0, Lf/w;->m:Landroidx/collection/c;

    invoke-virtual {v0}, Landroidx/collection/c;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf/w;

    if-eqz v1, :cond_1

    check-cast v1, Lf/l0;

    iget-object v1, v1, Lf/l0;->q:Landroid/content/Context;

    if-eqz v1, :cond_1

    sput-object v1, Lf/w;->l:Landroid/content/Context;

    :cond_2
    sget-object v0, Lf/w;->l:Landroid/content/Context;

    if-eqz v0, :cond_3

    const-string v1, "locale"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lf/w;->k:Ljava/lang/Object;

    :cond_3
    sget-object v0, Lf/w;->k:Ljava/lang/Object;

    return-object v0
.end method

.method public static e(Landroid/content/Context;)Z
    .locals 4

    sget-object v0, Lf/w;->i:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    :try_start_0
    sget v0, Lf/r0;->e:I

    invoke-static {}, Lf/q0;->a()I

    move-result v0

    or-int/lit16 v0, v0, 0x80

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lf/r0;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_0

    const-string v0, "autoStoreLocales"

    invoke-virtual {p0, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lf/w;->i:Ljava/lang/Boolean;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "AppCompatDelegate"

    const-string v0, "Checking for metadata for AppLocalesMetadataHolderService : Service not found"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sput-object p0, Lf/w;->i:Ljava/lang/Boolean;

    :cond_0
    :goto_0
    sget-object p0, Lf/w;->i:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static j(Lf/w;)V
    .locals 3

    sget-object v0, Lf/w;->n:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lf/w;->m:Landroidx/collection/c;

    invoke-virtual {v1}, Landroidx/collection/c;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lf/w;

    if-eq v2, p0, :cond_1

    if-nez v2, :cond_0

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public abstract a(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
.end method

.method public abstract c()V
.end method

.method public abstract d()V
.end method

.method public abstract f()V
.end method

.method public abstract g()V
.end method

.method public abstract i()V
.end method

.method public abstract l(I)Z
.end method

.method public abstract m(I)V
.end method

.method public abstract n(Landroid/view/View;)V
.end method

.method public abstract o(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
.end method

.method public abstract p(Ljava/lang/CharSequence;)V
.end method

.method public abstract q(Lj/b;)Lj/c;
.end method
