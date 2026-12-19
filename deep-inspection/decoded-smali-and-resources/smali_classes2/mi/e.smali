.class public final Lmi/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lmi/a;

.field public b:Lmi/c;

.field public c:Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;

.field public d:Lmi/b;

.field public e:Lmi/b;

.field public f:Lmi/b;

.field public g:Lmi/b;

.field public h:Lmi/d;

.field public final i:Lge/a;

.field public final j:Lge/a;

.field public final k:Lge/a;


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lge/a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lge/a;-><init>(I)V

    iput-object v0, p0, Lmi/e;->i:Lge/a;

    new-instance v0, Lge/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lge/a;-><init>(I)V

    iput-object v0, p0, Lmi/e;->j:Lge/a;

    new-instance v0, Lge/a;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lge/a;-><init>(I)V

    iput-object v0, p0, Lmi/e;->k:Lge/a;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;)Lmi/d;
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lmi/e;->h:Lmi/d;

    if-nez v0, :cond_0

    new-instance v0, Lmi/d;

    invoke-direct {v0, p1}, Lmi/d;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lmi/e;->h:Lmi/d;

    :cond_0
    iget-object p0, p0, Lmi/e;->h:Lmi/d;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    return-object p0
.end method

.method public final b()Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;
    .locals 1

    iget-object v0, p0, Lmi/e;->c:Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;

    if-nez v0, :cond_0

    new-instance v0, Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;

    invoke-direct {v0}, Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;-><init>()V

    iput-object v0, p0, Lmi/e;->c:Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;

    :cond_0
    iget-object p0, p0, Lmi/e;->c:Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    return-object p0
.end method

.method public final c()Lge/a;
    .locals 0

    iget-object p0, p0, Lmi/e;->j:Lge/a;

    return-object p0
.end method

.method public final d()Lge/a;
    .locals 0

    iget-object p0, p0, Lmi/e;->i:Lge/a;

    return-object p0
.end method

.method public final e()Lge/a;
    .locals 0

    iget-object p0, p0, Lmi/e;->k:Lge/a;

    return-object p0
.end method
