.class public final Landroidx/picker/controller/strategy/AppItemStrategy;
.super Landroidx/picker/controller/strategy/Strategy;
.source "SourceFile"


# static fields
.field public static final Companion:La2/e;

.field private static final TAG:Ljava/lang/String; = "AppItemStrategy"


# instance fields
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

    new-instance v0, La2/e;

    invoke-direct {v0}, La2/e;-><init>()V

    sput-object v0, Landroidx/picker/controller/strategy/AppItemStrategy;->Companion:La2/e;

    return-void
.end method

.method public constructor <init>(Ld2/b;)V
    .locals 3

    const-string v0, "appPickerContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroidx/picker/controller/strategy/Strategy;-><init>(Ld2/b;)V

    invoke-virtual {p1}, Ld2/b;->a()Lq2/b;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/controller/strategy/AppItemStrategy;->viewDataRepository:Lq2/b;

    new-instance v0, Lb2/b;

    new-instance v1, La2/b;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p1}, La2/b;-><init>(ILq2/b;)V

    invoke-direct {v0, v1}, Lb2/b;-><init>(La2/b;)V

    iput-object v0, p0, Landroidx/picker/controller/strategy/AppItemStrategy;->convertAppInfoDataTask:Lb2/b;

    new-instance v0, La2/b;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p1}, La2/b;-><init>(ILq2/b;)V

    new-instance v1, La2/d;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, La2/d;-><init>(ILq2/b;)V

    invoke-static {v0, v1}, Lw6/e;->j(La2/b;La2/d;)La2/c;

    move-result-object p1

    iput-object p1, p0, Landroidx/picker/controller/strategy/AppItemStrategy;->parseAppDataTask:Lum/c;

    return-void
.end method

.method public static final synthetic access$getConvertAppInfoDataTask$p(Landroidx/picker/controller/strategy/AppItemStrategy;)Lb2/b;
    .locals 0

    iget-object p0, p0, Landroidx/picker/controller/strategy/AppItemStrategy;->convertAppInfoDataTask:Lb2/b;

    return-object p0
.end method


# virtual methods
.method public convert(Ljava/util/List;Ljava/util/Comparator;)Ljava/util/List;
    .locals 2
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

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0, p2}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p0, p0, Landroidx/picker/controller/strategy/AppItemStrategy;->parseAppDataTask:Lum/c;

    invoke-interface {p0, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lb2/e;

    invoke-virtual {p0, p1}, Lb2/e;->b(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method
