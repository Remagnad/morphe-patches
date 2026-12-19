.class public final Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ViewHolder"
.end annotation


# instance fields
.field private mContainer:Landroid/view/View;

.field private mDivider:Landroid/view/View;

.field private mIcon:Landroid/widget/ImageView;

.field private mSubTitle:Landroid/widget/TextView;

.field private mTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 2

    const-string v0, "v"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a028e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "v.findViewById(R.id.icon)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    const v0, 0x7f0a0603

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "v.findViewById(R.id.title)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mTitle:Landroid/widget/TextView;

    const v0, 0x7f0a056e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "v.findViewById(R.id.sub_title)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mSubTitle:Landroid/widget/TextView;

    const v0, 0x7f0a01b4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "v.findViewById(R.id.divider)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mDivider:Landroid/view/View;

    const v0, 0x7f0a015a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "v.findViewById(R.id.container)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mContainer:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final getMContainer()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mContainer:Landroid/view/View;

    return-object p0
.end method

.method public final getMDivider()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mDivider:Landroid/view/View;

    return-object p0
.end method

.method public final getMIcon()Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    return-object p0
.end method

.method public final getMSubTitle()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mSubTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method public final getMTitle()Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method public final setMContainer(Landroid/view/View;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mContainer:Landroid/view/View;

    return-void
.end method

.method public final setMDivider(Landroid/view/View;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mDivider:Landroid/view/View;

    return-void
.end method

.method public final setMIcon(Landroid/widget/ImageView;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    return-void
.end method

.method public final setMSubTitle(Landroid/widget/TextView;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mSubTitle:Landroid/widget/TextView;

    return-void
.end method

.method public final setMTitle(Landroid/widget/TextView;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/MelonPluginHoneyboardAdapter$ViewHolder;->mTitle:Landroid/widget/TextView;

    return-void
.end method
