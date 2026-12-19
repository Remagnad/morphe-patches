.class public final Lxd/m;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

.field public final c:J

.field public final d:J

.field public final e:I

.field public f:I

.field public g:J

.field public h:Z

.field public i:Lkotlinx/coroutines/Job;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/systemui/SystemUiProxy;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemUiProxy"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxd/m;->a:Landroid/content/Context;

    iput-object p2, p0, Lxd/m;->b:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    const-wide/16 p1, 0xc8

    iput-wide p1, p0, Lxd/m;->c:J

    const-wide/16 p1, 0x12c

    iput-wide p1, p0, Lxd/m;->d:J

    const/4 p1, 0x5

    iput p1, p0, Lxd/m;->e:I

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 2

    const/16 v0, 0x8

    iget-object v1, p0, Lxd/m;->b:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    if-eq p1, v0, :cond_3

    const/16 v0, 0x10

    if-eq p1, v0, :cond_1

    const/16 p0, 0x1000

    if-eq p1, p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {v1}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->notifyTaskbarSPluginButtonClicked()V

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lxd/m;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    invoke-interface {v1, p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->notifyAccessibilityButtonClicked(I)V

    goto :goto_1

    :cond_3
    invoke-interface {v1}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->onImeSwitcherPressed()V

    :goto_1
    return-void
.end method

.method public final b()V
    .locals 0

    iget-object p0, p0, Lxd/m;->b:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-interface {p0}, Lcom/honeyspace/sdk/systemui/SystemUiProxy;->notifyTaskbarNavigationBarInitialized()V

    return-void
.end method
