.class public final Lue/n;
.super Landroidx/databinding/ObservableMap$OnMapChangedCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lue/o;

.field public final synthetic b:Lum/e;


# direct methods
.method public constructor <init>(Lue/o;Lue/q;)V
    .locals 0

    iput-object p1, p0, Lue/n;->a:Lue/o;

    iput-object p2, p0, Lue/n;->b:Lum/e;

    invoke-direct {p0}, Landroidx/databinding/ObservableMap$OnMapChangedCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMapChanged(Landroidx/databinding/ObservableMap;Ljava/lang/Object;)V
    .locals 3

    check-cast p2, Ljava/lang/Integer;

    iget-object p1, p0, Lue/n;->a:Lue/o;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-object v1, p1, Lue/o;->l:Landroidx/databinding/ObservableArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "InternalTaskLockCache changed, lockedTasks = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p0, p0, Lue/n;->b:Lum/e;

    invoke-interface {p0, p1, v0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
