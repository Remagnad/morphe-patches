.class public final Lue/h;
.super Landroidx/databinding/ObservableMap$OnMapChangedCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lue/i;

.field public final synthetic b:Lum/e;


# direct methods
.method public constructor <init>(Lue/i;Lue/q;)V
    .locals 0

    iput-object p1, p0, Lue/h;->a:Lue/i;

    iput-object p2, p0, Lue/h;->b:Lum/e;

    invoke-direct {p0}, Landroidx/databinding/ObservableMap$OnMapChangedCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMapChanged(Landroidx/databinding/ObservableMap;Ljava/lang/Object;)V
    .locals 3

    check-cast p2, Ljava/lang/Integer;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object p2, p0, Lue/h;->a:Lue/i;

    iget-object v0, p2, Lue/i;->m:Landroidx/databinding/ObservableArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DrzTaskLockCache changed, lockedTasks = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lue/h;->b:Lum/e;

    invoke-interface {p0, p1, v0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
