.class public final Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;
.super Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;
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

.method public static synthetic b(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;ILandroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->onBindViewHolder$lambda$1(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;ILandroid/view/View;)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;ILandroid/view/View;)V
    .locals 2

    const-string p4, "$beeContent"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "this$0"

    invoke-static {p2, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getSecondaryText()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getPrimaryText()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getSecondaryText()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\n"

    invoke-static {p4, v0, p1}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getPrimaryText()Ljava/lang/String;

    move-result-object p1

    :goto_0
    new-instance p4, Landroid/os/PersistableBundle;

    invoke-direct {p4}, Landroid/os/PersistableBundle;-><init>()V

    const-string v0, "needNewline"

    const/4 v1, 0x1

    invoke-virtual {p4, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-interface {p0, p1, p4}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->commitText(Ljava/lang/String;Landroid/os/PersistableBundle;)V

    invoke-virtual {p2, p3}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->collapseView(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method public getCreatedViewHolder(Landroid/view/ViewGroup;)Landroidx/recyclerview/widget/t2;
    .locals 3

    const-string p0, "viewGroup"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d012a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v0, "from(viewGroup.context)\n\u2026s_item, viewGroup, false)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/t2;ILcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V
    .locals 8

    const-string v0, "viewHolder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "beeContent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginTheme"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;->getMName()Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p3}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getPrimaryText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;->getMName()Landroid/widget/TextView;

    move-result-object v0

    invoke-interface {p4, v0}, Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;->setMainTextColor(Landroid/widget/TextView;)V

    iget-object v0, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    new-instance v7, Lcom/honeyspace/search/plugin/honeyboard/a;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p5

    move-object v3, p3

    move-object v4, p0

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/a;-><init>(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;II)V

    invoke-virtual {v0, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p3}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getUri()Landroid/net/Uri;

    move-result-object p3

    if-eqz p3, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;->getMIcon()Landroid/widget/ImageView;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/search/plugin/honeyboard/imageloader/CircleLoaderIcon;

    new-instance p5, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;

    const/4 v0, 0x0

    invoke-direct {p5, p3, v0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    invoke-direct {v2, p5}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/CircleLoaderIcon;-><init>(Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;)V

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->loadImage$default(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;Landroid/widget/ImageView;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;ZILjava/lang/Object;)V

    :cond_0
    iget-boolean p3, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->mIsPreview:Z

    const/4 p5, 0x0

    if-eqz p3, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->getItemCount()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    if-eq p2, p3, :cond_1

    iget-boolean p3, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->mIsGrid:Z

    if-eqz p3, :cond_2

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->getItemCount()I

    move-result p3

    add-int/lit8 p3, p3, -0x2

    if-ne p2, p3, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;->getMDivider()Landroid/view/View;

    move-result-object p2

    const/4 p3, 0x4

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;->getMDivider()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p5}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;->getMDivider()Landroid/view/View;

    move-result-object p2

    invoke-interface {p4, p2}, Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;->setDividerColor(Landroid/view/View;)V

    iget-boolean p0, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->mIsPreview:Z

    if-eqz p0, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;->getMContainer()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, p5, p5, p5, p5}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter$ViewHolder;->getMContainer()Landroid/view/View;

    move-result-object p0

    iget-object p2, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f070585

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iget-object p1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p1

    invoke-virtual {p0, p2, p5, p1, p5}, Landroid/view/View;->setPadding(IIII)V

    :goto_1
    return-void
.end method

.method public final setIsGrid(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->mIsGrid:Z

    return-void
.end method

.method public final setIsPreview(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/search/plugin/honeyboard/ContactsPluginHoneyBoardAdapter;->mIsPreview:Z

    return-void
.end method
