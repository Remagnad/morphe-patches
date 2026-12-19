.class public final Lgl/w;
.super Lgl/o0;
.source "SourceFile"


# instance fields
.field public a:Lgl/n;


# direct methods
.method public constructor <init>(Lgl/t;Lgl/k;)V
    .locals 7

    invoke-direct {p0}, Lgl/o0;-><init>()V

    new-instance v6, Lgl/n;

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, v6

    move-object v1, p1

    move-object v2, p2

    move-object v3, p0

    invoke-direct/range {v0 .. v5}, Lgl/n;-><init>(Lgl/t;Ldagger/hilt/internal/GeneratedComponent;Ldagger/hilt/internal/GeneratedComponent;II)V

    iput-object v6, p0, Lgl/w;->a:Lgl/n;

    return-void
.end method


# virtual methods
.method public final getHiltViewModelMap()Ljava/util/Map;
    .locals 3

    iget-object p0, p0, Lgl/w;->a:Lgl/n;

    const-string v0, "com.samsung.app.honeyspace.edge.appsedge.app.viewmodel.AppsEdgeSettingViewModel"

    invoke-static {v0, p0}, Lk9/c;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p0, v1, v0

    invoke-static {v0, v1}, Lq7/i0;->b(I[Ljava/lang/Object;)Lq7/i0;

    move-result-object p0

    return-object p0
.end method
