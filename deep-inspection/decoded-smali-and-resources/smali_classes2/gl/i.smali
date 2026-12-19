.class public final Lgl/i;
.super Lgl/j0;
.source "SourceFile"


# instance fields
.field public final a:Lgl/t;

.field public final b:Lgl/k;

.field public final c:Lgl/i;


# direct methods
.method public constructor <init>(Lgl/t;Lgl/k;)V
    .locals 0

    invoke-direct {p0}, Lgl/j0;-><init>()V

    iput-object p0, p0, Lgl/i;->c:Lgl/i;

    iput-object p1, p0, Lgl/i;->a:Lgl/t;

    iput-object p2, p0, Lgl/i;->b:Lgl/k;

    return-void
.end method


# virtual methods
.method public final fragmentComponentBuilder()Ldagger/hilt/android/internal/builders/FragmentComponentBuilder;
    .locals 3

    new-instance v0, Lw8/h0;

    iget-object v1, p0, Lgl/i;->a:Lgl/t;

    iget-object v2, p0, Lgl/i;->b:Lgl/k;

    iget-object p0, p0, Lgl/i;->c:Lgl/i;

    invoke-direct {v0, v1, v2, p0}, Lw8/h0;-><init>(Lgl/t;Lgl/k;Lgl/i;)V

    return-object v0
.end method

.method public final getHiltInternalFactoryFactory()Ldagger/hilt/android/internal/lifecycle/DefaultViewModelFactories$InternalFactoryFactory;
    .locals 3

    invoke-virtual {p0}, Lgl/i;->getViewModelKeys()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lgl/v;

    iget-object v2, p0, Lgl/i;->b:Lgl/k;

    iget-object p0, p0, Lgl/i;->a:Lgl/t;

    invoke-direct {v1, p0, v2}, Lgl/v;-><init>(Lgl/t;Lgl/k;)V

    invoke-static {v0, v1}, Ldagger/hilt/android/internal/lifecycle/DefaultViewModelFactories_InternalFactoryFactory_Factory;->newInstance(Ljava/util/Set;Ldagger/hilt/android/internal/builders/ViewModelComponentBuilder;)Ldagger/hilt/android/internal/lifecycle/DefaultViewModelFactories$InternalFactoryFactory;

    move-result-object p0

    return-object p0
.end method

.method public final getViewModelComponentBuilder()Ldagger/hilt/android/internal/builders/ViewModelComponentBuilder;
    .locals 2

    new-instance v0, Lgl/v;

    iget-object v1, p0, Lgl/i;->b:Lgl/k;

    iget-object p0, p0, Lgl/i;->a:Lgl/t;

    invoke-direct {v0, p0, v1}, Lgl/v;-><init>(Lgl/t;Lgl/k;)V

    return-object v0
.end method

.method public final getViewModelKeys()Ljava/util/Set;
    .locals 1

    const-string p0, "com.samsung.app.honeyspace.edge.appsedge.app.viewmodel.AppsEdgeSettingViewModel"

    invoke-static {p0}, Ldagger/internal/Preconditions;->checkNotNullFromProvides(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    sget v0, Lq7/q;->i:I

    new-instance v0, Lq7/n0;

    invoke-direct {v0, p0}, Lq7/n0;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final viewComponentBuilder()Ldagger/hilt/android/internal/builders/ViewComponentBuilder;
    .locals 3

    new-instance v0, Lw8/h0;

    iget-object v1, p0, Lgl/i;->a:Lgl/t;

    iget-object v2, p0, Lgl/i;->b:Lgl/k;

    iget-object p0, p0, Lgl/i;->c:Lgl/i;

    invoke-direct {v0, v1, v2, p0}, Lw8/h0;-><init>(Lgl/t;Lgl/k;Lgl/i;)V

    return-object v0
.end method
