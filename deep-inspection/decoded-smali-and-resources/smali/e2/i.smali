.class public Le2/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/picker/features/composable/ComposableStrategy;


# instance fields
.field private final iconFrameList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Le2/e;",
            ">;"
        }
    .end annotation
.end field

.field private final leftFrameList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Le2/e;",
            ">;"
        }
    .end annotation
.end field

.field private final titleFrameList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Le2/e;",
            ">;"
        }
    .end annotation
.end field

.field private final widgetFrameList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Le2/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lh2/b;->values()[Lh2/b;

    move-result-object v0

    invoke-static {v0}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Le2/i;->leftFrameList:Ljava/util/List;

    invoke-static {}, Lg2/a;->values()[Lg2/a;

    move-result-object v0

    invoke-static {v0}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Le2/i;->iconFrameList:Ljava/util/List;

    invoke-static {}, Landroidx/picker/features/composable/title/a;->values()[Landroidx/picker/features/composable/title/a;

    move-result-object v0

    invoke-static {v0}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Le2/i;->titleFrameList:Ljava/util/List;

    invoke-static {}, Landroidx/picker/features/composable/widget/d;->values()[Landroidx/picker/features/composable/widget/d;

    move-result-object v0

    invoke-static {v0}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Le2/i;->widgetFrameList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getIconFrameList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Le2/e;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Le2/i;->iconFrameList:Ljava/util/List;

    return-object p0
.end method

.method public getLeftFrameList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Le2/e;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Le2/i;->leftFrameList:Ljava/util/List;

    return-object p0
.end method

.method public getTitleFrameList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Le2/e;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Le2/i;->titleFrameList:Ljava/util/List;

    return-object p0
.end method

.method public getWidgetFrameList()Ljava/util/List;
    .locals 0

    iget-object p0, p0, Le2/i;->widgetFrameList:Ljava/util/List;

    return-object p0
.end method

.method public selectComposableType(Lp2/h;)Le2/g;
    .locals 1

    const-string p0, "viewData"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p0, p1, Lp2/a;

    if-eqz p0, :cond_0

    sget-object p0, Le2/h;->l:Le2/h;

    goto :goto_0

    :cond_0
    instance-of p0, p1, Lp2/e;

    if-eqz p0, :cond_1

    sget-object p0, Le2/h;->o:Le2/h;

    goto :goto_0

    :cond_1
    instance-of p0, p1, Lp2/c;

    if-eqz p0, :cond_7

    check-cast p1, Lp2/c;

    invoke-virtual {p1}, Lp2/c;->d()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_5

    const/4 v0, 0x4

    if-eq p0, v0, :cond_3

    const/4 p1, 0x5

    if-eq p0, p1, :cond_2

    sget-object p0, Le2/h;->j:Le2/h;

    goto :goto_0

    :cond_2
    sget-object p0, Le2/h;->k:Le2/h;

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Lp2/c;->e()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_4

    sget-object p0, Le2/h;->q:Le2/h;

    goto :goto_0

    :cond_4
    sget-object p0, Le2/h;->p:Le2/h;

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Lp2/c;->e()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_6

    sget-object p0, Le2/h;->n:Le2/h;

    goto :goto_0

    :cond_6
    sget-object p0, Le2/h;->m:Le2/h;

    goto :goto_0

    :cond_7
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
