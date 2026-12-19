.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;
.super Landroidx/preference/Preference;
.source "SourceFile"


# instance fields
.field public d0:Lwj/b;

.field public e0:I

.field public f0:Landroid/widget/GridView;

.field public g0:Lr2/b;

.field public h0:I

.field public i0:Ljava/lang/Integer;

.field public j0:Lzj/b;

.field public k0:Z

.field public l0:Landroidx/recyclerview/widget/f3;

.field public final m0:Lw6/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 7
    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 6
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    .line 3
    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->k0:Z

    .line 4
    new-instance p1, Lw6/f;

    const/16 p2, 0xc

    invoke-direct {p1, p2, p0}, Lw6/f;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->m0:Lw6/f;

    const p1, 0x7f0d008f

    .line 5
    iput p1, p0, Landroidx/preference/Preference;->M:I

    return-void
.end method


# virtual methods
.method public final X(I)Landroidx/recyclerview/widget/f3;
    .locals 6

    new-instance v0, Landroidx/recyclerview/widget/f3;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/f3;-><init>(I)V

    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    const-string v2, "window"

    iget-object p0, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/WindowManager;

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    sget-boolean v2, Lxj/a;->j:Z

    if-eqz v2, :cond_1

    sget-boolean v2, Lxj/a;->o:Z

    if-eqz v2, :cond_0

    invoke-static {p0}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    invoke-static {p0}, Lhi/a;->R(Landroid/content/Context;)F

    move-result v3

    mul-float/2addr v3, v2

    float-to-int v2, v3

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x0

    :goto_1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070972

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f070975

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    sub-int v4, v1, v4

    mul-int v5, v2, p1

    sub-int/2addr v4, v5

    add-int/lit8 v5, p1, -0x1

    div-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput v1, v0, Landroidx/recyclerview/widget/f3;->a:I

    iput v2, v0, Landroidx/recyclerview/widget/f3;->b:I

    iput p0, v0, Landroidx/recyclerview/widget/f3;->c:I

    iput v4, v0, Landroidx/recyclerview/widget/f3;->d:I

    iput p1, v0, Landroidx/recyclerview/widget/f3;->e:I

    return-object v0
.end method

