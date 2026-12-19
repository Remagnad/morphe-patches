.class public final Lgl/l;
.super Lgl/l0;
.source "SourceFile"


# instance fields
.field public final a:Lgl/t;

.field public final b:Lgl/k;

.field public final c:Lgl/i;

.field public final d:Lgl/l;


# direct methods
.method public constructor <init>(Lgl/t;Lgl/k;Lgl/i;)V
    .locals 0

    invoke-direct {p0}, Lgl/l0;-><init>()V

    iput-object p0, p0, Lgl/l;->d:Lgl/l;

    iput-object p1, p0, Lgl/l;->a:Lgl/t;

    iput-object p2, p0, Lgl/l;->b:Lgl/k;

    iput-object p3, p0, Lgl/l;->c:Lgl/i;

    return-void
.end method


# virtual methods
.method public final getHiltInternalFactoryFactory()Ldagger/hilt/android/internal/lifecycle/DefaultViewModelFactories$InternalFactoryFactory;
    .locals 0

    iget-object p0, p0, Lgl/l;->c:Lgl/i;

    invoke-virtual {p0}, Lgl/i;->getHiltInternalFactoryFactory()Ldagger/hilt/android/internal/lifecycle/DefaultViewModelFactories$InternalFactoryFactory;

    move-result-object p0

    return-object p0
.end method

.method public final viewWithFragmentComponentBuilder()Ldagger/hilt/android/internal/builders/ViewWithFragmentComponentBuilder;
    .locals 7

    new-instance v6, Lw8/h;

    iget-object v1, p0, Lgl/l;->a:Lgl/t;

    iget-object v2, p0, Lgl/l;->b:Lgl/k;

    iget-object v3, p0, Lgl/l;->c:Lgl/i;

    iget-object v4, p0, Lgl/l;->d:Lgl/l;

    const/4 v5, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lw8/h;-><init>(Lgl/t;Lgl/k;Lgl/i;Lgl/l;I)V

    return-object v6
.end method
