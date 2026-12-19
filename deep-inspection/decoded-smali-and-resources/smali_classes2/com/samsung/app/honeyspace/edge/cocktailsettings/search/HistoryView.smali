.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public e:Lsj/h;

.field public h:Landroid/widget/ScrollView;

.field public i:Landroid/view/ViewGroup;

.field public j:Lcom/google/android/material/chip/ChipGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0d0084

    invoke-virtual {p1, p2, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0a0273

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->i:Landroid/view/ViewGroup;

    const p2, 0x7f0a0379

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ScrollView;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->h:Landroid/widget/ScrollView;

    const p2, 0x7f0a0125

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/chip/ChipGroup;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->j:Lcom/google/android/material/chip/ChipGroup;

    const p2, 0x7f0a0124

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    new-instance p2, Lqj/i;

    const/4 v0, 0x1

    invoke-direct {p2, v0, p0}, Lqj/i;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0135

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-static {p0}, Lhi/a;->C0(Landroid/content/res/Configuration;)Z

    move-result p0

    invoke-static {p1, p0}, Lhi/a;->U0(Landroid/widget/TextView;Z)V

    return-void
.end method


# virtual methods
.method public setListener(Lsj/h;)V
    .locals 0

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/HistoryView;->e:Lsj/h;

    return-void
.end method
