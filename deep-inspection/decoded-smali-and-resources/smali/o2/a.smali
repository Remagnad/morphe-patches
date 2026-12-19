.class public final Lo2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln2/b;


# instance fields
.field public final a:Ln2/c;

.field public final b:Landroid/graphics/drawable/Drawable;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/util/List;


# direct methods
.method public constructor <init>(Ln2/c;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/util/List;)V
    .locals 1

    const-string v0, "label"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appInfoDataList"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo2/a;->a:Ln2/c;

    iput-object p2, p0, Lo2/a;->b:Landroid/graphics/drawable/Drawable;

    iput-object p3, p0, Lo2/a;->c:Ljava/lang/String;

    iput-object p4, p0, Lo2/a;->d:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final f()Ln2/c;
    .locals 0

    iget-object p0, p0, Lo2/a;->a:Ln2/c;

    return-object p0
.end method

.method public final g()Z
    .locals 2

    iget-object p0, p0, Lo2/a;->d:Ljava/util/List;

    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln2/d;

    invoke-interface {v0}, Ln2/d;->g()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method
