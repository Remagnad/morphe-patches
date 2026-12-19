.class public final Lsj/i;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# instance fields
.field public final e:Landroid/view/View;

.field public final h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/ContrastTextView;

.field public final i:Landroid/widget/ImageView;

.field public final j:Landroid/widget/Button;

.field public final k:Landroid/widget/CheckBox;

.field public final l:Landroid/view/View;

.field public final m:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a01db

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lsj/i;->e:Landroid/view/View;

    const v0, 0x7f0a03c1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/ContrastTextView;

    iput-object v0, p0, Lsj/i;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/search/ContrastTextView;

    const v0, 0x7f0a03be

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lsj/i;->i:Landroid/widget/ImageView;

    const v0, 0x7f0a011c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lsj/i;->k:Landroid/widget/CheckBox;

    const v0, 0x7f0a011d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lsj/i;->l:Landroid/view/View;

    const v0, 0x7f0a03bb

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lsj/i;->j:Landroid/widget/Button;

    const v0, 0x7f0a03c7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lsj/i;->m:Landroid/view/View;

    return-void
.end method
