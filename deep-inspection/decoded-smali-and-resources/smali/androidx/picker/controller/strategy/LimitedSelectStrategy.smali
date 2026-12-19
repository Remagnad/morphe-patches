.class public Landroidx/picker/controller/strategy/LimitedSelectStrategy;
.super Landroidx/picker/controller/strategy/Strategy;
.source "SourceFile"


# static fields
.field public static final Companion:La2/f;

.field private static final DEFAULT_LIMIT:I = 0x5

.field private static final TAG:Ljava/lang/String; = "LimitedSelectStrategy"


# instance fields
.field private final convertAppInfoDataTask:Lb2/b;

.field private final limitedSelectableTask$delegate:Lmm/d;

.field private final parseAppDataTask:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final viewDataRepository:Lq2/b;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, La2/f;

    invoke-direct {v0}, La2/f;-><init>()V

    sput-object v0, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->Companion:La2/f;

    return-void
.end method

.method public constructor <init>(Ld2/b;)V
    .locals 3

    const-string v0, "appPickerContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroidx/picker/controller/strategy/Strategy;-><init>(Ld2/b;)V

    invoke-virtual {p1}, Ld2/b;->a()Lq2/b;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->viewDataRepository:Lq2/b;

    new-instance v0, Lb2/b;

    new-instance v1, La2/b;

    const/4 v2, 0x5

    invoke-direct {v1, v2, p1}, La2/b;-><init>(ILq2/b;)V

    invoke-direct {v0, v1}, Lb2/b;-><init>(La2/b;)V

    iput-object v0, p0, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->convertAppInfoDataTask:Lb2/b;

    new-instance v0, La2/b;

    const/4 v1, 0x6

    invoke-direct {v0, v1, p1}, La2/b;-><init>(ILq2/b;)V

    new-instance v1, La2/d;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p1}, La2/d;-><init>(ILq2/b;)V

    invoke-static {v0, v1}, Lw6/e;->j(La2/b;La2/d;)La2/c;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->parseAppDataTask:Lum/c;

    new-instance p1, Lg1/y;

    invoke-direct {p1, v2, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->limitedSelectableTask$delegate:Lmm/d;

    return-void
.end method

.method public static final synthetic access$getConvertAppInfoDataTask$p(Landroidx/picker/controller/strategy/LimitedSelectStrategy;)Lb2/b;
    .locals 0

    iget-object p0, p0, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->convertAppInfoDataTask:Lb2/b;

    return-object p0
.end method

.method private final getLimitedSelectableTask()Lb2/d;
    .locals 0

    iget-object p0, p0, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->limitedSelectableTask$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lb2/d;

    return-object p0
.end method


# virtual methods
.method public convert(Ljava/util/List;Ljava/util/Comparator;)Ljava/util/List;
    .locals 17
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

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "dataList"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, La2/c;

    const/4 v3, 0x2

    move-object/from16 v4, p2

    invoke-direct {v2, v3, v0, v4}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object v4, v0, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->parseAppDataTask:Lum/c;

    invoke-interface {v4, v2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lb2/e;

    invoke-virtual {v2, v1}, Lb2/e;->b(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct/range {p0 .. p0}, Landroidx/picker/controller/strategy/LimitedSelectStrategy;->getLimitedSelectableTask()Lb2/d;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lp2/c;

    if-eqz v6, :cond_0

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v11, 0x0

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lp2/c;

    iget-object v6, v6, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    if-eqz v6, :cond_3

    const/4 v10, 0x1

    goto :goto_2

    :cond_3
    move v10, v11

    :goto_2
    if-eqz v10, :cond_2

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v4, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v2, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lp2/c;

    iget-object v7, v6, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance v8, Lmm/f;

    invoke-direct {v8, v6, v7}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    goto/16 :goto_8

    :cond_6
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_7
    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lmm/f;

    iget-object v9, v8, Lmm/f;->e:Ljava/lang/Object;

    check-cast v9, Lp2/c;

    iget-object v8, v8, Lmm/f;->h:Ljava/lang/Object;

    check-cast v8, Landroidx/picker/loader/select/SelectableItem;

    invoke-virtual {v9}, Lp2/c;->j()Z

    move-result v9

    if-nez v9, :cond_8

    invoke-virtual {v8}, Landroidx/picker/loader/select/SelectableItem;->isSelected()Z

    move-result v8

    if-eqz v8, :cond_8

    const/4 v8, 0x1

    goto :goto_5

    :cond_8
    move v8, v11

    :goto_5
    if-eqz v8, :cond_7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    new-instance v6, Ljava/util/ArrayList;

    invoke-static {v4, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmm/f;

    iget-object v5, v5, Lmm/f;->e:Ljava/lang/Object;

    check-cast v5, Lp2/c;

    invoke-virtual {v5}, Lp2/c;->f()Ln2/c;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_a
    new-instance v4, Ljava/util/HashSet;

    const/16 v5, 0xc

    invoke-static {v6, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-static {v5}, Lzn/a;->Q(I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v6, v4}, Lnm/m;->T0(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    iput-object v4, v0, Lb2/d;->b:Ljava/util/HashSet;

    iget-object v4, v0, Lb2/d;->c:Lv1/g;

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Lv1/g;->dispose()V

    :cond_b
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_7
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmm/f;

    iget-object v5, v4, Lmm/f;->e:Ljava/lang/Object;

    move-object v6, v5

    check-cast v6, Lp2/c;

    iget-object v4, v4, Lmm/f;->h:Ljava/lang/Object;

    move-object v14, v4

    check-cast v14, Landroidx/picker/loader/select/SelectableItem;

    new-instance v4, Landroidx/compose/ui/platform/e;

    const/4 v5, 0x6

    invoke-direct {v4, v5, v0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v14, v4}, Landroidx/picker/loader/select/SelectableItem;->registerBeforeChangeUpdateListener(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v15

    new-instance v9, Lb2/c;

    const/16 v16, 0x0

    move-object v4, v9

    move-object v5, v0

    move-object v7, v14

    move-object v8, v2

    move-object v10, v9

    move/from16 v9, v16

    invoke-direct/range {v4 .. v9}, Lb2/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v14, v10}, Landroidx/picker/loader/select/SelectableItem;->registerAfterChangeUpdateListener(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    move-result-object v4

    new-array v5, v3, [Lkotlinx/coroutines/DisposableHandle;

    aput-object v15, v5, v11

    const/4 v6, 0x1

    aput-object v4, v5, v6

    invoke-static {v5}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-static {v4, v12}, Lnm/l;->x0(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    goto :goto_7

    :cond_c
    const/4 v6, 0x1

    new-instance v2, Lv1/g;

    invoke-direct {v2, v12, v6}, Lv1/g;-><init>(Ljava/util/ArrayList;I)V

    iput-object v2, v0, Lb2/d;->c:Lv1/g;

    :goto_8
    return-object v1
.end method

.method public getItemLimitedSize()I
    .locals 0

    const/4 p0, 0x5

    return p0
.end method
