.class public final Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;
.super Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic b(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;ILandroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;->onBindViewHolder$lambda$2(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;ILandroid/view/View;)V

    return-void
.end method

.method private final itemViewResize(Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter$ViewHolder;)V
    .locals 3

    iget v0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;->mWidth:I

    div-int/lit8 v0, v0, 0x8

    iget-object v1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget p0, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;->mWidth:I

    add-int v2, p0, v0

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    add-int/2addr p0, v0

    iput p0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object p0, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p0, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    div-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$2(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;ILandroid/view/View;)V
    .locals 0

    const-string p4, "$beeContent"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "this$0"

    invoke-static {p2, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getUri()Landroid/net/Uri;

    move-result-object p1

    const-string p4, "image/png"

    invoke-interface {p0, p1, p4}, Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;->commitContentUri(Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->collapseView(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getCreatedViewHolder(Landroid/view/ViewGroup;)Landroidx/recyclerview/widget/t2;
    .locals 3

    const-string p0, "viewGroup"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter$ViewHolder;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d012b

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v0, "from(viewGroup.context)\n\u2026y_item, viewGroup, false)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/t2;ILcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V
    .locals 7

    const-string v0, "viewHolder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "beeContent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginTheme"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter$ViewHolder;

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter$ViewHolder;->getMImageView()Landroid/widget/ImageView;

    move-result-object p4

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p3}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getUri()Landroid/net/Uri;

    move-result-object p4

    if-eqz p4, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter$ViewHolder;->getMImageView()Landroid/widget/ImageView;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;

    invoke-direct {v3, p4, v0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->loadImage$default(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;Landroid/widget/ImageView;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;ZILjava/lang/Object;)V

    :cond_0
    iget-object p4, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    new-instance v6, Lcom/honeyspace/search/plugin/honeyboard/a;

    const/4 v5, 0x1

    move-object v0, v6

    move-object v1, p5

    move-object v2, p3

    move-object v3, p0

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/search/plugin/honeyboard/a;-><init>(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;II)V

    invoke-virtual {p4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;->itemViewResize(Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter$ViewHolder;)V

    return-void
.end method

.method public final setItemWidth(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/search/plugin/honeyboard/GalleryPluginHoneyBoardAdapter;->mWidth:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/k1;->notifyDataSetChanged()V

    return-void
.end method
