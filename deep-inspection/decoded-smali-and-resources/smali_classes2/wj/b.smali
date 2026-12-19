.class public final Lwj/b;
.super Landroid/widget/BaseAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;)V
    .locals 0

    iput-object p1, p0, Lwj/b;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final getCount()I
    .locals 0

    const/16 p0, 0xc

    return p0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final getItemId(I)J
    .locals 0

    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public final getItemViewType(I)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    const/4 v0, 0x0

    iget-object p0, p0, Lwj/b;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    if-nez p2, :cond_0

    iget-object p2, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0d0060

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lwj/c;

    invoke-direct {p3}, Lwj/c;-><init>()V

    const v1, 0x7f0a028f

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p3, Lwj/c;->b:Landroid/widget/RelativeLayout;

    const v1, 0x7f0a0149

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p3, Lwj/c;->c:Landroid/widget/Button;

    const v1, 0x7f0a014b

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p3, Lwj/c;->d:Landroid/widget/ImageView;

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lwj/c;

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lhk/t;->a:Lhk/r;

    move v3, v0

    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_2

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lhk/s;

    iget v4, v4, Lhk/s;->c:I

    if-ne v4, p1, :cond_1

    add-int/2addr v3, v5

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    move v3, v0

    :goto_2
    iget p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->e0:I

    iget-object v2, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    if-ne p1, v3, :cond_5

    iget-object p1, p3, Lwj/c;->d:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p3, Lwj/c;->d:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    check-cast v4, Lqj/e;

    invoke-virtual {v4, v3}, Lqj/e;->b(I)I

    move-result v4

    const v6, 0x7f130094

    if-ne v4, v6, :cond_3

    move v4, v5

    goto :goto_3

    :cond_3
    move v4, v0

    :goto_3
    if-eqz v4, :cond_4

    const v4, 0x7f0600d5

    goto :goto_4

    :cond_4
    const v4, 0x7f0600d4

    :goto_4
    invoke-virtual {v2, v4}, Landroid/content/Context;->getColor(I)I

    move-result v4

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v4, v6}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const p1, 0x7f1300dc

    invoke-virtual {v2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_5
    iget-object p1, p3, Lwj/c;->d:Landroid/widget/ImageView;

    const/4 v4, 0x4

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    const p1, 0x7f1300db

    invoke-virtual {v2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_5
    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    if-ne v3, p1, :cond_6

    iget-object p1, p3, Lwj/c;->c:Landroid/widget/Button;

    const v4, 0x7f080103

    invoke-virtual {p1, v4}, Landroid/view/View;->setBackgroundResource(I)V

    const p1, 0x7f130090

    invoke-virtual {v2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_6
    const p1, 0x7f0801a7

    invoke-virtual {v2, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    check-cast v4, Lqj/e;

    invoke-virtual {v4, v2, v3}, Lqj/e;->a(Landroid/content/Context;I)I

    move-result v4

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v4, v6}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    iget-object v4, p3, Lwj/c;->c:Landroid/widget/Button;

    invoke-virtual {v4, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->j0:Lzj/b;

    check-cast p1, Lqj/e;

    invoke-virtual {p1, v3}, Lqj/e;->b(I)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_6
    iget-object p1, p3, Lwj/c;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/AbsListView$LayoutParams;

    iget-object v4, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->l0:Landroidx/recyclerview/widget/f3;

    iget v6, v4, Landroidx/recyclerview/widget/f3;->c:I

    iput v6, v2, Landroid/widget/AbsListView$LayoutParams;->height:I

    iget v6, v4, Landroidx/recyclerview/widget/f3;->b:I

    iget v4, v4, Landroidx/recyclerview/widget/f3;->d:I

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v6

    iput v4, v2, Landroid/widget/AbsListView$LayoutParams;->width:I

    invoke-virtual {p1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p3, Lwj/c;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iput v3, p3, Lwj/c;->a:I

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->k0:Z

    if-eqz p0, :cond_7

    iget-object p0, p3, Lwj/c;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p3, Lwj/c;->c:Landroid/widget/Button;

    const p1, 0x3ecccccd    # 0.4f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_7

    :cond_7
    iget-object p0, p3, Lwj/c;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v5}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p3, Lwj/c;->c:Landroid/widget/Button;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    :goto_7
    return-object p2
.end method

.method public final getViewTypeCount()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public final notifyDataSetChanged()V
    .locals 2

    iget-object v0, p0, Lwj/b;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;

    iget-object v1, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->f0:Landroid/widget/GridView;

    invoke-virtual {v0, v1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/ColorSelectorPreference;->Y(Landroid/widget/GridView;)V

    invoke-super {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method
