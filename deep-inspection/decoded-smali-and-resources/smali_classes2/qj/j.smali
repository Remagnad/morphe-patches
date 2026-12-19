.class public final Lqj/j;
.super Landroid/widget/BaseAdapter;
.source "SourceFile"


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lqj/i;

.field public final synthetic i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;


# direct methods
.method public constructor <init>(Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;Landroid/content/Context;)V
    .locals 1

    iput-object p1, p0, Lqj/j;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    new-instance p1, Lqj/i;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p0}, Lqj/i;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lqj/j;->h:Lqj/i;

    iput-object p2, p0, Lqj/j;->e:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final getCount()I
    .locals 0

    iget-object p0, p0, Lqj/j;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->e:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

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

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    iget-object p2, p0, Lqj/j;->e:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0d00fd

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lqj/h;

    invoke-direct {p3}, Lqj/h;-><init>()V

    const v0, 0x7f0a02d0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lqj/h;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lqj/j;->h:Lqj/i;

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lqj/h;

    :goto_0
    iget-object p0, p0, Lqj/j;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/OpenSourceLicenseList;->e:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lqj/k;

    if-eqz p0, :cond_1

    iget-object p1, p3, Lqj/h;->a:Landroid/widget/TextView;

    iget-object v0, p0, Lqj/k;->a:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lqj/k;->b:Ljava/lang/String;

    iput-object p0, p3, Lqj/h;->b:Ljava/lang/String;

    :cond_1
    return-object p2
.end method
