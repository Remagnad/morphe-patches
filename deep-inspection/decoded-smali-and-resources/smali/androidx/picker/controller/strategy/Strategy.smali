.class public abstract Landroidx/picker/controller/strategy/Strategy;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final appPickerContext:Ld2/b;


# direct methods
.method public constructor <init>(Ld2/b;)V
    .locals 1

    const-string v0, "appPickerContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/picker/controller/strategy/Strategy;->appPickerContext:Ld2/b;

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 2

    iget-object p0, p0, Landroidx/picker/controller/strategy/Strategy;->appPickerContext:Ld2/b;

    invoke-virtual {p0}, Ld2/b;->a()Lq2/b;

    move-result-object p0

    iget-object p0, p0, Lq2/b;->b:Lm2/e;

    iget-object v0, p0, Lm2/e;->b:Landroidx/picker/loader/select/AllAppsSelectableItem;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/picker/loader/select/AllAppsSelectableItem;->dispose()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lm2/e;->b:Landroidx/picker/loader/select/AllAppsSelectableItem;

    iget-object p0, p0, Lm2/e;->c:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/picker/loader/select/CategorySelectableItem;

    invoke-virtual {v1}, Landroidx/picker/loader/select/CategorySelectableItem;->dispose()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->clear()V

    return-void
.end method

.method public abstract convert(Ljava/util/List;Ljava/util/Comparator;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ln2/b;",
            ">;",
            "Ljava/util/Comparator<",
            "Lp2/h;",
            ">;)",
            "Ljava/util/List<",
            "Lp2/h;",
            ">;"
        }
    .end annotation
.end method

.method public final getAppPickerContext()Ld2/b;
    .locals 0

    iget-object p0, p0, Landroidx/picker/controller/strategy/Strategy;->appPickerContext:Ld2/b;

    return-object p0
.end method
