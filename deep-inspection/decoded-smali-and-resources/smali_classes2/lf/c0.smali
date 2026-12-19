.class public final Llf/c0;
.super Llf/i0;
.source "SourceFile"


# instance fields
.field public final m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

.field public n:I

.field public o:I

.field public p:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Llf/i0;-><init>()V

    iput-object p1, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    iput p2, p0, Llf/c0;->n:I

    iput p3, p0, Llf/c0;->o:I

    iput p4, p0, Llf/c0;->p:I

    return-void
.end method

.method public static i(Llf/c0;)Llf/c0;
    .locals 4

    iget-object v0, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    iget v1, p0, Llf/c0;->n:I

    iget v2, p0, Llf/c0;->o:I

    iget v3, p0, Llf/c0;->p:I

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p0, "item"

    invoke-static {v0, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Llf/c0;

    invoke-direct {p0, v0, v1, v2, v3}, Llf/c0;-><init>(Lcom/honeyspace/sdk/source/entity/ShortcutItem;III)V

    return-object p0
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .locals 6

    invoke-virtual {p0}, Llf/i0;->getId()I

    move-result v0

    iget-object p0, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "DeepShortcut(id:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " label:"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " intent:"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " user:"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ") iconState:"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final c()I
    .locals 0

    iget p0, p0, Llf/c0;->n:I

    return p0
.end method

.method public final d()I
    .locals 0

    iget p0, p0, Llf/c0;->o:I

    return p0
.end method

.method public final e()I
    .locals 0

    iget p0, p0, Llf/c0;->p:I

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Llf/c0;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Llf/c0;

    iget-object v1, p1, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    iget-object v3, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-static {v3, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Llf/c0;->n:I

    iget v3, p1, Llf/c0;->n:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Llf/c0;->o:I

    iget v3, p1, Llf/c0;->o:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget p0, p0, Llf/c0;->p:I

    iget p1, p1, Llf/c0;->p:I

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final f(I)V
    .locals 0

    iput p1, p0, Llf/c0;->n:I

    return-void
.end method

.method public final g(I)V
    .locals 0

    iput p1, p0, Llf/c0;->o:I

    return-void
.end method

.method public final getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;
    .locals 0

    iget-object p0, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getA11yLabel()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getShortcutId()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getShortcutId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final h(I)V
    .locals 0

    iput p1, p0, Llf/c0;->p:I

    return-void
.end method

.method public final hashCode()I
    .locals 3

    iget-object v0, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Llf/c0;->n:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Llf/c0;->o:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget p0, p0, Llf/c0;->p:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final isDeepShortcutItem()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final j()Lcom/honeyspace/sdk/source/entity/ShortcutItem;
    .locals 0

    iget-object p0, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Llf/c0;->n:I

    iget v1, p0, Llf/c0;->o:I

    iget v2, p0, Llf/c0;->p:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "DeepShortcut(item="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", pageId="

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", x="

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", y="

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
