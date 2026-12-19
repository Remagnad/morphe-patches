.class public final Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;
.super Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mIsGrid:Z

.field private mIsPreview:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginTheme"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;-><init>(Landroid/content/Context;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;)V

    return-void
.end method

.method public static synthetic b(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;ILandroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->onBindViewHolder$lambda$1(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;ILandroid/view/View;)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;ILandroid/view/View;)V
    .locals 4

    const-string p4, "$beeContent"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "this$0"

    invoke-static {p2, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_5

    move-object p4, p1

    check-cast p4, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;

    invoke-virtual {p4}, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->getCategory()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x53fd20b9

    const-string v3, "\n"

    if-eq v1, v2, :cond_3

    const v2, 0x35f515

    if-eq v1, v2, :cond_1

    const v2, 0x5897e6f

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "album"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_1
    const-string v1, "song"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getPrimaryText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getSecondaryText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4}, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->getMobileDeepLink()Ljava/lang/String;

    move-result-object p4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " / "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    const-string v1, "artist"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    :goto_0
    invoke-virtual {p4}, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->getMobileDeepLink()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getPrimaryText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4}, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->getMobileDeepLink()Ljava/lang/String;

    move-result-object p4

    invoke-static {p1, v3, p4}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    new-instance p4, Landroid/os/PersistableBundle;

    invoke-direct {p4}, Landroid/os/PersistableBundle;-><init>()V

    const-string v0, "needNewline"

    const/4 v1, 0x1

    invoke-virtual {p4, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-interface {p0, p1, p4}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->commitText(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    invoke-virtual {p2, p3}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->collapseView(I)V

    :cond_5
    return-void
.end method


# virtual methods
.method public getCreatedViewHolder(Landroid/view/ViewGroup;)Landroidx/recyclerview/widget/t2;
    .locals 3

    const-string p0, "viewGroup"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d012d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v0, "from(viewGroup.context)\n\u2026n_item, viewGroup, false)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/t2;ILcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V
    .locals 13

    move-object v6, p0

    move-object v0, p1

    move v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    const-string v1, "viewHolder"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "beeContent"

    invoke-static {v8, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "pluginTheme"

    invoke-static {v9, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v10, v0

    check-cast v10, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;

    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMIcon()Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMTitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getPrimaryText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMSubTitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual/range {p3 .. p3}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getSecondaryText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMTitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-interface {v9, v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;->setMainTextColor(Landroid/widget/TextView;)V

    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMSubTitle()Landroid/widget/TextView;

    move-result-object v0

    invoke-interface {v9, v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;->setSubTextColor(Landroid/widget/TextView;)V

    iget-object v11, v10, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    new-instance v12, Lcom/honeyspace/search/plugin/honeyboard/a;

    const/4 v5, 0x2

    move-object v0, v12

    move-object/from16 v1, p5

    move-object/from16 v2, p3

    move-object v3, p0

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/search/plugin/honeyboard/a;-><init>(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;II)V

    invoke-virtual {v11, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMIcon()Landroid/widget/ImageView;

    move-result-object v1

    move-object v0, v8

    check-cast v0, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;

    invoke-virtual {v0}, Lcom/honeyspace/search/plugin/honeyboard/MelonBeeContent;->getIcon()Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->loadImage$default(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;Landroid/widget/ImageView;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;ZILjava/lang/Object;)V

    iget-boolean v0, v6, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->mIsPreview:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-eq v7, v0, :cond_0

    iget-boolean v0, v6, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->mIsGrid:Z

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    if-ne v7, v0, :cond_1

    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMDivider()Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMDivider()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMDivider()Landroid/view/View;

    move-result-object v0

    invoke-interface {v9, v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;->setDividerColor(Landroid/view/View;)V

    iget-boolean v0, v6, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->mIsPreview:Z

    if-eqz v0, :cond_2

    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMContainer()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_1

    :cond_2
    invoke-virtual {v10}, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->getMContainer()Landroid/view/View;

    move-result-object v0

    iget-object v2, v10, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070598

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v2

    iget-object v4, v10, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    invoke-virtual {v0, v2, v1, v3, v1}, Landroid/view/View;->setPadding(IIII)V

    :goto_1
    return-void
.end method

.method public final setIsGrid(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->mIsGrid:Z

    return-void
.end method

.method public final setIsPreview(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;->mIsPreview:Z

    return-void
.end method
