.class public final Lp2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lp2/g;
.implements Ln2/d;
.implements Lp2/d;
.implements Ln2/g;
.implements Ln2/f;


# instance fields
.field public final a:Ln2/d;

.field public final b:Ll2/b;

.field public final c:Landroidx/picker/loader/select/SelectableItem;

.field public final d:I

.field public final e:Lum/c;

.field public final f:Landroidx/picker/features/observable/UpdateObservableProperty;

.field public final g:Landroidx/picker/features/observable/ObservableProperty;


# direct methods
.method public constructor <init>(Ln2/d;Ll2/b;Landroidx/picker/loader/select/SelectableItem;ILum/c;)V
    .locals 1

    const-string v0, "appInfoData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp2/c;->a:Ln2/d;

    iput-object p2, p0, Lp2/c;->b:Ll2/b;

    iput-object p3, p0, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    iput p4, p0, Lp2/c;->d:I

    iput-object p5, p0, Lp2/c;->e:Lum/c;

    new-instance p2, Landroidx/picker/features/observable/UpdateObservableProperty;

    new-instance p3, Lp2/b;

    const/4 p4, 0x0

    invoke-direct {p3, p1, p4}, Lp2/b;-><init>(Ln2/d;I)V

    const/4 p1, 0x0

    const/4 p4, 0x2

    invoke-direct {p2, p3, p1, p4, p1}, Landroidx/picker/features/observable/UpdateObservableProperty;-><init>(Landroidx/picker/features/observable/e;Lum/c;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lp2/c;->f:Landroidx/picker/features/observable/UpdateObservableProperty;

    new-instance p2, Landroidx/picker/features/observable/ObservableProperty;

    new-instance p3, Landroidx/picker/features/observable/d;

    invoke-direct {p3}, Landroidx/picker/features/observable/d;-><init>()V

    invoke-direct {p2, p3, p1, p4, p1}, Landroidx/picker/features/observable/ObservableProperty;-><init>(Landroidx/picker/features/observable/b;Lum/c;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lp2/c;->g:Landroidx/picker/features/observable/ObservableProperty;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0, p1}, Ln2/d;->a(Z)V

    return-void
.end method

.method public final b(Z)V
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0, p1}, Ln2/d;->b(Z)V

    return-void
.end method

.method public final c()Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->getLabel()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final d()I
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->d()I

    move-result p0

    return p0
.end method

.method public final e()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->e()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lp2/c;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lp2/c;

    iget-object v1, p1, Lp2/c;->a:Ln2/d;

    iget-object v3, p0, Lp2/c;->a:Ln2/d;

    invoke-static {v3, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lp2/c;->b:Ll2/b;

    iget-object v3, p1, Lp2/c;->b:Ll2/b;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    iget-object v3, p1, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lp2/c;->d:I

    iget v3, p1, Lp2/c;->d:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-object p0, p0, Lp2/c;->e:Lum/c;

    iget-object p1, p1, Lp2/c;->e:Lum/c;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final f()Ln2/c;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/b;->f()Ln2/c;

    move-result-object p0

    return-object p0
.end method

.method public final g()Z
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->g()Z

    move-result p0

    return p0
.end method

.method public final getIcon()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public final getKey()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/b;->f()Ln2/c;

    move-result-object p0

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->getLabel()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final h()Z
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->h()Z

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .locals 4

    iget-object v0, p0, Lp2/c;->a:Ln2/d;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lp2/c;->b:Ll2/b;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    const/4 v0, 0x0

    iget-object v2, p0, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    if-nez v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v1, v1, 0x1f

    iget v2, p0, Lp2/c;->d:I

    const/16 v3, 0x1f

    invoke-static {v2, v1, v3}, Li4/e;->e(III)I

    move-result v1

    iget-object p0, p0, Lp2/c;->e:Lum/c;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_1
    add-int/2addr v1, v0

    return v1
.end method

.method public final i()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->i()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final j()Z
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->j()Z

    move-result p0

    return p0
.end method

.method public final k()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->k()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public final l()Ln2/b;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    return-object p0
.end method

.method public final m()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->m()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final n()Landroidx/picker/loader/select/SelectableItem;
    .locals 0

    iget-object p0, p0, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    return-object p0
.end method

.method public final o()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0}, Ln2/d;->o()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0, p1}, Ln2/d;->setIcon(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final setLabel(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lp2/c;->a:Ln2/d;

    invoke-interface {p0, p1}, Ln2/d;->setLabel(Ljava/lang/String;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AppInfoViewData(appInfoData="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lp2/c;->a:Ln2/d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", iconFlow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lp2/c;->b:Ll2/b;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", selectableItem="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lp2/c;->c:Landroidx/picker/loader/select/SelectableItem;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", spanCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lp2/c;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", onActionClick="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lp2/c;->e:Lum/c;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