.method public final Y(Landroid/widget/GridView;)V
    .locals 7

    if-nez p1, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lxj/a;->j:Z

    const/4 v1, 0x5

    iget-object v2, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    const/4 v3, 0x6

    if-eqz v0, :cond_2

    sget-boolean v0, Lxj/a;->o:Z

    if-eqz v0, :cond_1

    invoke-static {v2}, Lhk/y;->j(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->X(I)Landroidx/recyclerview/widget/f3;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->l0:Landroidx/recyclerview/widget/f3;

    iget v0, v0, Landroidx/recyclerview/widget/f3;->d:I

    mul-int/lit8 v0, v0, 0x2

    if-gt v0, v1, :cond_3

    invoke-virtual {p0, v3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->X(I)Landroidx/recyclerview/widget/f3;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->l0:Landroidx/recyclerview/widget/f3;

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->X(I)Landroidx/recyclerview/widget/f3;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->l0:Landroidx/recyclerview/widget/f3;

    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->l0:Landroidx/recyclerview/widget/f3;

    iget v3, v0, Landroidx/recyclerview/widget/f3;->d:I

    mul-int/lit8 v3, v3, 0x2

    if-gt v3, v1, :cond_4

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070974

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iput v1, v0, Landroidx/recyclerview/widget/f3;->d:I

    :cond_4
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070976

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->l0:Landroidx/recyclerview/widget/f3;

    iget v1, v1, Landroidx/recyclerview/widget/f3;->e:I

    invoke-virtual {p1, v1}, Landroid/widget/GridView;->setNumColumns(I)V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/GridView;->setHorizontalSpacing(I)V

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    invoke-virtual {p1, v1, v0, v1, v0}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p1}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    if-nez v3, :cond_5

    return-void

    :cond_5
    const/4 v4, 0x0

    invoke-interface {v3, v1, v4, p1}, Landroid/widget/Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_6

    return-void

    :cond_6
    invoke-virtual {p1}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v3

    invoke-interface {v3}, Landroid/widget/Adapter;->getCount()I

    move-result v3

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->l0:Landroidx/recyclerview/widget/f3;

    iget v5, v4, Landroidx/recyclerview/widget/f3;->e:I

    div-int v6, v3, v5

    rem-int/2addr v3, v5

    const/4 v5, 0x1

    if-nez v3, :cond_7

    goto :goto_1

    :cond_7
    move v1, v5

    :goto_1
    add-int/2addr v6, v1

    iget v1, v4, Landroidx/recyclerview/widget/f3;->a:I

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070975

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->l0:Landroidx/recyclerview/widget/f3;

    iget v3, p0, Landroidx/recyclerview/widget/f3;->d:I

    sub-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget p0, p0, Landroidx/recyclerview/widget/f3;->c:I

    mul-int/2addr p0, v6

    mul-int/lit8 v2, v0, 0x2

    add-int/2addr v2, p0

    sub-int/2addr v6, v5

    mul-int/2addr v6, v0

    add-int/2addr v6, v2

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput v1, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v6, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public final Z()V
    .locals 8

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->i0:Ljava/lang/Integer;

    iget-object v1, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    if-nez v0, :cond_0

    invoke-static {v1}, Luh/a;->r(Landroid/content/Context;)I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->m:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_2

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    new-array v2, v2, [I

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_1

    add-int/lit8 v5, v4, 0x1

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    aput v6, v2, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v4, v5

    goto :goto_1

    :cond_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    move-object v6, v2

    goto :goto_3

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    :cond_2
    if-eqz v1, :cond_3

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_3
    const/4 v1, 0x0

    move-object v6, v1

    :goto_3
    new-instance v1, Lr2/b;

    iget-object v3, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->m0:Lw6/f;

    const/4 v7, 0x0

    move-object v2, v1

    move v5, v0

    invoke-direct/range {v2 .. v7}, Lr2/b;-><init>(Landroid/content/Context;Lr2/a;I[IZ)V

    iput-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->g0:Lr2/b;

    new-instance v2, Lbi/n;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p0}, Lbi/n;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->g0:Lr2/b;

    iget-object v1, v1, Lr2/b;->m:Landroidx/picker3/widget/SeslColorPicker;

    new-instance v2, Ln0/f;

    const/16 v4, 0x11

    invoke-direct {v2, v4, p0}, Ln0/f;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroidx/picker3/widget/SeslColorPicker;->setOnColorChangedListener(Landroidx/picker3/widget/k;)V

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->g0:Lr2/b;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    check-cast p0, Lqj/e;

    invoke-virtual {p0, v0, v3}, Lqj/e;->c(IZ)V

    return-void
.end method

.method public final m()Ljava/lang/CharSequence;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final u(Ls2/c0;)V
    .locals 2

    invoke-super {p0, p1}, Landroidx/preference/Preference;->u(Ls2/c0;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    check-cast v0, Lqj/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    invoke-static {v0}, Luh/a;->s(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    const v1, 0x7f0a056d

    invoke-virtual {p1, v1}, Ls2/c0;->q(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/GridView;

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->f0:Landroid/widget/GridView;

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->d0:Lwj/b;

    if-nez p1, :cond_0

    new-instance p1, Lwj/b;

    invoke-direct {p1, p0}, Lwj/b;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;)V

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->d0:Lwj/b;

    :cond_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->f0:Landroid/widget/GridView;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->d0:Lwj/b;

    invoke-virtual {p1, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->d0:Lwj/b;

    invoke-virtual {p1}, Lwj/b;->notifyDataSetChanged()V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->f0:Landroid/widget/GridView;

    new-instance v1, Lwj/a;

    invoke-direct {v1, p0}, Lwj/a;-><init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;)V

    invoke-virtual {p1, v1}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    check-cast p1, Lqj/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Luh/a;->r(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->h0:I

    return-void
.end method
