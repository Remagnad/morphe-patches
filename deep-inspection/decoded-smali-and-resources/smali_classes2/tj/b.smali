.class public final Ltj/b;
.super Landroidx/recyclerview/widget/t2;
.source "SourceFile"


# instance fields
.field public final e:Landroid/view/View;

.field public final h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/view/widget/MaskingPreview;

.field public final i:Landroid/view/View;

.field public final j:Landroid/widget/TextView;

.field public final k:Landroid/widget/Button;

.field public final l:Landroid/widget/CheckBox;

.field public final m:Landroid/view/View;

.field public final n:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/t2;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a01db

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ltj/b;->e:Landroid/view/View;

    const v0, 0x7f0a03c8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/view/widget/MaskingPreview;

    iput-object v0, p0, Ltj/b;->h:Lcom/samsung/app/honeyspace/edge/cocktailsettings/view/widget/MaskingPreview;

    const v0, 0x7f0a03c7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ltj/b;->i:Landroid/view/View;

    const v0, 0x7f0a03bb

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ltj/b;->k:Landroid/widget/Button;

    const v0, 0x7f0a03bd

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ltj/b;->j:Landroid/widget/TextView;

    const v0, 0x7f0a011c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Ltj/b;->l:Landroid/widget/CheckBox;

    const v0, 0x7f0a011d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ltj/b;->m:Landroid/view/View;

    const v0, 0x7f0a0634

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Ltj/b;->n:Landroid/view/View;

    return-void
.end method
