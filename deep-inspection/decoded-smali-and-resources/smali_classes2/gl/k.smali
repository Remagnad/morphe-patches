.class public final Lgl/k;
.super Lgl/k0;
.source "SourceFile"


# instance fields
.field public final a:Lgl/t;

.field public final b:Lgl/k;

.field public c:Ljavax/inject/Provider;


# direct methods
.method public constructor <init>(Lgl/t;)V
    .locals 2

    invoke-direct {p0}, Lgl/k0;-><init>()V

    iput-object p0, p0, Lgl/k;->b:Lgl/k;

    iput-object p1, p0, Lgl/k;->a:Lgl/t;

    new-instance v0, Lgl/j;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p0, v1, v1}, Lgl/j;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;II)V

    invoke-static {v0}, Ldagger/internal/DoubleCheck;->provider(Ljavax/inject/Provider;)Ljavax/inject/Provider;

    move-result-object p1

    iput-object p1, p0, Lgl/k;->c:Ljavax/inject/Provider;

    return-void
.end method


# virtual methods
.method public final activityComponentBuilder()Ldagger/hilt/android/internal/builders/ActivityComponentBuilder;
    .locals 3

    new-instance v0, Lfe/g;

    iget-object v1, p0, Lgl/k;->a:Lgl/t;

    const/4 v2, 0x0

    iget-object p0, p0, Lgl/k;->b:Lgl/k;

    invoke-direct {v0, v1, p0, v2}, Lfe/g;-><init>(Lgl/t;Lgl/k;I)V

    return-object v0
.end method

.method public final getActivityRetainedLifecycle()Ldagger/hilt/android/ActivityRetainedLifecycle;
    .locals 0

    iget-object p0, p0, Lgl/k;->c:Ljavax/inject/Provider;

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ldagger/hilt/android/ActivityRetainedLifecycle;

    return-object p0
.end method
