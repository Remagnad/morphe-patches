.class public final Landroidx/picker/controller/strategy/AllSelectStrategy;
.super Landroidx/picker/controller/strategy/Strategy;
.source "SourceFile"


# static fields
.field public static final Companion:La2/a;

.field private static final TAG:Ljava/lang/String; = "AllSelectStrategy"


# instance fields
.field private final addAllAppsTask:Lb2/a;

.field private final convertAppInfoDataTask:Lb2/b;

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

    new-instance v0, La2/a;

    invoke-direct {v0}, La2/a;-><init>()V

    sput-object v0, Landroidx/picker/controller/strategy/AllSelectStrategy;->Companion:La2/a;

    return-void
.end method

.method public constructor <init>(Ld2/b;)V
    .locals 3

    const-string v0, "appPickerContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroidx/picker/controller/strategy/Strategy;-><init>(Ld2/b;)V

    invoke-virtual {p1}, Ld2/b;->a()Lq2/b;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/controller/strategy/AllSelectStrategy;->viewDataRepository:Lq2/b;

    new-instance v0, Lb2/b;

    new-instance v1, La2/b;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, La2/b;-><init>(ILq2/b;)V

    invoke-direct {v0, v1}, Lb2/b;-><init>(La2/b;)V

    iput-object v0, p0, Landroidx/picker/controller/strategy/AllSelectStrategy;->convertAppInfoDataTask:Lb2/b;

    new-instance v0, La2/b;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p1}, La2/b;-><init>(ILq2/b;)V

    new-instance v1, La2/d;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p1}, La2/d;-><init>(ILq2/b;)V

    invoke-static {v0, v1}, Lw6/e;->j(La2/b;La2/d;)La2/c;

    move-result-object v0

    iput-object v0, p0, Landroidx/picker/controller/strategy/AllSelectStrategy;->parseAppDataTask:Lum/c;

    new-instance v0, Lb2/a;

    new-instance v1, La2/b;

    invoke-direct {v1, v2, p1}, La2/b;-><init>(ILq2/b;)V

    invoke-direct {v0, v1}, Lb2/a;-><init>(La2/b;)V

    iput-object v0, p0, Landroidx/picker/controller/strategy/AllSelectStrategy;->addAllAppsTask:Lb2/a;

    return-void
.end method

.method public static final synthetic access$getConvertAppInfoDataTask$p(Landroidx/picker/controller/strategy/AllSelectStrategy;)Lb2/b;
    .locals 0

    iget-object p0, p0, Landroidx/picker/controller/strategy/AllSelectStrategy;->convertAppInfoDataTask:Lb2/b;

    return-object p0
.end method


# virtual methods
.method public convert(Ljava/util/List;Ljava/util/Comparator;)Ljava/util/List;
    .locals 4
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

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p2}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, p0, Landroidx/picker/controller/strategy/AllSelectStrategy;->parseAppDataTask:Lum/c;

    invoke-interface {p2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lb2/e;

    invoke-virtual {p2, p1}, Lb2/e;->b(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object p0, p0, Landroidx/picker/controller/strategy/AllSelectStrategy;->addAllAppsTask:Lb2/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lp2/c;

    if-eqz v3, :cond_0

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget-object p0, p0, Lb2/a;->a:Lum/c;

    invoke-interface {p0, p2}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lp2/a;

    invoke-virtual {p1, v1, p0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-object p1
.end method
