.class public final Landroidx/picker3/widget/n;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/Integer;

.field public b:Ljava/lang/Integer;

.field public c:Ljava/lang/Integer;

.field public final d:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/picker3/widget/n;->a:Ljava/lang/Integer;

    iput-object v0, p0, Landroidx/picker3/widget/n;->b:Ljava/lang/Integer;

    iput-object v0, p0, Landroidx/picker3/widget/n;->c:Ljava/lang/Integer;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/picker3/widget/n;->d:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a([I)V
    .locals 3

    if-eqz p1, :cond_1

    array-length v0, p1

    sget v1, Landroidx/picker3/widget/SeslColorPicker;->c0:I

    iget-object p0, p0, Landroidx/picker3/widget/n;->d:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-gt v0, v1, :cond_0

    array-length v0, p1

    :goto_0
    if-ge v2, v0, :cond_1

    aget v1, p1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    sget v0, Landroidx/picker3/widget/SeslColorPicker;->c0:I

    if-ge v2, v0, :cond_1

    aget v0, p1, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method
