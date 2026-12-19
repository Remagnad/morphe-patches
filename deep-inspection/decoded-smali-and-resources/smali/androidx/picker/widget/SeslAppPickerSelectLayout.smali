.class public Landroidx/picker/widget/SeslAppPickerSelectLayout;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lx1/a;


# static fields
.field public static final synthetic C:I


# instance fields
.field public final A:I

.field public B:I

.field public e:Landroidx/picker/widget/u;

.field public final h:Landroid/widget/FrameLayout;

.field public final i:Landroidx/picker/widget/SeslAppPickerGridView;

.field public j:Z

.field public k:Landroidx/picker/widget/b;

.field public final l:Landroidx/picker/widget/m;

.field public final m:Landroid/widget/TextView;

.field public final n:Landroid/widget/TextView;

.field public o:Z

.field public final p:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final q:Landroid/widget/FrameLayout;

.field public final r:Landroid/view/View;

.field public s:Z

.field public t:Z

.field public u:I

.field public v:I

.field public w:I

.field public final x:I

.field public y:Landroidx/picker/widget/t;

.field public final z:Landroidx/picker/widget/f0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    const-string v0, "AppPickerSelectLayout Type is wrong ="

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v1, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput-boolean v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j:Z

    const/4 v2, 0x0

    iput-object v2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->k:Landroidx/picker/widget/b;

    new-instance v3, Landroidx/picker/widget/m;

    invoke-direct {v3}, Landroidx/picker/widget/m;-><init>()V

    iput-object v3, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    iput-boolean v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->o:Z

    const/4 v3, 0x1

    iput-boolean v3, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->t:Z

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f070572

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    iput v4, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->x:I

    iput-object v2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->y:Landroidx/picker/widget/t;

    new-instance v4, Landroidx/picker/widget/f0;

    invoke-direct {v4, p0}, Landroidx/picker/widget/f0;-><init>(Landroid/view/ViewGroup;)V

    iput-object v4, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->z:Landroidx/picker/widget/f0;

    iput v3, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->A:I

    iput v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->B:I

    :try_start_0
    sget-object v4, Ls1/a;->d:[I

    invoke-virtual {p1, p2, v4, v1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v2

    const/4 p2, -0x1

    invoke-virtual {v2, v1, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    if-ltz p2, :cond_0

    const/4 v4, 0x3

    invoke-static {v4}, Landroidx/appcompat/widget/b3;->i(I)[I

    move-result-object v5

    array-length v5, v5

    if-ge p2, v5, :cond_0

    invoke-static {v4}, Landroidx/appcompat/widget/b3;->i(I)[I

    move-result-object v0

    aget p2, v0, p2

    iput p2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->A:I

    goto :goto_1

    :catchall_0
    move-exception p0

    goto/16 :goto_2

    :catch_0
    move-exception p2

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lx1/b;->b(Lx1/a;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :goto_0
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    :goto_1
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    :cond_1
    const-string p2, "layout_inflater"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v0, 0x7f0d011f

    invoke-virtual {p2, v0, p0, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    const p2, 0x7f0a043b

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->p:Landroidx/constraintlayout/widget/ConstraintLayout;

    const p2, 0x7f0a0490

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->q:Landroid/widget/FrameLayout;

    new-instance v0, Landroidx/picker/widget/h;

    invoke-direct {v0, p0, v1}, Landroidx/picker/widget/h;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {p2, v0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    const p2, 0x7f0a008d

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->h:Landroid/widget/FrameLayout;

    const v0, 0x7f0a02e7

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->m:Landroid/widget/TextView;

    const v0, 0x7f0a0494

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->n:Landroid/widget/TextView;

    new-instance v2, Landroidx/picker/widget/h;

    invoke-direct {v2, p0, v3}, Landroidx/picker/widget/h;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    const v0, 0x7f0a037d

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->r:Landroid/view/View;

    new-instance v2, Landroidx/picker/widget/f;

    invoke-direct {v2, v1, p0, p1}, Landroidx/picker/widget/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const v0, 0x7f0a0491

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/picker/widget/SeslAppPickerGridView;

    iput-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    new-instance v2, Landroidx/picker/widget/h;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Landroidx/picker/widget/h;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    invoke-virtual {v0, v1}, Landroidx/picker/widget/u;->setAppListOrder(I)V

    iget-object v2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    invoke-virtual {v2}, Landroidx/picker/widget/m;->b()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/picker/widget/u;->k(Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->seslSetGoToTopEnabled(Z)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->seslSetFastScrollerEnabled(Z)V

    new-instance v2, Landroidx/picker/widget/g;

    invoke-direct {v2, v1, p0, p1}, Landroidx/picker/widget/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroidx/picker/widget/u;->setOnItemClickEventListener(Landroidx/picker/widget/a;)V

    invoke-virtual {p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l()Z

    move-result v0

    iput-boolean v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->s:Z

    invoke-virtual {p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->q()V

    new-instance v0, Landroidx/picker/widget/d;

    invoke-direct {v0, p1, v1}, Landroidx/picker/widget/d;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    new-instance p2, Landroidx/picker/widget/j;

    invoke-direct {p2, p0}, Landroidx/picker/widget/j;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;)V

    invoke-virtual {p1, p2}, Landroidx/picker/widget/u;->setOnStateChangeListener(Landroidx/picker/widget/b;)V

    return-void

    :goto_2
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    :cond_2
    throw p0
.end method

.method public static e(Ln2/d;)Ln2/d;
    .locals 2

    new-instance v0, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    invoke-direct {v0, p0}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;-><init>(Ln2/d;)V

    invoke-interface {p0}, Ln2/d;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v1}, Lxn/s;->R(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->setIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    move-result-object v0

    invoke-interface {p0}, Ln2/d;->k()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-static {p0}, Lxn/s;->R(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->setSubIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->build()Ln2/d;

    move-result-object p0

    return-object p0
.end method

.method public static g(Ljava/util/ArrayList;Ln2/c;)Lo2/a;
    .locals 5

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo2/a;

    iget-object v2, v0, Lo2/a;->d:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ln2/d;

    invoke-interface {v3}, Ln2/b;->f()Ln2/c;

    move-result-object v4

    invoke-virtual {v4, p1}, Ln2/c;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v1, v3

    :cond_2
    if-eqz v1, :cond_0

    return-object v0

    :cond_3
    return-object v1
.end method

.method public static h(Ljava/util/List;)Ljava/util/ArrayList;
    .locals 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/b;

    instance-of v2, v1, Lo2/b;

    if-eqz v2, :cond_1

    check-cast v1, Lo2/b;

    iget-object v1, v1, Lo2/b;->c:Ljava/util/List;

    const-class v2, Lo2/a;

    invoke-static {v1, v2}, Lnm/m;->F0(Ljava/util/List;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_1
    instance-of v2, v1, Lo2/a;

    if-eqz v2, :cond_0

    check-cast v1, Lo2/a;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private setItemDecoration(I)V
    .locals 4

    :goto_0
    iget-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecorationAt(I)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 v1, -0x2

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    new-instance p1, Landroidx/picker/widget/n;

    invoke-direct {p1, v2}, Landroidx/picker/widget/n;-><init>(I)V

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput v2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v3, 0x7f07057a

    invoke-virtual {p1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    new-instance v3, Lc2/a;

    invoke-direct {v3, p1, v1}, Lc2/a;-><init>(II)V

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    :goto_1
    new-instance p1, Lc2/d;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {p1, p0}, Lc2/d;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->seslSetFillBottomEnabled(Z)V

    return-void
.end method


# virtual methods
.method public final a(Ln2/d;)V
    .locals 4

    invoke-interface {p1}, Ln2/d;->j()Z

    move-result v0

    const-string v1, " is already added"

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v0

    iget-object v2, p0, Landroidx/picker/widget/m;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lx1/b;->d(Lx1/a;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v2, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v0

    iget-object v2, p0, Landroidx/picker/widget/m;->h:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lx1/b;->d(Lx1/a;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v2, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public final b(Ljava/util/List;)V
    .locals 8

    iget-boolean v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    iget-object v0, v0, Landroidx/picker/widget/u;->j:Ly1/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "list"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ln2/b;

    iget-object v5, v0, Ly1/a;->d:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    instance-of v6, v5, Ljava/util/Collection;

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ln2/b;

    invoke-interface {v6}, Ln2/b;->f()Ln2/c;

    move-result-object v6

    invoke-interface {v4}, Ln2/b;->f()Ln2/c;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v3, 0x0

    :cond_3
    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v3

    if-eqz p1, :cond_5

    iget-object p1, v0, Ly1/a;->d:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object p1, v0, Ly1/a;->d:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v0, p1}, Ly1/a;->f(Ljava/util/List;)V

    :cond_5
    new-instance p1, Landroidx/picker/widget/e;

    const/4 v0, 0x3

    invoke-direct {p1, p0, v0}, Landroidx/picker/widget/e;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_6
    return-void
.end method

.method public final c(Lo2/a;)V
    .locals 2

    invoke-virtual {p0, p1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->k(Lo2/a;)V

    new-instance v0, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    iget-object v1, p1, Lo2/a;->a:Ln2/c;

    invoke-direct {v0, v1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;-><init>(Ln2/c;)V

    iget-object v1, p1, Lo2/a;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->setLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    move-result-object v0

    iget-object v1, p1, Lo2/a;->b:Landroid/graphics/drawable/Drawable;

    invoke-static {v1}, Lxn/s;->R(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->setIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lo2/a;->g()Z

    move-result p1

    invoke-virtual {v0, p1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->setSelected(Z)Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->build()Ln2/d;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->a(Ln2/d;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ln2/b;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->b(Ljava/util/List;)V

    return-void
.end method

.method public final d()V
    .locals 3

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Landroidx/picker/widget/m;->h:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/d;

    invoke-interface {v1}, Ln2/d;->j()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v1}, Ln2/b;->f()Ln2/c;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final f(I)I
    .locals 1

    iget p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->A:I

    invoke-static {p0}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    return p1
.end method

.method public getAppDataList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ln2/b;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {p0}, Landroidx/picker/widget/u;->getAppDataList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getAppPickerStateView()Landroidx/picker/widget/u;
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    return-object p0
.end method

.method public getLogTag()Ljava/lang/String;
    .locals 0

    const-string p0, "SeslAppPickerSelectLayout"

    return-object p0
.end method

.method public final i(Z)V
    .locals 8

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->f(I)I

    move-result v0

    iget-boolean v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    iget-object v4, v1, Landroidx/picker/widget/m;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v4}, Ljava/util/AbstractMap;->size()I

    move-result v4

    iget-object v1, v1, Landroidx/picker/widget/m;->h:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/AbstractMap;->size()I

    move-result v1

    add-int/2addr v1, v4

    if-lez v1, :cond_0

    iget-boolean v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->t:Z

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-object v4, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->q:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-lez v5, :cond_1

    iget-boolean v5, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->t:Z

    if-eqz v5, :cond_1

    move v5, v2

    goto :goto_1

    :cond_1
    move v5, v3

    :goto_1
    if-ne v0, v2, :cond_3

    if-eqz v1, :cond_2

    const/4 v2, 0x5

    goto :goto_2

    :cond_2
    const/4 v2, 0x4

    goto :goto_2

    :cond_3
    if-eqz v1, :cond_4

    const/4 v2, 0x3

    goto :goto_2

    :cond_4
    if-eqz v5, :cond_5

    const/4 v2, 0x2

    :cond_5
    :goto_2
    iget v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->B:I

    if-eq v0, v2, :cond_7

    iput v2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->B:I

    iget-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->r:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    new-instance v6, Landroidx/constraintlayout/widget/o;

    invoke-direct {v6}, Landroidx/constraintlayout/widget/o;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v2}, Landroid/support/v4/media/e;->e(I)I

    move-result v2

    invoke-virtual {v6, v7, v2}, Landroidx/constraintlayout/widget/o;->c(Landroid/content/Context;I)V

    iget-object v2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->p:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v6, v2}, Landroidx/constraintlayout/widget/o;->a(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_6

    new-instance p1, Landroid/transition/ChangeBounds;

    invoke-direct {p1}, Landroid/transition/ChangeBounds;-><init>()V

    new-instance v0, Landroidx/picker/widget/k;

    invoke-direct {v0, p0}, Landroidx/picker/widget/k;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;)V

    invoke-virtual {p1, v0}, Landroid/transition/Transition;->addListener(Landroid/transition/Transition$TransitionListener;)Landroid/transition/Transition;

    invoke-virtual {v2}, Landroid/view/View;->clearAnimation()V

    invoke-static {v2, p1}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    goto :goto_3

    :cond_6
    invoke-static {v2}, Landroid/transition/TransitionManager;->endTransitions(Landroid/view/ViewGroup;)V

    :cond_7
    :goto_3
    if-eqz v5, :cond_8

    goto :goto_4

    :cond_8
    const/16 v3, 0x8

    :goto_4
    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final j(Ln2/d;)V
    .locals 4

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v0

    iget-object v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    iget-object v2, v1, Landroidx/picker/widget/m;->h:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v0}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2, v0}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget-object v1, v1, Landroidx/picker/widget/m;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1, v0}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget-boolean v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j:Z

    if-eqz v0, :cond_4

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    iget-object p0, p0, Landroidx/picker/widget/u;->j:Ly1/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ly1/a;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ln2/b;

    invoke-interface {v2}, Ln2/b;->f()Ln2/c;

    move-result-object v2

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    check-cast v1, Ln2/b;

    if-eqz v1, :cond_4

    iget-object p1, p0, Ly1/a;->d:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Ly1/a;->d:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p0, p1}, Ly1/a;->f(Ljava/util/List;)V

    :cond_4
    return-void
.end method

.method public final k(Lo2/a;)V
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object p1, p1, Lo2/a;->d:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/d;

    invoke-interface {v1}, Ln2/b;->f()Ln2/c;

    move-result-object v1

    iget-object v2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l:Landroidx/picker/widget/m;

    invoke-virtual {v2, v1}, Landroidx/picker/widget/m;->a(Ln2/c;)Ln2/d;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ln2/b;->f()Ln2/c;

    move-result-object v3

    iget-object v4, v2, Landroidx/picker/widget/m;->h:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v3}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4, v3}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iget-object v2, v2, Landroidx/picker/widget/m;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v3}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v2, v3}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-boolean p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j:Z

    if-eqz p1, :cond_7

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    iget-object p0, p0, Landroidx/picker/widget/u;->j:Ly1/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/b;

    invoke-interface {v1}, Ln2/b;->f()Ln2/c;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-static {p1}, Lnm/m;->a1(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Ly1/a;->d:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ln2/b;

    invoke-interface {v3}, Ln2/b;->f()Ln2/c;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_6
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_7

    iget-object p1, p0, Ly1/a;->d:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    iget-object p1, p0, Ly1/a;->d:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p0, p1}, Ly1/a;->f(Ljava/util/List;)V

    :cond_7
    return-void
.end method

.method public final l()Z
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    instance-of v2, v0, Landroid/app/Activity;

    if-eqz v2, :cond_0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v0}, Landroid/content/res/Configuration;->semIsPopOver()Z

    move-result v0

    or-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "Failed to call semIsPopOver"

    invoke-static {p0, v0}, Lx1/b;->d(Lx1/a;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final m(Ln2/c;)V
    .locals 6

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroidx/activity/l;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Landroidx/activity/l;-><init>(ILjava/lang/Object;)V

    iget-object v1, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v2, v1, Lt1/h;->e:Lt1/c;

    iget-object v2, v2, Lt1/c;->h:Ljava/util/ArrayList;

    const-string v3, "wrappedAdapter.getDataSetFiltered()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lp2/h;

    invoke-interface {v4}, Lp2/h;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    move v3, v5

    :goto_1
    if-ne v3, v5, :cond_3

    move p1, v5

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Lt1/h;->b()I

    move-result p1

    add-int/2addr p1, v3

    :goto_2
    if-ne p1, v5, :cond_4

    goto :goto_3

    :cond_4
    iget-object v1, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    invoke-virtual {v1, p1}, Lt1/h;->getItemId(I)J

    move-result-wide v1

    new-instance v3, Landroidx/picker/widget/r;

    invoke-direct {v3, p0, v1, v2}, Landroidx/picker/widget/r;-><init>(Landroidx/picker/widget/SeslAppPickerGridView;J)V

    iput-object v3, p0, Landroidx/picker/widget/u;->p:Landroidx/picker/widget/r;

    invoke-virtual {p0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForItemId(J)Landroidx/recyclerview/widget/t2;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Landroidx/recyclerview/widget/t2;->getAbsoluteAdapterPosition()I

    move-result v2

    if-eq v2, v5, :cond_6

    instance-of v1, v1, Lv1/l;

    if-eqz v1, :cond_6

    iget-object v1, p0, Landroidx/picker/widget/u;->q:Lkotlinx/coroutines/DisposableHandle;

    if-eqz v1, :cond_5

    invoke-interface {v1}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    :cond_5
    iget-object v1, p0, Landroidx/picker/widget/u;->p:Landroidx/picker/widget/r;

    invoke-virtual {v1}, Landroidx/picker/widget/r;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/DisposableHandle;

    iput-object v1, p0, Landroidx/picker/widget/u;->q:Lkotlinx/coroutines/DisposableHandle;

    :cond_6
    new-instance v1, Lq0/n;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2, v0}, Lq0/n;-><init>(IILjava/lang/Object;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    iget-object p0, p0, Landroidx/picker/widget/u;->e:Lt1/h;

    invoke-virtual {p0, p1}, Lt1/h;->getItemId(I)J

    :goto_3
    return-void
.end method

.method public final n(Ljava/util/List;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln2/b;

    instance-of v1, v0, Ln2/d;

    if-eqz v1, :cond_2

    check-cast v0, Ln2/d;

    invoke-interface {v0}, Ln2/d;->g()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e(Ln2/d;)Ln2/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->a(Ln2/d;)V

    goto :goto_0

    :cond_2
    instance-of v1, v0, Lo2/a;

    if-eqz v1, :cond_3

    check-cast v0, Lo2/a;

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->o(Lo2/a;)V

    goto :goto_0

    :cond_3
    instance-of v1, v0, Lo2/b;

    if-eqz v1, :cond_1

    check-cast v0, Lo2/b;

    iget-object v0, v0, Lo2/b;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ln2/b;

    instance-of v2, v1, Ln2/d;

    if-eqz v2, :cond_5

    check-cast v1, Ln2/d;

    invoke-interface {v1}, Ln2/d;->g()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {v1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e(Ln2/d;)Ln2/d;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->a(Ln2/d;)V

    goto :goto_1

    :cond_5
    instance-of v2, v1, Lo2/a;

    if-eqz v2, :cond_4

    check-cast v1, Lo2/a;

    invoke-virtual {p0, v1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->o(Lo2/a;)V

    goto :goto_1

    :cond_6
    return-void
.end method

.method public final o(Lo2/a;)V
    .locals 2

    invoke-virtual {p1}, Lo2/a;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->k(Lo2/a;)V

    new-instance v0, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    iget-object v1, p1, Lo2/a;->a:Ln2/c;

    invoke-direct {v0, v1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;-><init>(Ln2/c;)V

    iget-object v1, p1, Lo2/a;->b:Landroid/graphics/drawable/Drawable;

    invoke-static {v1}, Lxn/s;->R(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->setIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    move-result-object v0

    iget-object p1, p1, Lo2/a;->c:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->setLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/picker/model/AppData$GridRemoveAppDataBuilder;->build()Ln2/d;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->a(Ln2/d;)V

    return-void

    :cond_0
    iget-object p1, p1, Lo2/a;->d:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ln2/d;

    invoke-interface {v0}, Ln2/d;->g()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e(Ln2/d;)Ln2/d;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->a(Ln2/d;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->l()Z

    move-result p1

    iput-boolean p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->s:Z

    const/4 p1, 0x1

    iget v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->A:I

    if-ne v0, p1, :cond_0

    invoke-virtual {p0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->q()V

    :cond_0
    return-void
.end method

.method public final onMeasure(II)V
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-object p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->q:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-gtz p1, :cond_0

    iget-boolean p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->j:Z

    if-eqz p1, :cond_1

    :cond_0
    new-instance p1, Landroidx/picker/widget/e;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Landroidx/picker/widget/e;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public final p()V
    .locals 5

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->s:Z

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->f(I)I

    move-result v0

    if-eq v0, v2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->u:I

    sub-int/2addr v0, v1

    iget v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->w:I

    sub-int/2addr v0, v1

    iget v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->v:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->m:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->x:I

    const/4 v4, 0x0

    if-le v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v4

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :cond_2
    :goto_1
    iget-boolean v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->t:Z

    if-eq v0, v3, :cond_3

    iput-boolean v3, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->t:Z

    new-instance v0, Landroidx/picker/widget/e;

    invoke-direct {v0, p0, v2}, Landroidx/picker/widget/e;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method

.method public final q()V
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->f(I)I

    move-result v0

    invoke-direct {p0, v0}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->setItemDecoration(I)V

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i:Landroidx/picker/widget/SeslAppPickerGridView;

    if-ne v0, v1, :cond_0

    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-direct {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>()V

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->l1(I)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroidx/picker/widget/l;

    invoke-direct {v1, v3, v0}, Landroidx/picker/widget/l;-><init>(Landroidx/picker/widget/SeslAppPickerGridView;Landroidx/picker/adapter/layoutmanager/AutoFitGridLayoutManager;)V

    iput-object v1, v0, Landroidx/recyclerview/widget/GridLayoutManager;->R:Landroidx/recyclerview/widget/i0;

    :goto_0
    invoke-virtual {v3, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    invoke-virtual {p0, v2}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i(Z)V

    return-void
.end method

.method public setAppPickerStateView(Landroidx/picker/widget/u;)V
    .locals 2

    iget-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    iget-object v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->h:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iput-object p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    new-instance v0, Landroidx/picker/widget/j;

    invoke-direct {v0, p0}, Landroidx/picker/widget/j;-><init>(Landroidx/picker/widget/SeslAppPickerSelectLayout;)V

    invoke-virtual {p1, v0}, Landroidx/picker/widget/u;->setOnStateChangeListener(Landroidx/picker/widget/b;)V

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public setHeader(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->q:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_0
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->i(Z)V

    return-void
.end method

.method public setMainViewTitle(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput-boolean v1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->o:Z

    if-eqz v1, :cond_1

    move-object v1, p1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1303ee

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    :goto_1
    iget-object v2, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->m:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->o:Z

    if-eqz p0, :cond_3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    const/16 v0, 0x8

    :cond_3
    :goto_2
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public setOnItemClickEventListener(Landroidx/picker/widget/a;)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/u;->setOnItemClickEventListener(Landroidx/picker/widget/a;)V

    return-void
.end method

.method public setOnStateChangeListener(Landroidx/picker/widget/b;)V
    .locals 0

    iput-object p1, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->k:Landroidx/picker/widget/b;

    return-void
.end method

.method public setSearchFilter(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->z:Landroidx/picker/widget/f0;

    invoke-virtual {v0, p1, p0}, Landroidx/picker/widget/u;->j(Ljava/lang/String;Landroidx/picker/widget/t;)V

    return-void
.end method

.method public setSelectedViewTitle(Ljava/lang/String;)V
    .locals 1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->n:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setStateAll(Z)V
    .locals 0

    iget-object p0, p0, Landroidx/picker/widget/SeslAppPickerSelectLayout;->e:Landroidx/picker/widget/u;

    invoke-virtual {p0, p1}, Landroidx/picker/widget/u;->setStateAll(Z)V

    return-void
.end method
