.class public final Lgl/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lw4/c;
.implements Lbi/a;
.implements Lll/v;
.implements Lpl/g;
.implements Ltl/e;
.implements Ldagger/hilt/android/components/ServiceComponent;
.implements Ldagger/hilt/internal/GeneratedComponent;


# instance fields
.field public final a:Lgl/t;

.field public b:Lgl/j;


# direct methods
.method public constructor <init>(Lgl/t;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgl/r;->a:Lgl/t;

    new-instance v0, Lgl/j;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, p1, p0, v1, v2}, Lgl/j;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v0, p0, Lgl/r;->b:Lgl/j;

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/gesture/utils/Vibrator;
    .locals 3

    new-instance v0, Lcom/honeyspace/gesture/utils/Vibrator;

    iget-object p0, p0, Lgl/r;->a:Lgl/t;

    iget-object v1, p0, Lgl/t;->a:Ldagger/hilt/android/internal/modules/ApplicationContextModule;

    invoke-static {v1}, Ldagger/hilt/android/internal/modules/ApplicationContextModule_ProvideContextFactory;->provideContext(Ldagger/hilt/android/internal/modules/ApplicationContextModule;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lgl/t;->l:Ljavax/inject/Provider;

    invoke-interface {v2}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-object p0, p0, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-direct {v0, v1, v2, p0}, Lcom/honeyspace/gesture/utils/Vibrator;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;)V

    return-object v0
.end method
