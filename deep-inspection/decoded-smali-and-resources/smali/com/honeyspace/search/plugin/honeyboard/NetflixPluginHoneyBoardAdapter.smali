.class public final Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;
.super Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter$ViewHolder;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic b(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;ILandroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;->onBindViewHolder$lambda$3(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;ILandroid/view/View;)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$3(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter;ILandroid/view/View;)V
    .locals 2

    const-string p4, "$beeContent"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "this$0"

    invoke-static {p2, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getPrimaryText()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_0

    check-cast p1, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;->getLink()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getPrimaryText()Ljava/lang/String;

    move-result-object p4

    check-cast p1, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;->getLink()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\n "

    invoke-static {p4, v0, p1}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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
    .locals 2

    const-string p0, "viewGroup"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const v0, 0x7f0d012e

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter$ViewHolder;

    const-string v0, "this"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, p0}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/t2;ILcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginTheme;Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;)V
    .locals 8

    const-string v0, "viewHolder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "beeContent"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pluginTheme"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter$ViewHolder;

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter$ViewHolder;->getMImageView()Landroid/widget/ImageView;

    move-result-object p4

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p4, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {p4, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p4, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    new-instance v7, Lcom/honeyspace/search/plugin/honeyboard/a;

    const/4 v6, 0x3

    move-object v1, v7

    move-object v2, p5

    move-object v3, p3

    move-object v4, p0

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/a;-><init>(Lcom/samsung/android/honeyboard/plugins/board/PluginBoardCallback;Lcom/honeyspace/search/plugin/honeyboard/BeeContent;Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;II)V

    invoke-virtual {p4, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    instance-of p2, p3, Lcom/honeyspace/search/plugin/honeyboard/NetflixBeeContent;

    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-virtual {p3}, Lcom/honeyspace/search/plugin/honeyboard/BeeContent;->getUri()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/search/plugin/honeyboard/NetflixPluginHoneyBoardAdapter$ViewHolder;->getMImageView()Landroid/widget/ImageView;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;

    invoke-direct {v3, p2, v0}, Lcom/honeyspace/search/plugin/honeyboard/imageloader/UriLoaderIcon;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;->loadImage$default(Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardAdapter;Landroid/widget/ImageView;Lcom/honeyspace/search/plugin/honeyboard/imageloader/LoaderIcon;ZILjava/lang/Object;)V

    :cond_1
    return-void
.end method
