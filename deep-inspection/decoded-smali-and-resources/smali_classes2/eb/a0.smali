.class public final Leb/a0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:Leb/o0;

.field public final synthetic h:Z


# direct methods
.method public constructor <init>(Leb/o0;Z)V
    .locals 0

    iput-object p1, p0, Leb/a0;->e:Leb/o0;

    iput-boolean p2, p0, Leb/a0;->h:Z

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x1

    iget-object v1, p0, Leb/a0;->e:Leb/o0;

    if-eqz p1, :cond_0

    invoke-virtual {v1, v0}, Leb/o0;->E(Z)V

    :cond_0
    sget-object p1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, v1, Leb/o0;->n:Lbb/g;

    if-eqz p1, :cond_1

    iget-object p1, p1, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx0/h;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Lx0/h;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_1

    invoke-static {v1, p1}, Leb/o0;->c(Leb/o0;Landroid/graphics/drawable/Drawable;)V

    :cond_1
    iget-boolean p0, p0, Leb/a0;->h:Z

    if-eqz p0, :cond_2

    invoke-virtual {v1}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0, v0}, Lhb/i0;->h1(I)V

    :cond_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
