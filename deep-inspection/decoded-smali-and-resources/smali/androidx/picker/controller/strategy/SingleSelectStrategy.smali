.class public final Landroidx/picker/controller/strategy/SingleSelectStrategy;
.super Landroidx/picker/controller/strategy/Strategy;
.source "SourceFile"


# static fields
.field public static final Companion:La2/g;

.field private static final TAG:Ljava/lang/String; = "SingleSelectStrategy"


# instance fields
.field private final convertAppInfoDataTask:Lb2/b;

.field private final parseAppDataTask:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final singleAppDataTask:Lb2/f;

.field private final viewDataRepository:Lq2/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, La2/g;

    invoke-direct {v0}, La2/g;-><init>()V

    sput-object v0, Landroidx/picker/controller/strategy/SingleSelectStrategy;->Companion:La2/g;

    return-void
.end method

.method public constructor <init>(Ld2/b;)V
    .locals 3

    const-string v0, "appPickerContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroidx/picker/controller/strategy/Strategy;-><init>(Ld2/b;)V

    invoke-virtual {p1}, Ld2/b;->a()Lq2/b;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/controller/strategy/SingleSelectStrategy;->viewDataRepository:Lq2/b;

    new-instance v0, Lb2/b;

    new-instance v1, La2/b;

    const/4 v2, 0x7

    invoke-direct {v1, v2, p1}, La2/b;-><init>(ILq2/b;)V

    invoke-direct {v0, v1}, Lb2/b;-><init>(La2/b;)V

    iput-object v0, p0, Landroidx/picker/controller/strategy/SingleSelectStrategy;->convertAppInfoDataTask:Lb2/b;

    new-instance v0, La2/b;

    const/16 v1, 0x8

    invoke-direct {v0, v1, p1}, La2/b;-><init>(ILq2/b;)V

    new-instance v1, La2/d;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p1}, La2/d;-><init>(ILq2/b;)V

    invoke-static {v0, v1}, Lw6/e;->j(La2/b;La2/d;)La2/c;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/controller/strategy/SingleSelectStrategy;->parseAppDataTask:Lum/c;

    new-instance p1, Lb2/f;

    invoke-direct {p1}, Lb2/f;-><init>()V

    iput-object p1, p0, Landroidx/picker/controller/strategy/SingleSelectStrategy;->singleAppDataTask:Lb2/f;

    return-void
.end method

.method public static final synthetic access$getConvertAppInfoDataTask$p(Landroidx/picker/controller/strategy/SingleSelectStrategy;)Lb2/b;
    .locals 0

    iget-object p0, p0, Landroidx/picker/controller/strategy/SingleSelectStrategy;->convertAppInfoDataTask:Lb2/b;

    return-object p0
.end method


# virtual methods
.method public convert(Ljava/util/List;Ljava/util/Comparator;)Ljava/util/List;
    .locals 8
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

    const-string v0, "dataList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, La2/c;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0, p2}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, p0, Landroidx/picker/controller/strategy/SingleSelectStrategy;->parseAppDataTask:Lum/c;

    invoke-interface {p2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lb2/e;

    invoke-virtual {p2, p1}, Lb2/e;->b(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object p0, p0, Landroidx/picker/controller/strategy/SingleSelectStrategy;->singleAppDataTask:Lb2/f;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lp2/c;

    if-eqz v2, :cond_0

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lp2/c;

    iget-object v1, v1, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    if-eqz v1, :cond_2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    goto/16 :goto_4

    :cond_4
    iget-object p2, p0, Lb2/f;->a:Lv1/g;

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Lv1/g;->dispose()V

    :cond_5
    new-instance p2, Lkotlin/jvm/internal/z;

    invoke-direct {p2}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroidx/picker/loader/select/SelectableItem;

    invoke-virtual {v3}, Landroidx/picker/loader/select/SelectableItem;->isSelected()Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_2

    :cond_7
    const/4 v2, 0x0

    :goto_2
    iput-object v2, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/picker/loader/select/SelectableItem;

    iget-object v5, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroidx/picker/features/observable/ObservableProperty;->setValueSilence(Ljava/lang/Object;)V

    new-instance v5, La2/c;

    const/4 v6, 0x6

    invoke-direct {v5, v6, v3, p2}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v5}, Landroidx/picker/loader/select/SelectableItem;->registerBeforeChangeUpdateListener(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v5

    new-instance v6, Lg1/l;

    const/4 v7, 0x1

    invoke-direct {v6, p2, v3, v7, v0}, Lg1/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v3, v6}, Landroidx/picker/loader/select/SelectableItem;->registerAfterChangeUpdateListener(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v3

    new-array v4, v4, [Lkotlinx/coroutines/DisposableHandle;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    aput-object v3, v4, v7

    invoke-static {v4}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v1}, Lnm/l;->x0(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    goto :goto_3

    :cond_8
    iget-object p2, p2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p2, Landroidx/picker/loader/select/SelectableItem;

    if-eqz p2, :cond_9

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, v0}, Landroidx/picker/features/observable/ObservableProperty;->setValue(Ljava/lang/Object;)V

    :cond_9
    new-instance p2, Lv1/g;

    invoke-direct {p2, v1, v4}, Lv1/g;-><init>(Ljava/util/ArrayList;I)V

    iput-object p2, p0, Lb2/f;->a:Lv1/g;

    :goto_4
    return-object p1
.end method
